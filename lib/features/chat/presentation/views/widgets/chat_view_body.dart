import 'package:flutter/material.dart';
import 'package:whatsapp_clone/core/utils/assets.dart';
import 'package:whatsapp_clone/features/chat/data/models/message_model.dart';
import 'package:whatsapp_clone/features/chat/presentation/views/widgets/chat_appbar.dart';
import 'package:whatsapp_clone/features/chat/presentation/views/widgets/message_list.dart';
import '../widgets/message_input.dart';

class ChatViewBody extends StatefulWidget {
  const ChatViewBody({super.key});

  @override
  State<ChatViewBody> createState() => _ChatViewBodyState();
}

class _ChatViewBodyState extends State<ChatViewBody>
    with TickerProviderStateMixin {
  final TextEditingController _controller = TextEditingController();
  final GlobalKey<AnimatedListState> _listKey = GlobalKey<AnimatedListState>();
  List<Message> messages = List.from(demoMessages);

  void _sendMessage() {
    if (_controller.text.trim().isEmpty) return;

    final newMessage = Message(
      text: _controller.text.trim(),
      isMe: true,
      time: DateTime.now(),
    );

    messages.add(newMessage);
    _listKey.currentState?.insertItem(
      messages.length - 1,
      duration: const Duration(milliseconds: 300),
    );
    _controller.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: ChatAppBar(),
      body: Column(
        children: [
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                image: DecorationImage(
                  image:
                      Theme.of(context).brightness == Brightness.dark
                          ? const AssetImage(AssetsData.backgrounddark)
                          : const AssetImage(AssetsData.backgroundLight),
                  fit: BoxFit.cover,
                ),
              ),
              child: MessageList(messages: messages, listKey: _listKey),
            ),
          ),
          MessageInput(controller: _controller, onSend: _sendMessage),
        ],
      ),
    );
  }
}
