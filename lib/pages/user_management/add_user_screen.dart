import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import '../../controller/user_controller/add_user_controller.dart';
import '../../core/constants/app_colors.dart';
import '../../core/responsive/AppResponsive.dart';
import '../../widget/admin_shell.dart';

class AddUserScreen extends StatelessWidget {
  const AddUserScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const AdminShell(child: _AddUserBody());
  }
}

class _AddUserBody extends StatefulWidget {
  const _AddUserBody();

  @override
  State<_AddUserBody> createState() => _AddUserBodyState();
}

class _AddUserBodyState extends State<_AddUserBody> {
  late final AddUserController controller;

  @override
  void initState() {
    super.initState();
    if (Get.isRegistered<AddUserController>()) {
      Get.delete<AddUserController>(force: true);
    }
    controller = Get.put(AddUserController());
  }

  @override
  void dispose() {
    Get.delete<AddUserController>(force: true);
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
          // Breadcrumb Header
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Add User',
                style: TextStyle(
                  fontSize: isMobile ? 18 : 22,
                  fontWeight: FontWeight.bold,
                  color: AppColors.slate900,
                ),
              ),
              if (!isMobile)
                const Text(
                  'Home / Users Management / Users / Add User',
                  style: TextStyle(color: AppColors.slate500, fontSize: 13),
                ),
            ],
          ),
          const SizedBox(height: 20),

          // Form Body
          Form(
            key: controller.formKey,
            autovalidateMode: AutovalidateMode.onUserInteraction,
            child: Column(
              children: [
                // 🔷 CARD 1: Basic Information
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
                        child: const Row(
                          children: [
                            Icon(Icons.person_outline_rounded, color: Colors.white, size: 18),
                            SizedBox(width: 8),
                            Text(
                              "User Personal Details",
                              style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 15),
                            ),
                          ],
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(24.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Full Name
                            _buildPageInputField(
                              controller: controller.nameController,
                              label: "Full Name",
                              hint: "Enter full name",
                              validator: (value) {
                                if (value == null || value.trim().isEmpty) {
                                  return "The name field is required.";
                                }
                                return null;
                              },
                            ),
                            const SizedBox(height: 18),

                            // Phone Number (10 Digits Validation)
                            _buildPageInputField(
                              controller: controller.phoneController,
                              label: "Phone Number",
                              hint: "Enter 10-digit phone number",
                              keyboardType: TextInputType.phone,
                              inputFormatters: [
                                FilteringTextInputFormatter.digitsOnly,
                                LengthLimitingTextInputFormatter(10),
                              ],
                              validator: (value) {
                                if (value == null || value.trim().isEmpty) {
                                  return "The phone number is required.";
                                } else if (value.trim().length != 10) {
                                  return "Phone number must be exactly 10 digits.";
                                }
                                return null;
                              },
                            ),
                            const SizedBox(height: 18),

                            // Email Address
                            _buildPageInputField(
                              controller: controller.emailController,
                              label: "Email Address",
                              hint: "Enter email address",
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

                            // Gender Dropdown
                            Obx(
                                  () => _buildPageGenderDropdown(
                                selectedGender: controller.selectedGender.value,
                                onChanged: controller.setSelectedGender,
                                validator: (value) {
                                  if (value == null || value.isEmpty) {
                                    return "Please select a gender.";
                                  }
                                  return null;
                                },
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 20),

                // 🔷 CARD 2: KYC Details (Aadhaar & PAN)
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
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                        decoration: const BoxDecoration(
                          color: AppColors.slate800,
                          borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(7),
                            topRight: Radius.circular(7),
                          ),
                        ),
                        child: const Row(
                          children: [
                            Icon(Icons.badge_outlined, color: Colors.white, size: 18),
                            SizedBox(width: 8),
                            Text(
                              "KYC Verification Details",
                              style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 15),
                            ),
                          ],
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(24.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Aadhaar Number (12 Digits)
                            // Aadhaar Number (12 Digits)
                            _buildPageInputField(
                              controller: controller.aadhaarController,
                              label: "Aadhaar Card Number",
                              hint: "Enter 12-digit Aadhaar number",
                              keyboardType: TextInputType.number,
                              inputFormatters: [
                                FilteringTextInputFormatter.allow(RegExp(r'[0-9]')),
                                LengthLimitingTextInputFormatter(12),
                              ],
                              validator: (value) {
                                if (value == null || value.trim().isEmpty) {
                                  return "The Aadhaar number is required.";
                                } else if (value.trim().length != 12) {
                                  return "Aadhaar number must be 12 digits.";
                                }
                                return null;
                              },
                            ),
                            const SizedBox(height: 18),

                            // PAN Card Number (10 Characters Uppercase)
                            _buildPageInputField(
                              controller: controller.panController,
                              label: "PAN Card Number",
                              hint: "e.g. ABCDE1234F",
                              textCapitalization: TextCapitalization.characters,
                              inputFormatters: [
                                LengthLimitingTextInputFormatter(10),
                              ],
                              validator: (value) {
                                if (value == null || value.trim().isEmpty) {
                                  return "The PAN card number is required.";
                                } else if (value.trim().length != 10) {
                                  return "PAN card number must be 10 characters.";
                                }
                                return null;
                              },
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 24),

                // Save Action Button
                Align(
                  alignment: Alignment.centerRight,
                  child: ElevatedButton.icon(
                    onPressed: controller.submitForm,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.blue600,
                      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
                    ),
                    icon: const Icon(Icons.save_rounded, color: Colors.white, size: 18),
                    label: const Text(
                      "Save User Data",
                      style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14),
                    ),
                  ),
                ),
                const SizedBox(height: 20),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Custom Input Field Helper
// Custom Input Field Helper (Fixed Typing Issue)
  Widget _buildPageInputField({
    required TextEditingController controller,
    required String label,
    required String hint,
    required String? Function(String?) validator,
    TextInputType keyboardType = TextInputType.text,
    TextCapitalization textCapitalization = TextCapitalization.none,
    List<TextInputFormatter>? inputFormatters,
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
          enabled: true, // 👈 নিশ্চিত করবে ফিল্ডটি ডিসেবলড নয়
          readOnly: false, // 👈 রিড-অনলি মোড অফ রাখবে
          keyboardType: keyboardType,
          textCapitalization: textCapitalization,
          inputFormatters: inputFormatters,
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
  // Custom Gender Dropdown Helper
  Widget _buildPageGenderDropdown({
    required String? selectedGender,
    required Function(String?) onChanged,
    required String? Function(String?) validator,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text("Gender", style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: AppColors.slate800)),
        const SizedBox(height: 6),
        DropdownButtonFormField<String>(
          value: selectedGender,
          validator: validator,
          onChanged: onChanged,
          style: const TextStyle(fontSize: 13, color: AppColors.slate900),
          decoration: InputDecoration(
            hintText: "Select Gender",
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
            DropdownMenuItem(value: "MALE", child: Text("Male")),
            DropdownMenuItem(value: "FEMALE", child: Text("Female")),
            DropdownMenuItem(value: "OTHER", child: Text("Other")),
          ],
        ),
      ],
    );
  }
}