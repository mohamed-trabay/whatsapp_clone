import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:whatsapp_clone/core/constants/app_colors.dart';
import 'package:whatsapp_clone/core/styles/app_styles.dart';

class ChatItem extends StatelessWidget {
  const ChatItem({
    super.key,
    this.name,
    this.message,
    this.time,
    this.imageUrl,
    this.unreadCount,
  });

  final String? name;
  final String? message;
  final String? time;
  final String? imageUrl;
  final int? unreadCount;

  bool _isArabic(String text) {
    return RegExp(r'[\u0600-\u06FF]').hasMatch(text);
  }

  @override
  Widget build(BuildContext context) {
    final displayName = name ?? 'Mohammed Nabil';
    final displayMessage = message ?? 'No messages yet...';

    return ListTile(
      dense: true,
      leading: CircleAvatar(
        radius: 30.w,
        backgroundImage:
            imageUrl != null
                ? NetworkImage(imageUrl!)
                : const NetworkImage(
                  'https://cdn-icons-png.flaticon.com/128/5148/5148720.png',
                ),
      ),
      title: Text(displayName, style: AppStyles.textStyle17),
      subtitle: Text(
        displayMessage,
        style: AppStyles.textStyle15,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        textDirection:
            _isArabic(displayMessage) ? TextDirection.rtl : TextDirection.ltr,
      ),
      trailing: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Text(
            time ?? '2:22 PM',
            style: AppStyles.textStyle15.copyWith(fontWeight: FontWeight.w600),
          ),
          SizedBox(height: 3.h),
          if (unreadCount != null && unreadCount! > 0)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
              decoration: BoxDecoration(
                color: AppColors.green,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                unreadCount.toString(),
                style: AppStyles.textStyle10(context),
              ),
            ),
        ],
      ),
    );
  }
}
