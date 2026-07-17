import 'package:dio/dio.dart';

abstract class AuthRemoteSource {
  Future<String> login(String email, String password);
  Future<String> signup(String email, String password);
  Future<Map<String, dynamic>> getUserProfile();
}

class AuthRemoteSourceImpl implements AuthRemoteSource {
  final Dio _dio;

  AuthRemoteSourceImpl(this._dio);

  @override
  Future<String> login(String email, String password) async {
    final response = await _dio.post('login', data: {
      'email': email,
      'password': password,
    });
    return response.data['token'];
  }

  @override
  Future<String> signup(String email, String password) async {
    final response = await _dio.post('register', data: {
      'email': email,
      'password': password,
    });
    return response.data['token'];
  }

  @override
  Future<Map<String, dynamic>> getUserProfile() async {
    // We simulate profile reading by fetching a user (Reqres returns Eve Holt for ID 4)
    final response = await _dio.get('users/4');
    return response.data['data'];
  }
}
