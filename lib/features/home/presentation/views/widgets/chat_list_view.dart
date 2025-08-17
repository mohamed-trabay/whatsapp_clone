import 'package:flutter/material.dart';
import 'package:whatsapp_clone/features/home/presentation/views/widgets/chat_item.dart';

class ChatListView extends StatelessWidget {
  const ChatListView({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      padding: const EdgeInsets.symmetric(vertical: 8),
      itemCount: 10,
      itemBuilder: (context, index) {
        return const ChatItem();
      },
      separatorBuilder: (context, index) {
        return const SizedBox(height: 8); // مسافة بين العناصر
      },
    );
  }
}
