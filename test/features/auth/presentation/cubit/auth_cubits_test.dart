import 'dart:io';

import 'package:flutter/services.dart';
import 'package:check_point_v2/core/utils/app_image_compressor.dart';
import 'package:check_point_v2/core/network/api_result.dart';
import 'package:check_point_v2/core/network/device_identity_provider.dart';
import 'package:check_point_v2/core/auth/auth_session_storage.dart';
import 'package:check_point_v2/core/auth/biometric_auth_service.dart';
import 'package:check_point_v2/features/auth/data/models/account_request/account_request_model.dart';
import 'package:check_point_v2/features/auth/data/models/account_request/account_request_status_model.dart';
import 'package:check_point_v2/features/auth/data/models/login/login_request_model.dart';
import 'package:check_point_v2/features/auth/data/models/login/login_response_model.dart';
import 'package:check_point_v2/features/auth/data/models/tenant/tenant_lookup_model.dart';
import 'package:check_point_v2/features/auth/data/models/trial_signup/trial_signup_model.dart';
import 'package:check_point_v2/features/auth/data/models/trial_signup/trial_signup_request_body.dart';
import 'package:check_point_v2/features/auth/data/repos/auth_repo.dart';
import 'package:check_point_v2/features/auth/domain/use_cases/login_use_case.dart';
import 'package:check_point_v2/features/auth/presentation/cubit/login/login_cubit.dart';
import 'package:check_point_v2/features/auth/presentation/cubit/login/login_state.dart';
import 'package:check_point_v2/features/auth/presentation/cubit/request_account/request_account_cubit.dart';
import 'package:check_point_v2/features/auth/presentation/cubit/request_account/request_account_state.dart';
import 'package:check_point_v2/features/auth/presentation/cubit/session/auth_session_cubit.dart';
import 'package:check_point_v2/features/auth/presentation/cubit/session/auth_session_state.dart';
import 'package:check_point_v2/core/network/api_failure.dart';
import 'package:check_point_v2/core/services/push_token_registrar.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:local_auth/local_auth.dart';

class _FakeDeviceIdentityProvider extends DeviceIdentityProvider {
  _FakeDeviceIdentityProvider({
    required this.fakeMobileId,
    required this.fakeDeviceToken,
  });

  final String fakeMobileId;
  final String fakeDeviceToken;

  @override
  String get mobileId => fakeMobileId;

  @override
  String get deviceToken => fakeDeviceToken;
}

class _FakeAuthRepo implements AuthRepo {
  @override
  Future<ApiResult<AccountRequestStatusModel?>> getAccountRequestStatus(
    String mobileId,
  ) async => const ApiResult.success(null);

  @override
  Future<ApiResult<bool>> requestDeviceTransfer(
    LoginRequestModel request,
  ) async => const ApiResult.success(true);
  _FakeAuthRepo({
    required this.loginResponse,
    this.deleteResult = const ApiResult.success(null),
  });

  final LoginResponseModel loginResponse;
  final ApiResult<void> deleteResult;
  final loginRequests = <LoginRequestModel>[];
  final accountRequests = <AccountRequestModel>[];
  final deletePasswords = <String>[];

  @override
  Future<ApiResult<void>> deleteMyAccount(String password) async {
    deletePasswords.add(password);
    return deleteResult;
  }

  @override
  Future<ApiResult<LoginResponseModel>> login(LoginRequestModel request) async {
    loginRequests.add(request);
    return ApiResult.success(loginResponse);
  }

  @override
  Future<ApiResult<void>> requestAccount(AccountRequestModel request) async {
    accountRequests.add(request);
    return const ApiResult.success(null);
  }

  @override
  Future<ApiResult<TenantLookupModel>> verifyTenant(String tenantSlug) async =>
      ApiResult.success(
        TenantLookupModel(
          valid: true,
          tenantStatus: 'ACTIVE',
          tenantSlug: tenantSlug,
        ),
      );

  @override
  Future<ApiResult<TrialSignupModel>> createTrialSignup(
    TrialSignupRequestBody request,
  ) async => ApiResult.success(
    TrialSignupModel(companyName: request.companyName, slug: request.slug),
  );
}

class _FakeAuthSessionStorage extends AuthSessionStorage {
  _FakeAuthSessionStorage()
    : super(secureStorage: const FlutterSecureStorage());

  final _storage = <String, String>{};

  @override
  Future<void> enableBiometricLogin({
    required String role,
    String? token,
    String? username,
    String? password,
  }) async {}

  @override
  Future<void> disableBiometricLogin() async {}

  @override
  Future<void> saveUserSession({
    required String token,
    String? userId,
    String? employeeId,
    int? departmentId,
    int? branchId,
    String? userName,
    String? role,
    String? imageUrl,
    String? orgModel,
    Map<String, dynamic>? labelOverrides,
    List<String> roles = const [],
    List<String> permissions = const [],
    List<String>? features,
  }) async {
    _storage[AuthSessionStorage.tokenKey] = token;
  }

