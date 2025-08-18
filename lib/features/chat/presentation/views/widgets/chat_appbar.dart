import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:whatsapp_clone/core/styles/app_styles.dart';

// ignore: non_constant_identifier_names
AppBar ChatAppBar() {
  return AppBar(
    centerTitle: false,
    titleSpacing: -10.w,
    title: const Row(
      children: [
        CircleAvatar(
          backgroundImage: NetworkImage(
            'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=200&h=200&fit=crop&crop=face',
          ),
        ),
        SizedBox(width: 10),
        Text("Omar Khaled", style: AppStyles.textStyle17),
      ],
    ),
    actions: [
      IconButton(icon: const Icon(Icons.video_call_outlined), onPressed: () {}),
      IconButton(icon: const Icon(Icons.call_outlined), onPressed: () {}),
      PopupMenuButton<String>(
        onSelected: (value) {},
        itemBuilder:
            (context) => [
              const PopupMenuItem(
                value: 'View Contact',
                child: Text('View Contact'),
              ),
              const PopupMenuItem(value: 'Media', child: Text('Media')),
              const PopupMenuItem(value: 'Search', child: Text('Search')),
              const PopupMenuItem(
                value: 'Mute Notifications',
                child: Text('Mute Notifications'),
              ),
              const PopupMenuItem(value: 'Wallpaper', child: Text('Wallpaper')),
              const PopupMenuItem(value: 'More', child: Text('More')),
            ],
      ),
    ],
  );
}
