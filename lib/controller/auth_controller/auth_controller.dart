import 'package:get/get.dart';
import '../../core/routes/app_routes.dart';
import '../../model/user_model.dart';

class AuthController extends GetxController {
  final RxList<UserModel> usersList = <UserModel>[].obs;
  final Rxn<UserModel> currentUser = Rxn<UserModel>();

  @override
  void onInit() {
    super.onInit();
    usersList.addAll([
      UserModel(
        id: "1",
        name: "Admin User",
        email: "admin@mail.com",
        phone: "01700000000",
        password: "123456",
        role: "Admin",
        isActive: true,
      ),
      UserModel(
        id: "2",
        name: "John Doe",
        email: "john@mail.com",
        phone: "01800000000",
        password: "123",
        role: "User",
        isActive: true,
      ),
    ]);
  }

  bool login(String email, String password) {
    final user = usersList.firstWhereOrNull(
          (u) => u.email == email && u.password == password,
    );

    if (user != null) {
      currentUser.value = user;
      Get.offAllNamed(RouteNames.dashboard);
      return true;
    } else {
      Get.snackbar("Error", "Invalid email or password");
      return false;
    }
  }

  void addUser(UserModel user) {
    usersList.add(user);
  }

  void logout() {
    currentUser.value = null;
    Get.offAllNamed(RouteNames.login);
  }
}