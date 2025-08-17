import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:whatsapp_clone/core/utils/app_router.dart';
import 'package:whatsapp_clone/core/utils/assets.dart';
import 'package:whatsapp_clone/features/splash/presentation/views/widgets/splash_text.dart';

class SplashViewBody extends StatefulWidget {
  const SplashViewBody({super.key});

  @override
  State<SplashViewBody> createState() => _SplashViewBodyState();
}

class _SplashViewBodyState extends State<SplashViewBody> {
  @override
  void initState() {
    super.initState();
    navigateToHome();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          children: [
            const Spacer(),

            Center(child: Image.asset(AssetsData.logo, height: 80.w)),
            const Spacer(),
            const Padding(
              padding: EdgeInsets.only(bottom: 30.0),
              child: SplashText(),
            ),
          ],
        ),
      ),
    );
  }

  void navigateToHome() {
    Future.delayed(const Duration(seconds: 3), () {
      // ignore: use_build_context_synchronously
      GoRouter.of(context).pushReplacement(AppRouter.kHomeView);
    });
  }
}
