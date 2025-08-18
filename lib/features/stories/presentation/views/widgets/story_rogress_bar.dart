// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class StoryProgressBar extends StatelessWidget {
  final int currentIndex;
  final int totalStories;
  final double currentProgress;

  const StoryProgressBar({
    super.key,
    required this.currentIndex,
    required this.totalStories,
    this.currentProgress = 0.0,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
      child: Row(
        children: List.generate(
          totalStories,
          (index) => Expanded(
            child: Container(
              height: 3.h,
              margin: EdgeInsets.symmetric(horizontal: 2.w),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.3),
                borderRadius: BorderRadius.circular(2.r),
              ),
              child: Row(
                children: [
                  Expanded(
                    flex:
                        index < currentIndex
                            ? 100
                            : index == currentIndex
                            ? (currentProgress * 100).round()
                            : 0,
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(2.r),
                      ),
                    ),
                  ),
                  Expanded(
                    flex:
                        index < currentIndex
                            ? 0
                            : index == currentIndex
                            ? ((1.0 - currentProgress) * 100).round()
                            : 100,
                    child: const SizedBox(),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
