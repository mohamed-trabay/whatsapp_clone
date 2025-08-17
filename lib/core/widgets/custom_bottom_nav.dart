// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:whatsapp_clone/core/constants/app_colors.dart';
import 'package:whatsapp_clone/core/utils/app_router.dart';

class AppBottomNavigationBar extends StatelessWidget {
  const AppBottomNavigationBar({super.key});

  int _getCurrentIndex(BuildContext context) {
    final goRouter = GoRouter.maybeOf(context);
    final location =
        goRouter?.routerDelegate.currentConfiguration.fullPath ??
        AppRouter.kHomeView;
    switch (location) {
      case AppRouter.kHomeView:
        return 0;
      case AppRouter.kubdateView:
        return 1;
      // case AppRouter.kHomeView:
      //   return 2;
      // case AppRouter.kChatView:
      //   return 3;
      default:
        return 0;
    }
  }

  @override
  Widget build(BuildContext context) {
    final currentIndex = _getCurrentIndex(context);
    final unselectedColor =
        Theme.of(context).brightness == Brightness.dark
            ? Colors.white
            : Colors.black;

    return BottomNavigationBar(
      type: BottomNavigationBarType.fixed,
      currentIndex: currentIndex,
      elevation: 1.0,
      selectedIconTheme: const IconThemeData(color: AppColors.green, size: 30),
      selectedLabelStyle: const TextStyle(
        fontWeight: FontWeight.w800,
        fontSize: 16,
      ),
      unselectedItemColor: unselectedColor,
      unselectedFontSize: 16,
      onTap: (index) {
        switch (index) {
          case 0:
            context.go(AppRouter.kHomeView);
            break;
          case 1:
            context.go(AppRouter.kubdateView);
            break;
          // case 2:
          //   context.go(AppRouter.kChatView);
          //   break;
          // case 3:
          //   context.go(AppRouter.kChatView);
          //  break;
        }
      },
      items: [
        BottomNavigationBarItem(
          icon: SvgPicture.asset(
            'assets/images/chat.svg',
            width: 24,
            height: 24,
            color: currentIndex == 0 ? AppColors.green : unselectedColor,
          ),
          label: 'Chats',
        ),
        BottomNavigationBarItem(
          icon: SvgPicture.asset(
            'assets/images/status.svg',
            width: 24,
            height: 24,
            color: currentIndex == 1 ? AppColors.green : unselectedColor,
          ),
          label: 'Updates',
        ),
        BottomNavigationBarItem(
          icon: SvgPicture.asset(
            'assets/images/group.svg',
            width: 24,
            height: 24,
            color: currentIndex == 2 ? AppColors.green : unselectedColor,
          ),
          label: 'Communities',
        ),
        BottomNavigationBarItem(
          icon: Icon(
            Icons.phone,
            color: currentIndex == 3 ? AppColors.green : unselectedColor,
          ),
          label: 'Calls',
        ),
      ],
    );
  }
}
