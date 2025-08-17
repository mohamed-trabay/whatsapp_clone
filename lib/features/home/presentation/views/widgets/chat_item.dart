import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:whatsapp_clone/core/styles/app_styles.dart';

class ChatItem extends StatelessWidget {
  const ChatItem({super.key});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: CircleAvatar(
        radius: 30.w,

        child: Image.network(
          'https://cdn-icons-png.flaticon.com/128/5148/5148720.png',
          fit: BoxFit.fill,
        ),
      ),
      title: const Text('Hagar Alby', style: AppStyles.textStyle17),
      subtitle: const Text(
        'Teazk 7mara fedvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvv',
        style: AppStyles.textStyle15,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
      trailing: Text(
        '2:22 PM',
        style: AppStyles.textStyle15.copyWith(fontWeight: FontWeight.w600),
      ),
    );
  }
}
