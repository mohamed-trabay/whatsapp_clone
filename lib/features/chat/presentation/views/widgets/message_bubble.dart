import 'package:flutter/material.dart';
import 'package:chat_bubbles/chat_bubbles.dart';
import 'package:whatsapp_clone/features/chat/data/models/message_model.dart';

class MessageBubble extends StatelessWidget {
  final Message message;
  final Animation<double>? animation;

  const MessageBubble({super.key, required this.message, this.animation});

  @override
  Widget build(BuildContext context) {
    final textColor =
        Theme.of(context).brightness == Brightness.dark
            ? Colors.white
            : Colors.black;
    Widget bubble = BubbleSpecialOne(
      seen: true,

      text: message.text,
      isSender: message.isMe,
      color:
          message.isMe
              ? Theme.of(context).brightness == Brightness.dark
                  ? const Color(0xff056162)
                  : const Color(0xffD0FECF)
              : Theme.of(context).brightness == Brightness.dark
              ? const Color(0xff262626)
              : const Color(0xffffffff),
      textStyle: TextStyle(color: textColor, fontSize: 16),
      // bubbleRadius: 12,
      tail: true,
    );

    if (animation != null) {
      return FadeTransition(
        opacity: animation!,
        child: SlideTransition(
          position: Tween<Offset>(
            begin: const Offset(1, 0),
            end: Offset.zero,
          ).animate(animation!),
          child: bubble,
        ),
      );
    }

    return bubble;
  }
}
