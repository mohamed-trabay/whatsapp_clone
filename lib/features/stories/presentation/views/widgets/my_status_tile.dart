import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:whatsapp_clone/core/constants/app_colors.dart';
import 'package:whatsapp_clone/core/styles/app_styles.dart';

class MyStatusTile extends StatelessWidget {
  const MyStatusTile({super.key});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      //  contentPadding: EdgeInsets.symmetric(horizontal: 15.w),
      title: Text(
        'Add Status',
        style: AppStyles.textStyle17.copyWith(fontWeight: FontWeight.w600),
      ),
      subtitle: Text(
        'Disappears after 24 hours',
        style: AppStyles.textStyle15.copyWith(fontSize: 17),
      ),
      leading: Stack(
        clipBehavior: Clip.none,
        children: [
          CircleAvatar(
            radius: 24.w,
            backgroundImage: const NetworkImage(
              'https://images.unsplash.com/photo-1566070294271-0cb77eb47f6e?w=600&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MTJ8fGZhY2UlMjBtYW58ZW58MHx8MHx8fDA%3D',
            ),
          ),
          Positioned(
            right: -2,
            bottom: -2,
            child: Container(
              width: 20.w,
              height: 20.w,
              decoration: BoxDecoration(
                color: AppColors.green,
                shape: BoxShape.circle,
                border: Border.all(
                  color: Theme.of(context).scaffoldBackgroundColor,
                  width: 2,
                ),
              ),
              child: Center(
                child: Text(
                  '+',
                  style: AppStyles.textStyle10(
                    context,
                  ).copyWith(fontWeight: FontWeight.w700, fontSize: 12.sp),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
