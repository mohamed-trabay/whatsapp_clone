import 'package:flutter/material.dart';

import 'package:whatsapp_clone/core/styles/app_styles.dart';
import 'package:whatsapp_clone/features/home/presentation/views/widgets/filter_item.dart';

class ChannelsText extends StatelessWidget {
  const ChannelsText({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12.0),
      child: ListTile(
        title: Text(
          'Channels',
          style: AppStyles.textStyle17.copyWith(fontWeight: FontWeight.w600),
        ),
        subtitle: Text(
          'Stay updated on topics that matter to you. Find channels to follow below.',
          style: AppStyles.textStyle15.copyWith(fontSize: 17),
        ),
        trailing: const FilterItem(text: 'Explore'),
      ),
    );
  }
}
