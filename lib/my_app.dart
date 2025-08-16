import 'package:flutter/material.dart';
import 'package:whatsapp_clone/core/utils/app_router.dart';

class WhatsApp extends StatelessWidget {
  const WhatsApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      routerConfig: AppRouter.router,
      // theme: ThemeData.dark().copyWith(
      //   scaffoldBackgroundColor: kPrimaryColor,
      // textTheme:
      //     GoogleFonts.montserratTextTheme(ThemeData.dark().textTheme)),
      debugShowCheckedModeBanner: false,
    );
  }
}