  @override
  Future<String?> readToken() async => _storage[AuthSessionStorage.tokenKey];

  @override
  Future<void> clear() async => _storage.clear();

  @override
  Future<void> clearAccountRequestDismissal() async {}
}

class _FakeBiometricAuthService extends BiometricAuthService {
  _FakeBiometricAuthService()
    : super(localAuthentication: LocalAuthentication());

  @override
  Future<bool> isAvailable() async => false;
}

/// LoginUseCase/AuthSessionCubit depend on the narrow
/// PushTokenRegistrarContract, not the concrete PushTokenRegistrar — so this
/// fake needs no FirebaseMessaging instance at all.
class _NoopPushTokenRegistrar implements PushTokenRegistrarContract {
  int stopCalls = 0;

  @override
  Future<void> start() async {}

  @override
  Future<void> stop() async => stopCalls++;
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  FlutterSecureStorage.setMockInitialValues({});

  group('LoginCubit', () {
    test('builds the login request with device identity from DI', () async {
      final loginResponse = const LoginResponseModel(
        id: '1',
        userName: 'ahmed',
        name: 'Ahmed Mohamed',
        roles: ['Admin'],
        token: 'token-123',
      );
      final repo = _FakeAuthRepo(loginResponse: loginResponse);
      final deviceIdentityProvider = _FakeDeviceIdentityProvider(
        fakeMobileId: 'mobile-123',
        fakeDeviceToken: 'token-abc',
      );
      final sessionStorage = _FakeAuthSessionStorage();
      final biometricAuthService = _FakeBiometricAuthService();

      final loginUseCase = LoginUseCase(
        authRepo: repo,
        deviceIdentityProvider: deviceIdentityProvider,
        authSessionStorage: sessionStorage,
        biometricAuthService: biometricAuthService,
        pushTokenRegistrar: _NoopPushTokenRegistrar(),
      );

      final cubit = LoginCubit(
        loginUseCase: loginUseCase,
        authSessionStorage: sessionStorage,
        biometricAuthService: biometricAuthService,
      );
      addTearDown(cubit.close);

      expectLater(
        cubit.stream,
        emitsInOrder([
          const LoginState.loading(),
          LoginState.success(loginResponse, selectedRole: 'Admin'),
        ]),
      );

      await cubit.login(
        userName: 'ahmed',
        password: 'secret',
        role: 'Admin',
        enableBiometricLogin: false,
      );

      expect(repo.loginRequests, hasLength(1));
      expect(repo.loginRequests.single.userName, 'ahmed');
      expect(repo.loginRequests.single.password, 'secret');
      expect(repo.loginRequests.single.mobileId, 'mobile-123');
    });

    test(
      'emits role mismatch when the selected role is not assigned',
      () async {
        final loginResponse = const LoginResponseModel(
          id: '1',
          userName: 'ahmed',
          roles: ['Employee'],
          token: 'token-123',
        );
        final repo = _FakeAuthRepo(loginResponse: loginResponse);
        final deviceIdentityProvider = _FakeDeviceIdentityProvider(
          fakeMobileId: 'mobile-123',
          fakeDeviceToken: 'token-abc',
        );
        final sessionStorage = _FakeAuthSessionStorage();
        final biometricAuthService = _FakeBiometricAuthService();

        final loginUseCase = LoginUseCase(
          authRepo: repo,
          deviceIdentityProvider: deviceIdentityProvider,
          authSessionStorage: sessionStorage,
          biometricAuthService: biometricAuthService,
          pushTokenRegistrar: _NoopPushTokenRegistrar(),
        );

        final cubit = LoginCubit(
          loginUseCase: loginUseCase,
          authSessionStorage: sessionStorage,
          biometricAuthService: biometricAuthService,
        );
        addTearDown(cubit.close);

        expectLater(
          cubit.stream,
          emitsInOrder([
            const LoginState.loading(),
            const LoginState.error('errors.roleMismatch'),
          ]),
        );

        await cubit.login(
          userName: 'ahmed',
          password: 'secret',
          role: 'Admin',
          enableBiometricLogin: false,
        );
      },
    );
  });

