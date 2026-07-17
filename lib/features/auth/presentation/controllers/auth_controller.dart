import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../domain/repositories/auth_repository.dart';
import '../../data/models/user_model.dart';

class AuthController extends GetxController {
  final AuthRepository authRepository;

  AuthController({required this.authRepository});

  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  final isLoading = false.obs;
  final user = Rxn<UserModel>();

  @override
  void onInit() {
    super.onInit();
    if (authRepository.isLoggedIn()) {
      loadUser();
    }
  }

  Future<void> loadUser() async {
    final userData = await authRepository.getUser();
    user.value = userData;
  }

  Future<void> login() async {
    _runAuthAction(() => authRepository.login(
      emailController.text.trim(),
      passwordController.text.trim(),
    ));
  }

  Future<void> signup() async {
    _runAuthAction(() => authRepository.signup(
      emailController.text.trim(),
      passwordController.text.trim(),
    ));
  }

  Future<void> _runAuthAction(Future<void> Function() action) async {
    try {
      isLoading.value = true;
      await action();
      await loadUser();
      Get.offAllNamed('/home');
    } catch (e) {
      Get.snackbar(
        'Error',
        e.toString().replaceAll('DioException', 'Network Error'),
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.redAccent,
        colorText: Colors.white,
        margin: const EdgeInsets.all(16),
      );
    } finally {
      isLoading.value = false;
    }
  }

  void logout() {
    authRepository.logout();
    emailController.clear();
    passwordController.clear();
    user.value = null;
    Get.offAllNamed('/login');
  }

  @override
  void onClose() {
    emailController.dispose();
    passwordController.dispose();
    super.onClose();
  }
}
