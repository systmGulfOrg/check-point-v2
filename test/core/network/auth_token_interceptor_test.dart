import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:check_point_v2/core/app/app_config.dart';
import 'package:check_point_v2/core/network/auth_token_interceptor.dart';

class _MemorySecureStorage extends FlutterSecureStorage {
  _MemorySecureStorage() : super();

  final Map<String, String> values = {};

  @override
  Future<String?> read({
    required String key,
    AppleOptions? iOptions,
    AndroidOptions? aOptions,
    LinuxOptions? lOptions,
    WebOptions? webOptions,
    AppleOptions? mOptions,
    WindowsOptions? wOptions,
  }) async => values[key];

  @override
  Future<void> write({
    required String key,
    required String? value,
    AppleOptions? iOptions,
    AndroidOptions? aOptions,
    LinuxOptions? lOptions,
    WebOptions? webOptions,
    AppleOptions? mOptions,
    WindowsOptions? wOptions,
  }) async {
    if (value == null) {
      values.remove(key);
    } else {
      values[key] = value;
    }
  }

  @override
  Future<void> delete({
    required String key,
    AppleOptions? iOptions,
    AndroidOptions? aOptions,
    LinuxOptions? lOptions,
    WebOptions? webOptions,
    AppleOptions? mOptions,
    WindowsOptions? wOptions,
  }) async {
    values.remove(key);
  }
}

class _NoopErrorHandler extends ErrorInterceptorHandler {
  @override
  void next(DioException err) {}
}

class _CapturingErrorHandler extends ErrorInterceptorHandler {
  Response<dynamic>? resolved;
  DioException? forwarded;

  @override
  void resolve(Response<dynamic> response) => resolved = response;

  @override
  void next(DioException err) => forwarded = err;
}

class _RefreshAdapter implements HttpClientAdapter {
  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    if (options.uri.path == '/api/v2/auth/refresh') {
      return ResponseBody.fromString(
        jsonEncode({
          'value': {
            'token': 'fresh-jwt-token',
            'refreshToken': 'rotated-refresh-token',
          },
        }),
        200,
        headers: {
          Headers.contentTypeHeader: [Headers.jsonContentType],
        },
      );
    }
    return ResponseBody.fromString(
      jsonEncode({
        'ok': options.headers['Authorization'] == 'Bearer fresh-jwt-token',
      }),
      options.headers['Authorization'] == 'Bearer fresh-jwt-token' ? 200 : 401,
      headers: {
        Headers.contentTypeHeader: [Headers.jsonContentType],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}

void main() {
  late _MemorySecureStorage storage;
  late AuthTokenInterceptor interceptor;

  setUp(() {
    storage = _MemorySecureStorage();
    interceptor = AuthTokenInterceptor(secureStorage: storage);
    AuthTokenInterceptor.onUnauthorized = null;
    AuthTokenInterceptor.onTenantBlocked = null;
    AuthTokenInterceptor.updateToken('active-jwt-token');
    storage.values[AppConfig.authTokenKey] = 'active-jwt-token';
  });

  tearDown(() {
    AuthTokenInterceptor.onUnauthorized = null;
    AuthTokenInterceptor.onTenantBlocked = null;
    AuthTokenInterceptor.updateToken(null);
  });

  DioException makeError({
    required int statusCode,
    required String path,
    bool withAuthHeader = true,
    Object? data,
    Headers? headers,
  }) {
    final req = RequestOptions(
      path: path,
      headers: {if (withAuthHeader) 'Authorization': 'Bearer active-jwt-token'},
    );
    return DioException(
      requestOptions: req,
      type: DioExceptionType.badResponse,
      response: Response(
        requestOptions: req,
        statusCode: statusCode,
        data: data,
        headers: headers ?? Headers(),
      ),
    );
  }

  test(
    'triggers onUnauthorized once and clears token on expired 401',
    () async {
      var calls = 0;
      AuthTokenInterceptor.onUnauthorized = () => calls++;

      await interceptor.onError(
        makeError(
          statusCode: 401,
          path: '/api/v2/overtime-requests',
          data: {
            'errors': ['Invalid or expired token'],
          },
        ),
        _NoopErrorHandler(),
      );
      // Concurrent second 401 should not trigger duplicate navigation.
      await interceptor.onError(
        makeError(statusCode: 401, path: '/api/Attendance'),
        _NoopErrorHandler(),
      );

      expect(calls, 1);
      expect(storage.values.containsKey(AppConfig.authTokenKey), isFalse);

      // After fresh sign-in token is saved, future 401s can trigger again.
      AuthTokenInterceptor.updateToken('fresh-jwt-token');
      await interceptor.onError(
        makeError(statusCode: 401, path: '/api/v2/overtime-requests'),
        _NoopErrorHandler(),
      );
      expect(calls, 2);
    },
  );

  test('does not trigger onUnauthorized on login endpoint 401', () async {
    var calls = 0;
    AuthTokenInterceptor.onUnauthorized = () => calls++;

    await interceptor.onError(
      makeError(
        statusCode: 401,
        path: '/api/v2/auth/login',
        withAuthHeader: false,
      ),
      _NoopErrorHandler(),
    );
    await interceptor.onError(
      makeError(statusCode: 401, path: '/api/Auth/Login', withAuthHeader: true),
      _NoopErrorHandler(),
    );

    expect(calls, 0);
  });

  test(
    'triggers onUnauthorized for 403 token-invalid body, ignores business 403',
    () async {
      var calls = 0;
      AuthTokenInterceptor.onUnauthorized = () => calls++;

      // Business rule 403 -> do NOT log out.
      await interceptor.onError(
        makeError(
          statusCode: 403,
          path: '/api/v2/leave-requests/1/status',
          data: {
            'errors': ['You cannot approve your own request'],
          },
        ),
        _NoopErrorHandler(),
      );
      expect(calls, 0);
      expect(storage.values.containsKey(AppConfig.authTokenKey), isTrue);

      // Token expired 403 -> clear token and trigger login redirect.
      await interceptor.onError(
        makeError(
          statusCode: 403,
          path: '/api/v2/employees',
          data: {
            'errors': ['Invalid or expired token'],
          },
        ),
        _NoopErrorHandler(),
      );
      expect(calls, 1);
      expect(storage.values.containsKey(AppConfig.authTokenKey), isFalse);
    },
  );

  test(
    'rotates an expired access token and retries the original request',
    () async {
      storage.values['refresh_token'] = 'old-refresh-token';
      final refreshDio = Dio(BaseOptions(baseUrl: 'https://mockserver'))
        ..httpClientAdapter = _RefreshAdapter();
      interceptor = AuthTokenInterceptor(
        secureStorage: storage,
        refreshDio: refreshDio,
      );
      final handler = _CapturingErrorHandler();

      final request = RequestOptions(
        baseUrl: 'https://mockserver',
        path: '/api/v2/supervisor/home',
        headers: {'Authorization': 'Bearer active-jwt-token'},
      );
      await interceptor.onError(
        DioException(
          requestOptions: request,
          type: DioExceptionType.badResponse,
          response: Response(
            requestOptions: request,
            statusCode: 401,
            data: {
              'errors': ['Invalid or expired token'],
            },
          ),
        ),
        handler,
      );

      expect(handler.resolved?.statusCode, 200);
      expect(storage.values[AppConfig.authTokenKey], 'fresh-jwt-token');
      expect(storage.values['refresh_token'], 'rotated-refresh-token');
      expect(handler.forwarded, isNull);
    },
  );
}
