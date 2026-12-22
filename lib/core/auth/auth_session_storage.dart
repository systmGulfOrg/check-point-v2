import 'dart:convert';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import 'package:check_point_v2/core/app/app_config.dart';
import 'package:check_point_v2/core/network/auth_token_interceptor.dart';

class AuthSessionStorage {
  AuthSessionStorage({required this.secureStorage});

  static String get tokenKey => AppConfig.authTokenKey;
  static const userIdKey = 'user_id';
  static const employeeIdKey = 'employee_id';
  static const departmentIdKey = 'department_id';
  static const branchIdKey = 'branch_id';
  static const userNameKey = 'user_name';
  static const userRoleKey = 'user_role';
  static const userRolesKey = 'user_roles';
  static const permissionsKey = 'user_permissions';
  static const userImageUrlKey = 'user_image_url';
  static const refreshTokenKey = 'refresh_token';
  static const biometricEnabledKey = 'biometric_login_enabled';
  static const biometricRoleKey = 'biometric_login_role';
  static const biometricTokenKey = 'biometric_login_token';
  static const biometricUsernameKey = 'biometric_username';
  static const biometricPasswordKey = 'biometric_password';
  static const accountRequestDismissedMobileIdKey =
      'account_request_dismissed_mobile_id';
  static const tenantSlugKey = 'tenant_slug';
  static const tenantStatusKey = 'tenant_status';
  static const trialEndsAtKey = 'trial_ends_at';
  static const seatLimitKey = 'seat_limit';
  static const orgModelKey = 'org_model';
  static const labelOverridesKey = 'label_overrides';
  static const featuresKey = 'enabled_features';

  static bool _featuresLoaded = false;
  static Set<String> _cachedFeatures = <String>{};

  final FlutterSecureStorage secureStorage;

  static Map<String, dynamic>? decodeJwtPayload(String token) {
    try {
      final parts = token.split('.');
      if (parts.length < 2) return null;
      final normalized = base64Url.normalize(parts[1]);
      final payloadString = utf8.decode(base64Url.decode(normalized));
      return jsonDecode(payloadString) as Map<String, dynamic>;
    } catch (_) {
      return null;
    }
  }

  Future<void> saveUserSession({
    required String token,
    String? userId,
    String? employeeId,
    int? departmentId,
    int? branchId,
    String? userName,
    String? role,
    String? imageUrl,
    List<String> roles = const [],
    List<String> permissions = const [],
    String? orgModel,
    Map<String, dynamic>? labelOverrides,
    List<String>? features,
  }) async {
    _cachedToken = token;
    AuthTokenInterceptor.updateToken(token);
    await secureStorage.write(key: tokenKey, value: token);
    final payload = decodeJwtPayload(token);
    final resolvedEmployeeId =
        employeeId ??
        payload?['employeeId'] as String? ??
        payload?['EmployeeId'] as String?;
    if (resolvedEmployeeId != null && resolvedEmployeeId.isNotEmpty) {
      await secureStorage.write(key: employeeIdKey, value: resolvedEmployeeId);
    }
    if (userId != null && userId.isNotEmpty) {
      await secureStorage.write(key: userIdKey, value: userId);
    }
    if (departmentId != null) {
      await secureStorage.write(
        key: departmentIdKey,
        value: departmentId.toString(),
      );
    }
    if (branchId != null) {
      await secureStorage.write(key: branchIdKey, value: branchId.toString());
    }
    if (userName != null && userName.isNotEmpty) {
      await secureStorage.write(key: userNameKey, value: userName);
    }
    if (role != null && role.isNotEmpty) {
      await secureStorage.write(key: userRoleKey, value: role);
    }
    if (imageUrl != null && imageUrl.isNotEmpty) {
      await secureStorage.write(key: userImageUrlKey, value: imageUrl);
    }
    if (roles.isNotEmpty) {
      await secureStorage.write(key: userRolesKey, value: roles.join(','));
    }
    await secureStorage.write(
      key: permissionsKey,
      value: permissions.join(','),
    );
    if (orgModel != null && orgModel.isNotEmpty) {
      await secureStorage.write(key: orgModelKey, value: orgModel);
    }
    if (labelOverrides != null && labelOverrides.isNotEmpty) {
      await secureStorage.write(
        key: labelOverridesKey,
        value: jsonEncode(labelOverrides),
      );
    }
    if (features != null) {
      await saveFeatures(features);
    }
  }

