import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AppToast {
  // 🔹 Error Toast
  static void showError({
    required String message,
    String title = "Validation Error",
  }) {
    _showCustomToast(
      title: title,
      message: message,
      backgroundColor: const Color(0xFFEF4444), // Tailwind Red-500
      icon: Icons.shield_outlined,
    );
  }

  // 🔹 Success Toast
  static void showSuccess({
    required String message,
    String title = "Success",
  }) {
    _showCustomToast(
      title: title,
      message: message,
      backgroundColor: const Color(0xFF10B981), // Tailwind Emerald-500
      icon: Icons.check_circle_outline_rounded,
    );
  }

  // 🔹 Warning Toast
  static void showWarning({
    required String message,
    String title = "Warning",
  }) {
    _showCustomToast(
      title: title,
      message: message,
      backgroundColor: const Color(0xFFF59E0B), // Tailwind Amber-500
      icon: Icons.warning_amber_rounded,
    );
  }

  // 🔹 Base Toast Builder Method
  static void _showCustomToast({
    required String title,
    required String message,
    required Color backgroundColor,
    required IconData icon,
  }) {
    final BuildContext? context = Get.context;
    final double screenWidth =
    context != null ? MediaQuery.of(context).size.width : 600;
    final bool isMobile = screenWidth < 600;

    Get.rawSnackbar(
      titleText: const SizedBox.shrink(),
      messageText: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // Icon
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.2),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: Colors.white, size: 20),
          ),
          const SizedBox(width: 12),

          // Message Body
          Expanded(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 13,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  message,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: Colors.white70,
                    fontSize: 12,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ],
            ),
          ),

          // Close Button
          InkWell(
            onTap: () {
              if (Get.isSnackbarOpen) {
                Get.closeCurrentSnackbar();
              }
            },
            borderRadius: BorderRadius.circular(20),
            child: const Padding(
              padding: EdgeInsets.all(4.0),
              child: Icon(Icons.close_rounded, color: Colors.white70, size: 16),
            ),
          )
        ],
      ),

      // 🎯 Super Admin Profile-এর দিকে Right Align করার ট্রিক:
      snackPosition: SnackPosition.TOP,
      snackStyle: SnackStyle.FLOATING,
      maxWidth: isMobile ? screenWidth * 0.9 : 340,

      // 🔹 left: isMobile ? 16 : double.infinity/Auto করে ডানদিকে ঠেলে দেওয়া হলো
      margin: isMobile
          ? const EdgeInsets.only(top: 16, left: 16, right: 16)
          : const EdgeInsets.only(top: 12, right: 20, left: 1000), // Left Margin বাড়িয়ে ডানদিকে ফিক্স করা হয়েছে

      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      borderRadius: 8,
      backgroundColor: backgroundColor,

      // Animation
      duration: const Duration(seconds: 4),
      animationDuration: const Duration(milliseconds: 300),
      boxShadows: [
        BoxShadow(
          color: backgroundColor.withOpacity(0.3),
          blurRadius: 10,
          offset: const Offset(0, 4),
        )
      ],
    );
  }
}

