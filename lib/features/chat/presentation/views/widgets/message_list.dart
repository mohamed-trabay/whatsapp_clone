import 'package:flutter/material.dart';
import 'package:whatsapp_clone/features/chat/data/models/message_model.dart';
import 'package:whatsapp_clone/features/chat/presentation/views/widgets/message_bubble.dart';

class MessageList extends StatelessWidget {
  final List<Message> messages;
  final GlobalKey<AnimatedListState> listKey;

  const MessageList({required this.messages, required this.listKey, super.key});

  @override
  Widget build(BuildContext context) {
    return AnimatedList(
      key: listKey,
      initialItemCount: messages.length,
      padding: const EdgeInsets.symmetric(vertical: 8),
      itemBuilder: (context, index, animation) {
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          child: MessageBubble(message: messages[index], animation: animation),
        );
      },
    );
  }
}
