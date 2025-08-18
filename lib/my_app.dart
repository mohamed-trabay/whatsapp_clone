import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:whatsapp_clone/core/theme/app_theme.dart';
import 'package:whatsapp_clone/core/utils/app_router.dart';
import 'package:whatsapp_clone/features/home/presentation/manger/chat_cubit/chat_cubit.dart';

class WhatsApp extends StatelessWidget {
  const WhatsApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      builder:
          (_, __) => BlocProvider(
            create: (context) => ChatCubit()..loadChats(),
            child: MaterialApp.router(
              debugShowCheckedModeBanner: false,
              theme: lightTheme(),
              darkTheme: darkTheme(),
              themeMode: ThemeMode.system,
              routerConfig: AppRouter.router,
            ),
          ),
    );
  }
}