  static String? _cachedToken;

  Future<String?> readToken() async {
    if (_cachedToken != null && _cachedToken!.isNotEmpty) {
      return _cachedToken;
    }
    final token = await secureStorage.read(key: tokenKey);
    _cachedToken = token;
    AuthTokenInterceptor.updateToken(token);
    return token;
  }

  Future<void> saveRefreshToken(String? refreshToken) async {
    if (refreshToken == null || refreshToken.isEmpty) return;
    await secureStorage.write(key: refreshTokenKey, value: refreshToken);
  }

  Future<String?> readUserId() => secureStorage.read(key: userIdKey);

  Future<String?> readEmployeeId() async {
    final direct = await secureStorage.read(key: employeeIdKey);
    if (direct != null && direct.isNotEmpty) return direct;
    final token = await readToken();
    if (token != null) {
      final payload = decodeJwtPayload(token);
      final fromToken =
          payload?['employeeId'] as String? ??
          payload?['EmployeeId'] as String?;
      if (fromToken != null && fromToken.isNotEmpty) {
        await secureStorage.write(key: employeeIdKey, value: fromToken);
        return fromToken;
      }
    }
    return readUserId();
  }

  Future<int?> readDepartmentId() async {
    final raw = await secureStorage.read(key: departmentIdKey);
    if (raw == null || raw.isEmpty) return null;
    return int.tryParse(raw);
  }

  Future<int?> readBranchId() async {
    final raw = await secureStorage.read(key: branchIdKey);
    return raw == null ? null : int.tryParse(raw);
  }

  Future<void> saveBranchId(int id) =>
      secureStorage.write(key: branchIdKey, value: id.toString());

  Future<void> saveDepartmentId(int id) =>
      secureStorage.write(key: departmentIdKey, value: id.toString());

  Future<String?> readUserName() => secureStorage.read(key: userNameKey);

  Future<String?> readUserImageUrl() =>
      secureStorage.read(key: userImageUrlKey);

  Future<void> saveUserImageUrl(String url) =>
      secureStorage.write(key: userImageUrlKey, value: url);

  Future<String?> readUserRole() => secureStorage.read(key: userRoleKey);

  Future<void> saveUserRole(String role) =>
      secureStorage.write(key: userRoleKey, value: role);

  Future<bool> isCurrentRoleAdmin() async {
    final activeRole = (await readUserRole())?.trim().toLowerCase();
    if (activeRole == 'admin' || activeRole == 'hr') {
      return true;
    }
    if (activeRole == 'supervisor' || activeRole == 'employee') {
      return false;
    }
    final roles = await readUserRoles();
    return roles.any(
      (r) => r.toLowerCase() == 'admin' || r.toLowerCase() == 'hr',
    );
  }

  Future<bool> isCurrentRoleSupervisor() async {
    final activeRole = (await readUserRole())?.trim().toLowerCase();
    if (activeRole == 'supervisor') return true;
    if (activeRole == 'admin' ||
        activeRole == 'hr' ||
        activeRole == 'employee') {
      return false;
    }
    final roles = await readUserRoles();
    return roles.any((r) => r.toLowerCase() == 'supervisor');
  }

  Future<List<String>> readUserRoles() async {
    final direct = await secureStorage.read(key: userRolesKey);
    if (direct != null && direct.isNotEmpty) {
      return direct
          .split(',')
          .map((r) => r.trim())
          .where((r) => r.isNotEmpty)
          .toSet()
          .toList();
    }
    final token = await readToken();
    if (token != null) {
      final payload = decodeJwtPayload(token);
      final rawRoles = payload?['roles'] ?? payload?['Roles'];
      if (rawRoles is List) {
        final list = rawRoles.map((r) => r.toString().trim()).toList();
        if (list.isNotEmpty) {
          await secureStorage.write(key: userRolesKey, value: list.join(','));
          return list;
        }
      }
    }
    final singleRole = await readUserRole();
    return singleRole != null && singleRole.isNotEmpty
        ? [singleRole]
        : const [];
  }

