import '../../data/models/user_model.dart';

abstract class AuthRepository {
  Future<void> login(String email, String password);
  Future<void> signup(String email, String password);
  Future<UserModel?> getUser();
  bool isLoggedIn();
  void logout();
}
