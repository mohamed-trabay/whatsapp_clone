import 'package:flutter/material.dart';
import 'package:whatsapp_clone/core/constants/app_colors.dart';

class AppStyles {
  static const textStyle15 = TextStyle(
    fontSize: 15,
    fontWeight: FontWeight.w400,
    color: Color(0xff656565),
  );
  static const textStyle16 = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w400,
    color: Colors.grey,
  );
  static const textStyle17 = TextStyle(
    fontSize: 17,
    fontWeight: FontWeight.w600,
  );

  static const regulartextStyle28 = TextStyle(
    fontSize: 28,
    fontWeight: FontWeight.w400,
  );

  static const textStyle20 = TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.w400,
    color: Color(0xff656565),
  );
  static const textStyle14 = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w500,
    color: Color(0xff656565),
  );
  static TextStyle boldTextStyle28(BuildContext context) {
    return TextStyle(
      fontSize: 28,
      fontWeight: FontWeight.w700,
      color:
          Theme.of(context).brightness == Brightness.light
              ? AppColors.green
              : Colors.white,
    );
  }

  static TextStyle textStyle10(BuildContext context) {
    return TextStyle(
      fontSize: 11,
      fontWeight: FontWeight.w700,
      color:
          Theme.of(context).brightness == Brightness.light
              ? Colors.white
              : Colors.black,
    );
  }
}
