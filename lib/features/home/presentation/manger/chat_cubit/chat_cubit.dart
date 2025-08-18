import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:whatsapp_clone/features/home/data/datasources/chat_data.dart';
import 'package:whatsapp_clone/features/home/data/models/chat_model.dart';

part 'chat_state.dart';

class ChatCubit extends Cubit<ChatState> {
  ChatCubit() : super(ChatInitial());
  void loadChats() {
    emit(ChatLoading());

    final chats = ChatData.chats;

    emit(ChatSuccess(chats: chats));
  }
}
