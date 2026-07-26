// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:get_storage/get_storage.dart';
// import 'package:flutter_web_plugins/url_strategy.dart';
// import 'controller/auth_controller/auth_controller.dart';
// import 'core/routes/app_routes.dart';
// import 'core/routes/route_names.dart';
//
// Future<void> main() async {
//   WidgetsFlutterBinding.ensureInitialized();
//   await GetStorage.init();
//   usePathUrlStrategy();
//   Get.put(AuthController(), permanent: true);
//   runApp(const MyApp());
// }
//
// class MyApp extends StatelessWidget {
//   const MyApp({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return GetMaterialApp(
//       title: 'Flutter Web Portal',
//       debugShowCheckedModeBanner: false,
//       initialRoute: RouteNames.login,
//       getPages: AppRouter.routes,
//       defaultTransition: Transition.noTransition,
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:flutter_web_plugins/url_strategy.dart';
import 'controller/auth_controller/auth_controller.dart';
import 'core/routes/app_routes.dart';
import 'core/routes/route_names.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await GetStorage.init();
  usePathUrlStrategy();
  Get.put(AuthController(), permanent: true);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final String currentPath = Uri.base.path.isNotEmpty ? Uri.base.path : RouteNames.login;
    final bool isValidRoute = AppRouter.routes.any((page) => page.name == currentPath);
    return GetMaterialApp(
      title: 'E-Store Admin',
      debugShowCheckedModeBanner: false,
      initialRoute: isValidRoute ? currentPath : RouteNames.login,
      getPages: AppRouter.routes,
      defaultTransition: Transition.noTransition,
      unknownRoute: AppRouter.routes.firstWhere(
            (page) => page.name == (isValidRoute ? currentPath : RouteNames.login),
        orElse: () => GetPage(
          name: RouteNames.dashboard,
          page: () => AppRouter.routes.firstWhere((p) => p.name == RouteNames.dashboard).page(),
        ),
      ),
      theme: ThemeData(
        scaffoldBackgroundColor: const Color(0xFFF1F5F9),
        useMaterial3: true,
      ),
    );
  }
}