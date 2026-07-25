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
    return GetMaterialApp(
      title: 'Flutter Web Portal',
      debugShowCheckedModeBanner: false,
      initialRoute: RouteNames.login,
      getPages: AppRouter.routes,
      defaultTransition: Transition.noTransition,
    );
  }
}
