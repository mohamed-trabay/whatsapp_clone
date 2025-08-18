class ChatModel {
  final String name;
  final String lastMessage;
  final String time;
  final int unreadCount;
  final String imageUrl;

  ChatModel({
    required this.name,
    required this.lastMessage,
    required this.time,
    required this.unreadCount,
    required this.imageUrl,
  });
}
