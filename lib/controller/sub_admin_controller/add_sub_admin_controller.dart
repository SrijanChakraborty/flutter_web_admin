import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../core/routes/app_routes.dart';
import '../../model/user_model.dart';
import '../../utils/app_toast.dart';
import '../sub_admin_controller/sub_admin_controller.dart';

class AddSubAdminController extends GetxController {
  // Form Key & Text Controllers
  final formKey = GlobalKey<FormState>();
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final phoneController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  // Reactive Role Selection
  final RxnString selectedRole = RxnString();

  void setSelectedRole(String? role) {
    selectedRole.value = role;
  }

  // 🔹 Submit Logic — SubAdminController-এর লিস্টে সরাসরি যোগ হবে
  void submitForm() {
    if (formKey.currentState!.validate()) {
      // SubAdminController খুঁজে বের করা (আগে থেকেই Get.put করা আছে ধরে নেওয়া হচ্ছে)
      final SubAdminController subAdminController = Get.find<SubAdminController>();

      final newSubAdmin = UserModel(
        id: "SA${DateTime.now().millisecondsSinceEpoch}", // ইউনিক আইডি
        name: nameController.text.trim(),
        email: emailController.text.trim(),
        phone: phoneController.text.trim(),
        password: passwordController.text.trim(),
        role: selectedRole.value ?? "SUB_ADMIN",
        isActive: true,
      );

      // 🔹 RxList-এ insert করলেই reactive UI সাথে সাথে আপডেট হয়ে যাবে
      subAdminController.subAdminList.insert(0, newSubAdmin);

      AppToast.showSuccess(
        title: "Success",
        message: "Sub Admin account created successfully!",
      );

      _clearForm();
      Get.toNamed(RouteNames.subAdmin);
    } else {
      AppToast.showError(
        title: "Validation Failed",
        message: "Validation failed. Please fill all required fields.",
      );
    }
  }

  void _clearForm() {
    nameController.clear();
    emailController.clear();
    phoneController.clear();
    passwordController.clear();
    confirmPasswordController.clear();
    selectedRole.value = null;
  }

  @override
  void onClose() {
    nameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.onClose();
  }
}

