import 'package:flutter/material.dart';
import 'package:whatsapp_clone/core/utils/assets.dart';

class SplashText extends StatelessWidget {
  const SplashText({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Text(
          "From",
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
        ),
        const SizedBox(height: 7),
        Image.asset(AssetsData.meetaPic, height: 30),
      ],
    );
  }
}
