import 'package:flutter/material.dart';
import '../constants/app_colors.dart';

ThemeData lightTheme() => ThemeData(
  fontFamily: 'SFProText',
  useMaterial3: true,
  colorScheme: ColorScheme.fromSeed(
    seedColor: AppColors.green,
    brightness: Brightness.light,
  ),
  appBarTheme: const AppBarTheme(centerTitle: true),
);
ThemeData darkTheme() => ThemeData(
  fontFamily: 'SFProText',
  useMaterial3: true,
  colorScheme: ColorScheme.fromSeed(
    seedColor: AppColors.green,
    brightness: Brightness.dark,
  ),
  appBarTheme: const AppBarTheme(centerTitle: true),
);
