import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:whatsapp_clone/core/styles/app_styles.dart';
import 'package:whatsapp_clone/features/stories/data/models/story_model.dart';

class StoryHeaderWidget extends StatelessWidget {
  const StoryHeaderWidget({super.key, required this.story});
  final StoryModel story;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 12.w),
      child: Row(
        children: [
          IconButton(
            onPressed: () {
              Navigator.pop(context);
            },
            icon: Icon(Icons.arrow_back, color: Colors.white, size: 24.sp),
          ),
          SizedBox(width: 5.w),

          CircleAvatar(
            radius: 20.r,
            backgroundImage: NetworkImage(story.imageUrl),
          ),

          SizedBox(width: 12.w),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  story.name,
                  style: AppStyles.textStyle17.copyWith(color: Colors.white),
                ),
                SizedBox(height: 2.h),
                Text(
                  story.time,
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.9),
                    fontSize: 13.sp,
                  ),
                ),
              ],
            ),
          ),

          IconButton(
            onPressed: () {},
            icon: Icon(Icons.more_vert, color: Colors.white, size: 24.sp),
          ),
        ],
      ),
    );
  }
}
