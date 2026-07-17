import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'core/di/service_locator.dart';
import 'core/storage/session_manager.dart';
import 'features/auth/presentation/bindings/auth_binding.dart';
import 'features/auth/presentation/views/login_view.dart';
import 'features/auth/presentation/views/signup_view.dart';
import 'features/auth/presentation/views/home_view.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Initialize Session Storage
  await GetStorage.init();
  
  // Setup global dependency locator (get_it)
  await setupLocator();
  
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final sessionManager = getIt<SessionManager>();
    final bool isLoggedIn = sessionManager.isLoggedIn();

    return ScreenUtilInit(
      designSize: const Size(360, 690), // Mobile viewport layout reference
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return GetMaterialApp(
          title: 'Clean Architecture Flutter App',
          debugShowCheckedModeBanner: false,
          theme: ThemeData(
            primaryColor: Colors.deepPurple,
            colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
            useMaterial3: true,
          ),
          initialRoute: isLoggedIn ? '/home' : '/login',
          initialBinding: AuthBinding(),
          getPages: [
            GetPage(
              name: '/login',
              page: () => LoginView(),
              binding: AuthBinding(),
            ),
            GetPage(
              name: '/signup',
              page: () => SignupView(),
              binding: AuthBinding(),
            ),
            GetPage(
              name: '/home',
              page: () => const HomeView(),
              binding: AuthBinding(),
            ),
          ],
        );
      },
    );
  }
}
