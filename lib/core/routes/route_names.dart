import 'package:get/get.dart';
import '../../pages/dashboard/dashboard_page.dart';
import '../../pages/login/login_page.dart';
import '../../pages/product/category_screen.dart';
import '../../pages/product/product_screen.dart';
import '../../pages/user_management/add_sub_admin_screen.dart';
import '../../pages/user_management/add_user_screen.dart';
import '../../pages/user_management/sub_admin_screen.dart';
import '../../pages/user_management/user_screen.dart';
import 'app_routes.dart';
import 'route_names.dart';

class AppRouter {
  static final routes = [
    GetPage(
      name: RouteNames.login,
      page: () => const LoginScreen(),
    ),
    GetPage(
      name: RouteNames.dashboard,
      page: () => const DashboardScreen(),
    ),
    GetPage(
      name: RouteNames.addUser,
      page: () => const AddUserScreen(),
    ),
    GetPage(
      name: RouteNames.users,
      page: () => const UserScreen(),
    ),
    GetPage(
      name: RouteNames.subAdmin,
      page: () => const SubAdminScreen(),
    ),
    GetPage(
      name: RouteNames.addSubAdmin,
      page: () => const AddSubAdminScreen(),
    ),
    GetPage(
      name: RouteNames.products,
      page: () => const ProductScreen(),
    ),
    GetPage(
      name: RouteNames.category,
      page: () => const CategoryScreen(),
    ),
  ];
}