  Future<List<String>> readPermissions() async {
    final raw = await secureStorage.read(key: permissionsKey);
    if (raw == null || raw.isEmpty) return const [];
    return raw
        .split(',')
        .map((permission) => permission.trim())
        .where((permission) => permission.isNotEmpty)
        .toSet()
        .toList();
  }

  Future<void> enableBiometricLogin({
    required String role,
    String? token,
    String? username,
    String? password,
  }) async {
    await secureStorage.write(key: biometricRoleKey, value: role);
    await secureStorage.write(key: biometricEnabledKey, value: 'true');
    if (token != null && token.isNotEmpty) {
      await secureStorage.write(key: biometricTokenKey, value: token);
    }
    if (username != null && username.isNotEmpty) {
      await secureStorage.write(key: biometricUsernameKey, value: username);
    }
    if (password != null && password.isNotEmpty) {
      await secureStorage.write(key: biometricPasswordKey, value: password);
    }
  }

  Future<bool> isBiometricEnabled() async {
    final enabled = await secureStorage.read(key: biometricEnabledKey);
    return enabled == 'true';
  }

  Future<({String token, String role, String? username, String? password})?>
  readBiometricSession() async {
    final values = await secureStorage.readAll();
    if (values[biometricEnabledKey] != 'true') return null;

    final token = values[biometricTokenKey] ?? values[tokenKey];
    final role = values[biometricRoleKey];
    final username = values[biometricUsernameKey];
    final password = values[biometricPasswordKey];

    if ((token == null || token.isEmpty) &&
        (username == null || username.isEmpty)) {
      return null;
    }
    return (
      token: token ?? '',
      role: role ?? 'Employee',
      username: username,
      password: password,
    );
  }

  Future<void> disableBiometricLogin() async {
    await secureStorage.delete(key: biometricEnabledKey);
    await secureStorage.delete(key: biometricRoleKey);
    await secureStorage.delete(key: biometricTokenKey);
    await secureStorage.delete(key: biometricUsernameKey);
    await secureStorage.delete(key: biometricPasswordKey);
  }

  Future<String?> readTenantSlug() async {
    if (_cachedTenantSlug != null) return _cachedTenantSlug;
    final slug = await secureStorage.read(key: tenantSlugKey);
    _cachedTenantSlug = slug;
    AuthTokenInterceptor.updateTenantSlug(slug);
    return slug;
  }

  Future<void> saveTenantSlug(String slug) async {
    _cachedTenantSlug = slug;
    AuthTokenInterceptor.updateTenantSlug(slug);
    await secureStorage.write(key: tenantSlugKey, value: slug);
  }

  static String? _cachedTenantSlug;

  Future<void> saveTrialInfo({
    required String? tenantStatus,
    required DateTime? trialEndsAt,
    required int? seatLimit,
  }) async {
    if (tenantStatus != null) {
      await secureStorage.write(key: tenantStatusKey, value: tenantStatus);
    } else {
      await secureStorage.delete(key: tenantStatusKey);
    }
    if (trialEndsAt != null) {
      await secureStorage.write(
        key: trialEndsAtKey,
        value: trialEndsAt.toIso8601String(),
      );
    } else {
      await secureStorage.delete(key: trialEndsAtKey);
    }
    if (seatLimit != null) {
      await secureStorage.write(key: seatLimitKey, value: seatLimit.toString());
    } else {
      await secureStorage.delete(key: seatLimitKey);
    }
  }

  Future<({String? tenantStatus, DateTime? trialEndsAt, int? seatLimit})>
  readTrialInfo() async {
    final values = await secureStorage.readAll();
    final rawTrialEndsAt = values[trialEndsAtKey];
    final rawSeatLimit = values[seatLimitKey];
    return (
      tenantStatus: values[tenantStatusKey],
      trialEndsAt: rawTrialEndsAt != null
          ? DateTime.tryParse(rawTrialEndsAt)
          : null,
      seatLimit: rawSeatLimit != null ? int.tryParse(rawSeatLimit) : null,
    );
  }

