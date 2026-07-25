import 'package:flutter/material.dart';

class AppResponsive {
  static bool isMobile(BuildContext context) {
    return MediaQuery.of(context).size.width < 950;
  }

  static bool isWeb(BuildContext context) {
    return MediaQuery.of(context).size.width >= 950;
  }

  static double width(BuildContext context) {
    return MediaQuery.of(context).size.width;
  }

  static double height(BuildContext context) {
    return MediaQuery.of(context).size.height;
  }
}