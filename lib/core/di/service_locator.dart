import 'package:get_it/get_it.dart';
import '../network/api_client.dart';
import '../storage/session_manager.dart';
import '../../features/auth/data/sources/auth_remote_source.dart';
import '../../features/auth/domain/repositories/auth_repository.dart';
import '../../features/auth/data/repositories/auth_repository_impl.dart';

final getIt = GetIt.instance;

Future<void> setupLocator() async {
  // Core Infrastructure
  getIt.registerSingleton<ApiClient>(ApiClient());
  getIt.registerSingleton<SessionManager>(SessionManager());

  // Remote Data Sources
  getIt.registerLazySingleton<AuthRemoteSource>(
    () => AuthRemoteSourceImpl(getIt<ApiClient>().dio),
  );

  // Repositories
  getIt.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(
      remoteSource: getIt<AuthRemoteSource>(),
      sessionManager: getIt<SessionManager>(),
    ),
  );
}
