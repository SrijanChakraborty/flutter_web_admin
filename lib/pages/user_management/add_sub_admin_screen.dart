import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controller/sub_admin_controller/add_sub_admin_controller.dart';
import '../../core/constants/app_colors.dart';
import '../../core/responsive/AppResponsive.dart';
import '../../widget/admin_shell.dart';

class AddSubAdminScreen extends StatelessWidget {
  const AddSubAdminScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const AdminShell(child: _AddSubAdminBody());
  }
}
class _AddSubAdminBody extends StatefulWidget {
  const _AddSubAdminBody();

  @override
  State<_AddSubAdminBody> createState() => _AddSubAdminBodyState();
}

class _AddSubAdminBodyState extends State<_AddSubAdminBody> {
  late final AddSubAdminController controller;

  @override
  void initState() {
    super.initState();
    if (Get.isRegistered<AddSubAdminController>()) {
      Get.delete<AddSubAdminController>(force: true);
    }
    controller = Get.put(AddSubAdminController());
  }

  @override
  void dispose() {
    Get.delete<AddSubAdminController>(force: true);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bool isMobile = AppResponsive.isMobile(context);

    return SingleChildScrollView(
      padding: const EdgeInsets.all(20.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Add Sub Admin',
                style: TextStyle(
                  fontSize: isMobile ? 18 : 22,
                  fontWeight: FontWeight.bold,
                  color: AppColors.slate900,
                ),
              ),
              if (!isMobile)
                const Text(
                  'Home / Users Management / Sub Admin / Add Sub Admin',
                  style: TextStyle(color: AppColors.slate500, fontSize: 13),
                ),
            ],
          ),
          const SizedBox(height: 20),
          Container(
            width: double.infinity,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: AppColors.slate200),
              boxShadow: [
                BoxShadow(
                  color: AppColors.slate900.withOpacity(0.04),
                  blurRadius: 16,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Form(
              key: controller.formKey,
              autovalidateMode: AutovalidateMode.onUserInteraction,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                    decoration: const BoxDecoration(
                      color: AppColors.blue600,
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(7),
                        topRight: Radius.circular(7),
                      ),
                    ),
                    child: const Text(
                      "Add Sub Admin",
                      style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 15),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(24.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildPageInputField(
                          controller: controller.nameController,
                          label: "Name",
                          hint: "Enter name",
                          validator: (value) {
                            if (value == null || value.trim().isEmpty) {
                              return "The name field is required.";
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: 18),
                        _buildPageInputField(
                          controller: controller.emailController,
                          label: "Email",
                          hint: "Enter email",
                          keyboardType: TextInputType.emailAddress,
                          validator: (value) {
                            if (value == null || value.trim().isEmpty) {
                              return "The email field is required.";
                            } else if (!GetUtils.isEmail(value.trim())) {
                              return "Please enter a valid email address.";
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: 18),
                        _buildPageInputField(
                          controller: controller.phoneController,
                          label: "Phone",
                          hint: "Enter phone",
                          keyboardType: TextInputType.phone,
                          validator: (value) {
                            if (value == null || value.trim().isEmpty) {
                              return "The phone field is required.";
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: 18),
                        Obx(
                              () => _buildPageRoleDropdown(
                            selectedRole: controller.selectedRole.value,
                            onChanged: controller.setSelectedRole,
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return "The role field is required.";
                              }
                              return null;
                            },
                          ),
                        ),
                        const SizedBox(height: 18),
                        _buildPageInputField(
                          controller: controller.passwordController,
                          label: "Password",
                          hint: "••••••••",
                          isPassword: true,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return "The password field is required.";
                            } else if (value.length < 6) {
                              return "Password must be at least 6 characters.";
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: 18),
                        _buildPageInputField(
                          controller: controller.confirmPasswordController,
                          label: "Confirm Password",
                          hint: "Confirm Password",
                          isPassword: true,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return "The confirm password field is required.";
                            } else if (value != controller.passwordController.text) {
                              return "The password confirmation does not match.";
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: 28),
                        Align(
                          alignment: Alignment.centerRight,
                          child: ElevatedButton.icon(
                            onPressed: controller.submitForm,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColors.blue600,
                              padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 12),
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
                            ),
                            icon: const Icon(Icons.save_rounded, color: Colors.white, size: 18),
                            label: const Text(
                              "Save",
                              style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPageInputField({
    required TextEditingController controller,
    required String label,
    required String hint,
    required String? Function(String?) validator,
    bool isPassword = false,
    TextInputType keyboardType = TextInputType.text,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: AppColors.slate800),
        ),
        const SizedBox(height: 6),
        TextFormField(
          controller: controller,
          obscureText: isPassword,
          keyboardType: keyboardType,
          style: const TextStyle(fontSize: 13, color: AppColors.slate900),
          validator: validator,
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: const TextStyle(color: AppColors.slate400, fontSize: 13),
            contentPadding: const EdgeInsets.symmetric(vertical: 12, horizontal: 14),
            filled: true,
            fillColor: Colors.white,
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(6),
              borderSide: const BorderSide(color: AppColors.slate300),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(6),
              borderSide: const BorderSide(color: AppColors.blue600, width: 1.5),
            ),
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(6),
              borderSide: const BorderSide(color: Colors.redAccent, width: 1.2),
            ),
            focusedErrorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(6),
              borderSide: const BorderSide(color: Colors.red, width: 1.5),
            ),
            errorStyle: const TextStyle(color: Colors.redAccent, fontSize: 11, height: 1.2),
          ),
        ),
      ],
    );
  }

  Widget _buildPageRoleDropdown({
    required String? selectedRole,
    required Function(String?) onChanged,
    required String? Function(String?) validator,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text("Role", style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: AppColors.slate800)),
        const SizedBox(height: 6),
        DropdownButtonFormField<String>(
          value: selectedRole,
          validator: validator,
          onChanged: onChanged,
          style: const TextStyle(fontSize: 13, color: AppColors.slate900),
          decoration: InputDecoration(
            hintText: "Select Role",
            hintStyle: const TextStyle(color: AppColors.slate400, fontSize: 13),
            contentPadding: const EdgeInsets.symmetric(vertical: 12, horizontal: 14),
            filled: true,
            fillColor: Colors.white,
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(6),
              borderSide: const BorderSide(color: AppColors.slate300),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(6),
              borderSide: const BorderSide(color: AppColors.blue600, width: 1.5),
            ),
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(6),
              borderSide: const BorderSide(color: Colors.redAccent, width: 1.2),
            ),
            focusedErrorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(6),
              borderSide: const BorderSide(color: Colors.red, width: 1.5),
            ),
            errorStyle: const TextStyle(color: Colors.redAccent, fontSize: 11, height: 1.2),
          ),
          items: const [
            DropdownMenuItem(value: "SUB_ADMIN", child: Text("Sub Admin")),
            DropdownMenuItem(value: "MANAGER", child: Text("Manager")),
            DropdownMenuItem(value: "EDITOR", child: Text("Editor")),
          ],
        ),
      ],
    );
  }
}