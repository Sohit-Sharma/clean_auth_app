import 'package:get/get.dart';
import '../controllers/auth_controller.dart';
import '../../../../core/di/service_locator.dart';
import '../../domain/repositories/auth_repository.dart';

class AuthBinding extends Bindings {
  @override
  void dependencies() {
    // Injects controller into GetX UI ecosystem, pulling core implementations from GetIt
    Get.lazyPut<AuthController>(
      () => AuthController(authRepository: getIt<AuthRepository>()),
    );
  }
}
