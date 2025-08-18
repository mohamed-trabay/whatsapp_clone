import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:whatsapp_clone/core/utils/app_router.dart';
import 'package:whatsapp_clone/features/home/presentation/manger/chat_cubit/chat_cubit.dart';
import 'package:whatsapp_clone/features/home/presentation/views/widgets/chat_item.dart';

class ChatListView extends StatelessWidget {
  const ChatListView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ChatCubit, ChatState>(
      builder: (context, state) {
        if (state is ChatSuccess) {
          return ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: state.chats.length,
            itemBuilder: (context, index) {
              return Padding(
                padding: EdgeInsets.only(top: 20.w),
                child: GestureDetector(
                  onTap: () {
                    GoRouter.of(
                      context,
                    ).push(AppRouter.kChatView, extra: state.chats[index]);
                  },
                  child: ChatItem(
                    name: state.chats[index].name,
                    message: state.chats[index].lastMessage,
                    time: state.chats[index].time,
                    imageUrl: state.chats[index].imageUrl,
                    unreadCount: state.chats[index].unreadCount,
                  ),
                ),
              );
            },
          );
        } else {
          return Center(
            child: CircularProgressIndicator(
              color: Theme.of(context).primaryColor,
            ),
          );
        }
      },
    );
  }
}