  group('RequestAccountCubit', () {
    test('builds the account request with device identity from DI', () async {
      final repo = _FakeAuthRepo(
        loginResponse: const LoginResponseModel(
          id: '1',
          userName: 'ahmed',
          name: 'Ahmed Mohamed',
          token: 'token-123',
        ),
      );
      final cubit = RequestAccountCubit(
        authRepo: repo,
        deviceIdentityProvider: _FakeDeviceIdentityProvider(
          fakeMobileId: 'mobile-456',
          fakeDeviceToken: 'device-token-456',
        ),
        authSessionStorage: AuthSessionStorage(
          secureStorage: const FlutterSecureStorage(),
        ),
      );
      addTearDown(cubit.close);

      expectLater(
        cubit.stream,
        emitsInOrder([
          const RequestAccountState.loading(),
          const RequestAccountState.success(),
        ]),
      );

      await cubit.submit(name: 'Ahmed Mohamed');

      expect(repo.accountRequests, hasLength(1));
      expect(repo.accountRequests.single.name, 'Ahmed Mohamed');
      expect(repo.accountRequests.single.mobileId, 'mobile-456');
      expect(repo.accountRequests.single.deviceToken, 'device-token-456');
    });
  });

  group('RequestAccountCubit photo', () {
    final originalEncoder = AppImageCompressor.encodeJpeg;
    late File photo;

    setUp(() async {
      photo = File(
        '${Directory.systemTemp.createTempSync('req-photo').path}/me.jpg',
      )..writeAsBytesSync(List.filled(2048, 9));
    });

    tearDown(() => AppImageCompressor.encodeJpeg = originalEncoder);

    RequestAccountCubit build(_FakeAuthRepo repo) => RequestAccountCubit(
      authRepo: repo,
      deviceIdentityProvider: _FakeDeviceIdentityProvider(
        fakeMobileId: 'mobile-456',
        fakeDeviceToken: 'device-token-456',
      ),
      authSessionStorage: AuthSessionStorage(
        secureStorage: const FlutterSecureStorage(),
      ),
    );

    test('sends the compressed JPEG once, in imageUrl only', () async {
      AppImageCompressor.encodeJpeg = (_, _, _) async =>
          Uint8List.fromList([1, 2, 3]);
      final repo = _FakeAuthRepo(
        loginResponse: const LoginResponseModel(id: '1'),
      );
      final cubit = build(repo);
      addTearDown(cubit.close);

      await cubit.submit(name: 'Ahmed', photoPath: photo.path);

      expect(
        repo.accountRequests.single.imageUrl,
        'data:image/jpeg;base64,AQID',
      );
      expect(repo.accountRequests.single.photoPath, isNull);
    });

    test(
      'emits errors.imageProcessing and sends nothing when the photo cannot be processed',
      () async {
        AppImageCompressor.encodeJpeg = (_, _, _) async =>
            throw PlatformException(code: 'decode');
        final repo = _FakeAuthRepo(
          loginResponse: const LoginResponseModel(id: '1'),
        );
        final cubit = build(repo);
        addTearDown(cubit.close);

        expectLater(
          cubit.stream,
          emitsInOrder([
            const RequestAccountState.loading(),
            const RequestAccountState.error('errors.imageProcessing'),
          ]),
        );
        await cubit.submit(name: 'Ahmed', photoPath: photo.path);

        expect(repo.accountRequests, isEmpty);
      },
    );
  });

  group('AuthSessionCubit.deleteAccount', () {
    const anyLogin = LoginResponseModel(id: '1', userName: 'ahmed');

    test('deletes the account, then clears the device session', () async {
      final repo = _FakeAuthRepo(loginResponse: anyLogin);
      final storage = _FakeAuthSessionStorage();
      await storage.saveUserSession(token: 'token-123');
      final push = _NoopPushTokenRegistrar();
      final cubit = AuthSessionCubit(
        authSessionStorage: storage,
        pushTokenRegistrar: push,
        authRepo: repo,
      );
      addTearDown(cubit.close);

      expectLater(
        cubit.stream,
        emitsInOrder([
          const AuthSessionState.loading(),
          const AuthSessionState.success(),
        ]),
      );

      await cubit.deleteAccount('secret');

      expect(repo.deletePasswords, ['secret']);
      expect(await storage.readToken(), isNull);
      expect(push.stopCalls, 1);
    });

    test('keeps the session and emits the error key when it fails', () async {
      final repo = _FakeAuthRepo(
        loginResponse: anyLogin,
        deleteResult: const ApiResult.failure(
          ApiFailure(messageKey: 'auth.deleteAccount.wrongPassword'),
        ),
      );
      final storage = _FakeAuthSessionStorage();
      await storage.saveUserSession(token: 'token-123');
      final push = _NoopPushTokenRegistrar();
      final cubit = AuthSessionCubit(
        authSessionStorage: storage,
        pushTokenRegistrar: push,
        authRepo: repo,
      );
      addTearDown(cubit.close);

      expectLater(
        cubit.stream,
        emitsInOrder([
          const AuthSessionState.loading(),
          const AuthSessionState.error('auth.deleteAccount.wrongPassword'),
        ]),
      );

      await cubit.deleteAccount('wrong');

      expect(await storage.readToken(), 'token-123');
      expect(push.stopCalls, 0);
    });
  });
}
