import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:whatsapp_clone/core/styles/app_styles.dart';
import 'package:whatsapp_clone/core/utils/assets.dart';

class SplashText extends StatelessWidget {
  const SplashText({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Text("from", style: AppStyles.textStyle16),
        const SizedBox(height: 3),
        Image.asset(AssetsData.meetaPic, height: 30.w),
      ],
    );
  }
}
