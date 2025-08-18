// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:whatsapp_clone/core/constants/app_colors.dart';
import 'package:whatsapp_clone/core/styles/app_styles.dart';

class CustomTextfield extends StatelessWidget {
  const CustomTextfield({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: TextField(
        decoration: InputDecoration(
          filled: true,
          fillColor: AppColors.grey.withOpacity(0.2),

          prefixIcon: const Icon(Icons.search, color: AppColors.iconColor),

          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(33.0),
            borderSide: BorderSide.none,
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(33.0),
            borderSide: BorderSide.none,
          ),
          hintText: 'Ask Meta AI or Search',
          hintStyle: AppStyles.textStyle20,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 20.0,
            vertical: 12.0,
          ),
        ),
      ),
    );
  }
}
