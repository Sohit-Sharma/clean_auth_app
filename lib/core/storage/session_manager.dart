import 'package:get_storage/get_storage.dart';

class SessionManager {
  final GetStorage _storage = GetStorage();
  static const String _keyToken = 'auth_token';
  static const String _keyUserData = 'user_data';

  Future<void> saveToken(String token) async {
    await _storage.write(_keyToken, token);
  }

  String? getToken() {
    return _storage.read<String>(_keyToken);
  }

  Future<void> saveUserData(Map<String, dynamic> json) async {
    await _storage.write(_keyUserData, json);
  }

  Map<String, dynamic>? getUserData() {
    return _storage.read<Map<String, dynamic>>(_keyUserData);
  }

  bool isLoggedIn() {
    return getToken() != null;
  }

  Future<void> logout() async {
    await _storage.remove(_keyToken);
    await _storage.remove(_keyUserData);
  }
}
