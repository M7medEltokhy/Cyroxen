// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:dio/dio.dart' as _i361;
import 'package:flutter_secure_storage/flutter_secure_storage.dart' as _i558;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:shared_preferences/shared_preferences.dart' as _i460;

import 'feature/auth/data/data_sources/auth_api_service.dart' as _i830;
import 'feature/auth/data/data_sources/mobile_login_service.dart' as _i1066;
import 'feature/auth/data/repositories/auth_repository_impl.dart' as _i77;
import 'feature/auth/data/services/unconfigured_google_id_token_provider.dart'
    as _i522;
import 'feature/auth/domain/repositories/auth_repository.dart' as _i981;
import 'feature/auth/domain/services/google_id_token_provider.dart' as _i642;
import 'feature/auth/domain/use_cases/complete_mfa_setup_use_case.dart'
    as _i636;
import 'feature/auth/domain/use_cases/forgot_password_use_case.dart' as _i568;
import 'feature/auth/domain/use_cases/get_mfa_setup_info_use_case.dart'
    as _i351;
import 'feature/auth/domain/use_cases/login_with_google_use_case.dart' as _i243;
import 'feature/auth/domain/use_cases/login_with_password_use_case.dart'
    as _i443;
import 'feature/auth/domain/use_cases/logout_use_case.dart' as _i807;
import 'feature/auth/domain/use_cases/restore_session_use_case.dart' as _i258;
import 'feature/auth/domain/use_cases/verify_mfa_use_case.dart' as _i740;
import 'feature/auth/presentation/controller/forgot_password_cubit.dart'
    as _i230;
import 'feature/auth/presentation/controller/login_cubit.dart' as _i336;
import 'feature/auth/presentation/controller/mfa_cubit.dart' as _i173;
import 'feature/auth/presentation/controller/session_cubit.dart' as _i571;
import 'feature/home/data/data_sources/mobile_api_service.dart' as _i314;
import 'feature/home/data/repositories/mobile_feed_repository.dart' as _i713;
import 'feature/home/data/repositories/mobile_feed_repository_impl.dart'
    as _i295;