  Future<String?> readAccountRequestDismissedMobileId() =>
      secureStorage.read(key: accountRequestDismissedMobileIdKey);

  Future<void> dismissAccountRequestForMobileId(String mobileId) =>
      secureStorage.write(
        key: accountRequestDismissedMobileIdKey,
        value: mobileId,
      );

  Future<void> clearAccountRequestDismissal() =>
      secureStorage.delete(key: accountRequestDismissedMobileIdKey);

  Future<void> saveOrgConfig({
    String? orgModel,
    Map<String, dynamic>? labelOverrides,
  }) async {
    if (orgModel != null && orgModel.isNotEmpty) {
      await secureStorage.write(key: orgModelKey, value: orgModel);
    } else {
      await secureStorage.delete(key: orgModelKey);
    }
    if (labelOverrides != null && labelOverrides.isNotEmpty) {
      await secureStorage.write(
        key: labelOverridesKey,
        value: jsonEncode(labelOverrides),
      );
    } else {
      await secureStorage.delete(key: labelOverridesKey);
    }
  }

  Future<String?> readOrgModel() => secureStorage.read(key: orgModelKey);

  Future<bool> isContractorWorker() async {
    final model = await readOrgModel();
    return model == 'contractor_worker';
  }

  Future<Map<String, dynamic>?> readLabelOverrides() async {
    final raw = await secureStorage.read(key: labelOverridesKey);
    if (raw == null || raw.isEmpty) return null;
    try {
      final decoded = jsonDecode(raw);
      if (decoded is Map<String, dynamic>) return decoded;
      return null;
    } catch (_) {
      return null;
    }
  }

  Future<void> saveFeatures(List<String> features) async {
    _cachedFeatures = features.map((f) => f.trim().toLowerCase()).toSet();
    _featuresLoaded = true;
    await secureStorage.write(key: featuresKey, value: features.join(','));
  }

  Future<Set<String>> readFeatures() async {
    if (_featuresLoaded) {
      return _cachedFeatures;
    }
    final raw = await secureStorage.read(key: featuresKey);
    if (raw == null) {
      return const {};
    }
    _cachedFeatures = raw
        .split(',')
        .map((f) => f.trim().toLowerCase())
        .where((f) => f.isNotEmpty)
        .toSet();
    _featuresLoaded = true;
    return _cachedFeatures;
  }

  bool isFeatureEnabled(String featureKey) {
    if (!_featuresLoaded) return true;
    return _cachedFeatures.contains(featureKey.trim().toLowerCase());
  }

  Future<void> clear() async {
    _cachedToken = null;
    _featuresLoaded = false;
    _cachedFeatures.clear();
    AuthTokenInterceptor.updateToken(null);
    await secureStorage.delete(key: tokenKey);
    await secureStorage.delete(key: refreshTokenKey);
    await secureStorage.delete(key: userIdKey);
    await secureStorage.delete(key: departmentIdKey);
    await secureStorage.delete(key: branchIdKey);
    await secureStorage.delete(key: userNameKey);
    await secureStorage.delete(key: userRoleKey);
    await secureStorage.delete(key: userRolesKey);
    await secureStorage.delete(key: permissionsKey);
    await secureStorage.delete(key: userImageUrlKey);
    await secureStorage.delete(key: tenantStatusKey);
    await secureStorage.delete(key: trialEndsAtKey);
    await secureStorage.delete(key: seatLimitKey);
    await secureStorage.delete(key: orgModelKey);
    await secureStorage.delete(key: labelOverridesKey);
    await secureStorage.delete(key: featuresKey);
  }

  Future<void> clearTenant() async {
    await clear();
    await disableBiometricLogin();
    _cachedTenantSlug = null;
    AuthTokenInterceptor.updateTenantSlug(null);
    await secureStorage.delete(key: tenantSlugKey);
  }
}
