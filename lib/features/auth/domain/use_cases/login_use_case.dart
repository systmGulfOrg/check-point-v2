import 'dart:async';

import 'package:check_point_v2/core/core.dart';
import 'package:check_point_v2/features/auth/data/models/login/login_request_model.dart';
import 'package:check_point_v2/features/auth/data/models/login/login_response_model.dart';
import 'package:check_point_v2/features/auth/data/repos/auth_repo.dart';

class LoginUseCase {
  LoginUseCase({
    required this.authRepo,
    required this.deviceIdentityProvider,
    required this.authSessionStorage,
    required this.biometricAuthService,
    required this.pushTokenRegistrar,
  });

  final AuthRepo authRepo;
  final DeviceIdentityProvider deviceIdentityProvider;
  final AuthSessionStorage authSessionStorage;
  final BiometricAuthService biometricAuthService;
  final PushTokenRegistrarContract pushTokenRegistrar;

  Future<ApiResult<LoginResponseModel>> call({
    required String userName,
    required String password,
    required String role,
    required bool enableBiometricLogin,
  }) async {
    final request = LoginRequestModel(
      userName: userName,
      password: password,
      mobileId: deviceIdentityProvider.mobileId,
    );

    final result = await authRepo.login(request);

    return result.when(
      success: (data) async {
        final hasSelectedRole = data.allRoles.any(
          (userRole) =>
              userRole.trim().toLowerCase() == role.trim().toLowerCase(),
        );

        if (!hasSelectedRole) {
          return const ApiResult.failure(
            ApiFailure(messageKey: 'errors.roleMismatch'),
          );
        }

        await authSessionStorage.saveUserSession(
          token: data.token ?? '',
          userId: data.id,
          employeeId: data.employeeId,
          userName: data.userName ?? data.name,
          role: role,
          roles: data.allRoles,
          branchId: data.branchId,
          imageUrl: data.imageUrl,
          permissions: data.permissions ?? const [],
          orgModel: data.orgModel,
          labelOverrides: data.labelOverrides,
          features: data.features,
        );
        await authSessionStorage.saveRefreshToken(data.refreshToken);
        await authSessionStorage.saveTrialInfo(
          tenantStatus: data.tenantStatus,
          trialEndsAt: data.trialEndsAt,
          seatLimit: data.seatLimit,
        );

        if (enableBiometricLogin && await biometricAuthService.isAvailable()) {
          await authSessionStorage.enableBiometricLogin(
            role: role,
            token: data.token,
            username: userName,
            password: password,
          );
        } else if (!enableBiometricLogin) {
          await authSessionStorage.disableBiometricLogin();
        }

        unawaited(pushTokenRegistrar.start());

        return ApiResult.success(data);
      },
      failure: ApiResult.failure,
    );
  }
}
