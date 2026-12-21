import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get_it/get_it.dart';
import 'data/network/auth_client.dart';
import 'data/local/profile_local_data_source.dart';
import 'data/repo/auth_repository_impl.dart';
import 'domain/repository/auth_repository.dart';
import 'domain/usecase/send_otp_usecase.dart';
import 'domain/usecase/signup_usecase.dart';
import 'domain/usecase/login_usecase.dart';
import 'presentation/auth/bloc/signup_bloc.dart';
import 'presentation/auth/bloc/login_bloc.dart';

final getIt = GetIt.instance;

/// Call this once in [main] before [runApp].
void setupDependencies() {
  // ── Storage ──────────────────────────────────────────────────────────────
  getIt.registerLazySingleton<FlutterSecureStorage>(
    () => const FlutterSecureStorage(),
  );

  // ── Network ──────────────────────────────────────────────────────────────
  getIt.registerLazySingleton<AuthClient>(() => AuthClient.instance);
  getIt.registerLazySingleton<ProfileLocalDataSource>(
    ProfileLocalDataSource.new,
  );

  // ── Repositories ─────────────────────────────────────────────────────────
  getIt.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(
      getIt<AuthClient>(),
      getIt<FlutterSecureStorage>(),
    ),
  );

  // ── Use cases ─────────────────────────────────────────────────────────────
  getIt.registerFactory<SendOtpUseCase>(
    () => SendOtpUseCase(getIt<AuthRepository>()),
  );
  getIt.registerFactory<SignupUseCase>(
    () => SignupUseCase(getIt<AuthRepository>()),
  );
  getIt.registerFactory<LoginUseCase>(
    () => LoginUseCase(getIt<AuthRepository>()),
  );

  // ── BLoCs (factory = new instance per route) ─────────────────────────────
  getIt.registerFactory<SignupBloc>(
    () => SignupBloc(
      sendOtpUseCase: getIt<SendOtpUseCase>(),
      signupUseCase: getIt<SignupUseCase>(),
      profileLocalDataSource: getIt<ProfileLocalDataSource>(),
    ),
  );
  getIt.registerFactory<LoginBloc>(
    () => LoginBloc(
      sendOtpUseCase: getIt<SendOtpUseCase>(),
      loginUseCase: getIt<LoginUseCase>(),
      profileLocalDataSource: getIt<ProfileLocalDataSource>(),
    ),
  );
}
