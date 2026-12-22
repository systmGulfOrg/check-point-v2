import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import 'package:check_point_v2/core/app/app_config.dart';
import 'package:check_point_v2/core/services/play_integrity_service.dart';

class AuthTokenInterceptor extends Interceptor {
  AuthTokenInterceptor({required this.secureStorage, Dio? refreshDio})
    : _refreshDio = refreshDio;

  static const _tenantSlugKey = 'tenant_slug';
  static const _refreshTokenKey = 'refresh_token';

  static const _tenantBlockedCodes = {
    'TENANT_SUSPENDED',
    'TENANT_EXPIRED',
    'TENANT_ARCHIVED',
    'TENANT_PENDING_DELETION',
    'TENANT_TRIAL_EXPIRED',
  };

  final FlutterSecureStorage secureStorage;
  Dio? _refreshDio;
  Future<String?>? _refreshInFlight;
  static String? _inMemoryToken;
  static String? _inMemoryTenantSlug;
  static bool _isHandlingUnauthorized = false;

  static void Function(String errorCode)? onTenantBlocked;
  static void Function()? onUnauthorized;

  static void updateToken(String? token) {
    _inMemoryToken = token;
    if (token != null && token.isNotEmpty) {
      _isHandlingUnauthorized = false;
    }
  }

  static void updateTenantSlug(String? slug) {
    _inMemoryTenantSlug = slug;
  }

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    var token = _inMemoryToken;
    if (token == null || token.isEmpty) {
      token = await secureStorage.read(key: AppConfig.authTokenKey);
      _inMemoryToken = token;
    }
    if (token != null && token.isNotEmpty) {
      options.headers['Authorization'] = 'Bearer $token';
    }

    var tenantSlug = _inMemoryTenantSlug;
    if (tenantSlug == null || tenantSlug.isEmpty) {
      tenantSlug = await secureStorage.read(key: _tenantSlugKey);
      _inMemoryTenantSlug = tenantSlug;
    }
    if (tenantSlug != null && tenantSlug.isNotEmpty) {
      options.headers['X-Tenant-Slug'] = tenantSlug;
    }

    final path = options.path.toLowerCase();
    if (path.contains('attendance') ||
        path.contains('/in') ||
        path.contains('/out')) {
      final latest = PlayIntegrityService.currentPackage;
      if (latest != null) {
        options.headers['x-play-integrity-token'] = latest.token;
        options.headers['x-play-integrity-challenge'] = latest.challenge;
        options.headers['x-play-integrity-hash'] = latest.requestHash;
      }
    }

    handler.next(options);
  }

  // These phrases in 401/403 error bodies indicate an auth/token problem
  // (not a business-rule denial), so we must clear the stored token.
  static const _tokenInvalidPhrases = {
    'invalid or expired token',
    'invalid token',
    'expired token',
    'token expired',
    'token is invalid',
    'unauthorized',
  };

  static bool _isAuthEntryEndpoint(String path) {
    final lower = path.toLowerCase();
    return lower.contains('/auth/login') ||
        lower.contains('/auth/device-transfer') ||
        lower.contains('/auth/devicetransfer') ||
        lower.contains('/auth/refresh') ||
        lower.contains('/accountrequest') ||
        lower.contains('/account-requests') ||
        lower.contains('/public/');
  }

  static bool _isTokenError(DioException err) {
    final status = err.response?.statusCode;
    // 401 is always a token/auth issue.
    if (status == 401) return true;
    // 403 may be a business-rule denial (e.g. "You cannot verify your own
    // attendance").  Only treat it as a token error when the body explicitly
    // mentions token/auth language.
    if (status == 403) {
      final payload = err.response?.data;
      final messages = <String>[
        if (payload is Map && payload['errors'] is List)
          ...(payload['errors'] as List).whereType<String>(),
      ];
      final combined = messages.join(' ').toLowerCase();
      return _tokenInvalidPhrases.any(combined.contains);
    }
    return false;
  }

  @override
  Future<void> onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    final status = err.response?.statusCode;
    final authHeader = err.requestOptions.headers['Authorization'];
    final hadToken = authHeader is String && authHeader.isNotEmpty;

    if (_isTokenError(err)) {
      if (hadToken && !_isAuthEntryEndpoint(err.requestOptions.path)) {
        final refreshedToken = await _refreshAccessToken();
        if (refreshedToken != null) {
          try {
            final retryOptions = err.requestOptions.copyWith(
              headers: {
                ...err.requestOptions.headers,
                'Authorization': 'Bearer $refreshedToken',
              },
            );
            final response = await _refreshClient.fetch<dynamic>(retryOptions);
            handler.resolve(response);
            return;
          } on DioException {
            // The refresh token may be revoked, so continue to sign out.
          }
        }
      }

      _inMemoryToken = null;
      await secureStorage.delete(key: AppConfig.authTokenKey);
      await secureStorage.delete(key: _refreshTokenKey);

      if (hadToken &&
          !_isAuthEntryEndpoint(err.requestOptions.path) &&
          !_isHandlingUnauthorized) {
        _isHandlingUnauthorized = true;
        onUnauthorized?.call();
      }
    }

    if (status == 403) {
      final errorCode = err.response?.headers.value('x-error-code');
      if (errorCode != null && _tenantBlockedCodes.contains(errorCode)) {
        onTenantBlocked?.call(errorCode);
      }
    }

    handler.next(err);
  }

  Dio get _refreshClient =>
      _refreshDio ??= Dio(BaseOptions(baseUrl: AppConfig.baseUrl));

  Future<String?> _refreshAccessToken() {
    final inFlight = _refreshInFlight;
    if (inFlight != null) return inFlight;

    final future = _performRefresh();
    _refreshInFlight = future;
    return future.whenComplete(() => _refreshInFlight = null);
  }

  Future<String?> _performRefresh() async {
    final refreshToken = await secureStorage.read(key: _refreshTokenKey);
    if (refreshToken == null || refreshToken.isEmpty) return null;

    try {
      final tenantSlug = await secureStorage.read(key: _tenantSlugKey);
      final response = await _refreshClient.post<Map<String, dynamic>>(
        '/api/v2/auth/refresh',
        data: {'refreshToken': refreshToken},
        options: Options(
          headers: {
            if (tenantSlug != null && tenantSlug.isNotEmpty)
              'X-Tenant-Slug': tenantSlug,
          },
        ),
      );
      final payload = response.data?['value'];
      if (payload is! Map) return null;
      final accessToken = payload['token'];
      final rotatedRefreshToken = payload['refreshToken'];
      if (accessToken is! String ||
          accessToken.isEmpty ||
          rotatedRefreshToken is! String ||
          rotatedRefreshToken.isEmpty) {
        return null;
      }

      _inMemoryToken = accessToken;
      await secureStorage.write(
        key: AppConfig.authTokenKey,
        value: accessToken,
      );
      await secureStorage.write(
        key: _refreshTokenKey,
        value: rotatedRefreshToken,
      );
      return accessToken;
    } on DioException {
      return null;
    }
  }
}
