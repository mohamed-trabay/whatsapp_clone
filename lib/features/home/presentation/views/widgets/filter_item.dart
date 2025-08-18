import 'package:flutter/material.dart';
import 'package:whatsapp_clone/core/constants/app_colors.dart';
import 'package:whatsapp_clone/core/styles/app_styles.dart';

class FilterItem extends StatelessWidget {
  const FilterItem({super.key, required this.text});
  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      decoration: BoxDecoration(
        // ignore: deprecated_member_use
        color: AppColors.grey.withOpacity(0.2),
        borderRadius: BorderRadius.circular(16.0),
        boxShadow: const [],
      ),

      child: Text(text, style: AppStyles.textStyle14),
    );
  }
}
