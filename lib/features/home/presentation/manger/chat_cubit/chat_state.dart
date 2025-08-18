part of 'chat_cubit.dart';

@immutable
sealed class ChatState {}

final class ChatInitial extends ChatState {}

final class ChatLoading extends ChatState {}

final class ChatSuccess extends ChatState {
  final List<ChatModel> chats;

  ChatSuccess({required this.chats});

  List<Object?> get props => [chats];
}
