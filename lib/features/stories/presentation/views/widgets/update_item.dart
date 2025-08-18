import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:whatsapp_clone/core/styles/app_styles.dart';
import 'package:whatsapp_clone/features/stories/data/models/story_model.dart';

class UpdateItem extends StatelessWidget {
  const UpdateItem({super.key, required this.status, this.onTap});

  final StoryModel status;
  final void Function()? onTap;

  @override
  Widget build(BuildContext context) {
    final ringColor = Colors.green;

    return ListTile(
      contentPadding: EdgeInsets.symmetric(horizontal: 16.w),
      leading: Container(
        width: 48.w,
        height: 48.w,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(
            color: status.isNew ? ringColor : Colors.transparent,
            width: 3,
          ),
        ),
        child: CircleAvatar(
          backgroundImage:
              status.imageUrl.isNotEmpty
                  ? NetworkImage(status.imageUrl)
                  : const NetworkImage(
                    'https://cdn-icons-png.flaticon.com/128/5148/5148720.png',
                  ),
        ),
      ),
      title: Text(status.name, style: AppStyles.textStyle17),
      subtitle: Text(
        status.time,
        style: AppStyles.textStyle15.copyWith(fontSize: 17),
      ),
      onTap: onTap,
    );
  }
}
