import '../../domain/repositories/auth_repository.dart';
import '../models/user_model.dart';
import '../sources/auth_remote_source.dart';
import '../../../../core/storage/session_manager.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteSource remoteSource;
  final SessionManager sessionManager;

  AuthRepositoryImpl({
    required this.remoteSource,
    required this.sessionManager,
  });

  @override
  Future<void> login(String email, String password) async {
    final token = await remoteSource.login(email, password);
    await sessionManager.saveToken(token);
    
    // Immediately load & cache profile upon successful auth
    final userMap = await remoteSource.getUserProfile();
    await sessionManager.saveUserData(userMap);
  }

  @override
  Future<void> signup(String email, String password) async {
    final token = await remoteSource.signup(email, password);
    await sessionManager.saveToken(token);
    
    final userMap = await remoteSource.getUserProfile();
    await sessionManager.saveUserData(userMap);
  }

  @override
  Future<UserModel?> getUser() async {
    final cached = sessionManager.getUserData();
    if (cached != null) {
      return UserModel.fromJson(cached);
    }
    return null;
  }

  @override
  bool isLoggedIn() => sessionManager.isLoggedIn();

  @override
  void logout() => sessionManager.logout();
}
