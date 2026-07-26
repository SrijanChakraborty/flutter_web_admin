import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../core/routes/app_routes.dart';
import '../../model/user_model.dart';
import '../../utils/app_toast.dart';
import 'user_controller.dart';

class AddUserController extends GetxController {
  final formKey = GlobalKey<FormState>();

  // Text Controllers
  final nameController = TextEditingController();
  final phoneController = TextEditingController();
  final emailController = TextEditingController();
  final aadhaarController = TextEditingController();
  final panController = TextEditingController();
  final RxnString selectedGender = RxnString();

  void setSelectedGender(String? gender) {
    selectedGender.value = gender;
  }

  // Submit Logic
  void submitForm() {
    if (formKey.currentState!.validate()) {
      final UserController userController = Get.isRegistered<UserController>()
          ? Get.find<UserController>()
          : Get.put(UserController(), permanent: true);

      final bool hasKycData = aadhaarController.text.trim().isNotEmpty &&
          panController.text.trim().isNotEmpty;

      final newUser = UserModel(
        id: "USR20${DateTime.now().millisecondsSinceEpoch.toString().substring(8)}",
        name: nameController.text.trim(),
        email: emailController.text.trim(),
        phone: phoneController.text.trim(),
        password: "123",
        role: "CUSTOMER",
        aadhaar: aadhaarController.text.trim(),
        pan: panController.text.trim(),
        // 🔹 আধার ও প্যান থাকলে PENDING, না থাকলে NOT_SUBMITTED
        kycStatus: hasKycData ? 'PENDING' : 'NOT_SUBMITTED',
        isActive: true,
      );

      userController.userList.insert(0, newUser);

      userController.currentPage.value = 1;
      userController.searchQuery.value = '';
      userController.searchController.clear();

      AppToast.showSuccess(
        title: "Success",
        message: "User account created successfully!",
      );

      _clearForm();
      Get.toNamed(RouteNames.users);
    }
  }
  void _clearForm() {
    nameController.clear();
    phoneController.clear();
    emailController.clear();
    aadhaarController.clear();
    panController.clear();
    selectedGender.value = null;
  }

  @override
  void onClose() {
    nameController.dispose();
    phoneController.dispose();
    emailController.dispose();
    aadhaarController.dispose();
    panController.dispose();
    super.onClose();
  }
}