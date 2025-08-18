import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

// ignore: non_constant_identifier_names
AppBar CustomAppBAr({
  required String title,
  required IconData icon,
  required TextStyle textStyle,
}) {
  return AppBar(
    automaticallyImplyLeading: false,
    centerTitle: false,
    titleSpacing: 0,
    title: Padding(
      padding: EdgeInsets.only(left: 15.0.w),
      child: Text(title, style: textStyle),
    ),
    actions: [
      IconButton(icon: Icon(icon, size: 28.w), onPressed: () {}),
      IconButton(icon: Icon(Icons.more_vert, size: 28.w), onPressed: () {}),
    ],
  );
}
