import 'package:flutter/material.dart';
import 'package:whatsapp_clone/features/stories/presentation/views/widgets/chanales_item.dart';

class ChannelsList extends StatelessWidget {
  const ChannelsList({super.key});

  @override
  Widget build(BuildContext context) {
    final channelsData = [
      {
        'name': 'Tech News',
        'description': '72k followers',
        'imageUrl': 'https://cdn-icons-png.flaticon.com/128/4140/4140043.png',
      },
      {
        'name': 'Sports Channel',
        'description': '11k followers',
        'imageUrl': 'https://cdn-icons-png.flaticon.com/128/3135/3135715.png',
      },
    ];

    return ListView.builder(
      physics: const NeverScrollableScrollPhysics(),
      shrinkWrap: true,

      itemCount: 2,
      itemBuilder: (context, index) {
        final channel = channelsData[index];
        return ChannelItem(
          name: channel['name']!,
          description: channel['description']!,
          imageUrl: channel['imageUrl']!,
          onTap: () {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('Tapped on ${channel['name']}')),
            );
          },
        );
      },
    );
  }
}
