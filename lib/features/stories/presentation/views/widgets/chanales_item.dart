import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ChannelItem extends StatelessWidget {
  final String name;
  final String description;
  final String imageUrl;
  final void Function()? onTap;

  const ChannelItem({
    super.key,
    required this.name,
    required this.description,
    required this.imageUrl,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: EdgeInsets.symmetric(horizontal: 16.w),
      leading: Container(
        width: 48.w,
        height: 48.w,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(color: Colors.blue, width: 2),
        ),
        child: CircleAvatar(backgroundImage: NetworkImage(imageUrl)),
      ),
      title: Text(
        name,
        style: TextStyle(fontSize: 17.sp, fontWeight: FontWeight.w600),
      ),
      subtitle: Text(
        description,
        style: TextStyle(fontSize: 15.sp, color: Colors.grey[600]),
      ),
      trailing: Container(
        height: 30.h,
        width: 80.w,
        padding: EdgeInsets.symmetric(horizontal: 12.w),
        decoration: BoxDecoration(
          color: Colors.green[100],
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: Colors.transparent, width: 1),
        ),
        child: Center(
          child: Text(
            'Follow',
            style: TextStyle(
              color: Colors.green[800],
              fontWeight: FontWeight.w600,
              fontSize: 14.sp,
            ),
          ),
        ),
      ),
      onTap: onTap,
    );
  }
}