import 'feature/home/presentation/controller/home_feed_cubit.dart' as _i416;
import 'src/config/app_config.dart' as _i946;
import 'src/core/controller/theme_cubit.dart' as _i346;
import 'src/core/di/app_module.dart' as _i158;
import 'src/core/di/network_module.dart' as _i1011;
import 'src/core/navigation/app_router.dart' as _i127;
import 'src/core/preferences/prefs.dart' as _i720;
import 'src/core/session/secure_token_storage.dart' as _i16;
import 'src/core/session/session_expired_notifier.dart' as _i457;
import 'src/core/session/token_storage.dart' as _i551;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  Future<_i174.GetIt> init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) async {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final appModule = _$AppModule();
    final networkModule = _$NetworkModule();
    await gh.factoryAsync<_i460.SharedPreferences>(
      () => appModule.prefs,
      preResolve: true,
    );
    gh.singleton<_i127.AppRouter>(() => appModule.appRouter);
    gh.lazySingleton<_i946.AppConfig>(() => const _i946.AppConfig());
    gh.lazySingleton<_i558.FlutterSecureStorage>(() => appModule.secureStorage);
    gh.lazySingleton<_i457.SessionExpiredNotifier>(
      () => _i457.SessionExpiredNotifier(),
    );
    gh.lazySingleton<_i642.GoogleIdTokenProvider>(
      () => _i522.UnconfiguredGoogleIdTokenProvider(),
    );
    gh.lazySingleton<_i551.TokenStorage>(
      () => _i16.SecureTokenStorage(gh<_i558.FlutterSecureStorage>()),
    );
    gh.lazySingleton<_i720.Prefs>(
      () => _i720.Prefs(gh<_i460.SharedPreferences>()),
    );
    gh.lazySingleton<_i361.Dio>(
      () => networkModule.baseDio(gh<_i946.AppConfig>()),
      instanceName: 'baseDio',
    );
    gh.lazySingleton<_i346.ThemeCubit>(
      () => _i346.ThemeCubit(gh<_i720.Prefs>()),
    );
    gh.lazySingleton<_i361.Dio>(
      () => networkModule.mobileDio(
        gh<_i361.Dio>(instanceName: 'baseDio'),
        gh<_i551.TokenStorage>(),
      ),
      instanceName: 'mobileDio',
    );
    gh.lazySingleton<_i314.MobileApiService>(
      () => networkModule.mobileApiService(
        gh<_i361.Dio>(instanceName: 'mobileDio'),
      ),
    );
    gh.lazySingleton<_i361.Dio>(
      () => networkModule.dio(
        gh<_i361.Dio>(instanceName: 'baseDio'),
        gh<_i551.TokenStorage>(),
        gh<_i457.SessionExpiredNotifier>(),
      ),
    );
    gh.lazySingleton<_i713.MobileFeedRepository>(
      () => _i295.MobileFeedRepositoryImpl(gh<_i314.MobileApiService>()),
    );
    gh.lazySingleton<_i1066.MobileLoginService>(
      () => _i1066.MobileLoginService(
        gh<_i314.MobileApiService>(),
        gh<_i551.TokenStorage>(),
      ),
    );
    gh.lazySingleton<_i830.AuthApiService>(
      () => networkModule.authApiService(gh<_i361.Dio>()),
    );
    gh.lazySingleton<_i416.HomeFeedCubit>(
      () => _i416.HomeFeedCubit(gh<_i713.MobileFeedRepository>()),
    );
    gh.factory<_i981.AuthRepository>(
      () => _i77.AuthRepositoryImpl(
        gh<_i830.AuthApiService>(),
        gh<_i551.TokenStorage>(),
      ),
    );
    gh.factory<_i636.CompleteMfaSetupUseCase>(
      () => _i636.CompleteMfaSetupUseCase(gh<_i981.AuthRepository>()),
    );
    gh.factory<_i568.ForgotPasswordUseCase>(
      () => _i568.ForgotPasswordUseCase(gh<_i981.AuthRepository>()),
    );
    gh.factory<_i351.GetMfaSetupInfoUseCase>(
      () => _i351.GetMfaSetupInfoUseCase(gh<_i981.AuthRepository>()),
    );
    gh.factory<_i243.LoginWithGoogleUseCase>(
      () => _i243.LoginWithGoogleUseCase(gh<_i981.AuthRepository>()),
    );
    gh.factory<_i443.LoginWithPasswordUseCase>(
      () => _i443.LoginWithPasswordUseCase(gh<_i981.AuthRepository>()),
    );
    gh.factory<_i807.LogoutUseCase>(
      () => _i807.LogoutUseCase(gh<_i981.AuthRepository>()),
    );
    gh.factory<_i258.RestoreSessionUseCase>(
      () => _i258.RestoreSessionUseCase(gh<_i981.AuthRepository>()),
    );
    gh.factory<_i740.VerifyMfaUseCase>(
      () => _i740.VerifyMfaUseCase(gh<_i981.AuthRepository>()),
    );
    gh.lazySingleton<_i571.SessionCubit>(
      () => _i571.SessionCubit(
        gh<_i258.RestoreSessionUseCase>(),
        gh<_i807.LogoutUseCase>(),
        gh<_i457.SessionExpiredNotifier>(),
      ),
    );
    gh.factoryParam<_i173.MfaCubit, String, dynamic>(
      (ticket, _) => _i173.MfaCubit(
        ticket,
        gh<_i740.VerifyMfaUseCase>(),
        gh<_i351.GetMfaSetupInfoUseCase>(),
        gh<_i636.CompleteMfaSetupUseCase>(),
        gh<_i571.SessionCubit>(),
      ),
    );
    gh.factory<_i336.LoginCubit>(
      () => _i336.LoginCubit(
        gh<_i443.LoginWithPasswordUseCase>(),
        gh<_i243.LoginWithGoogleUseCase>(),
        gh<_i642.GoogleIdTokenProvider>(),
        gh<_i571.SessionCubit>(),
      ),
    );
    gh.factory<_i230.ForgotPasswordCubit>(
      () => _i230.ForgotPasswordCubit(gh<_i568.ForgotPasswordUseCase>()),
    );
    return this;
  }
}

class _$AppModule extends _i158.AppModule {}

class _$NetworkModule extends _i1011.NetworkModule {}
