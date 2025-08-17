class ChatModel {
  final String name, lastMessage, time, avatarUrl;
  final bool pinned, muted;
  final int unread;
  ChatModel({
    required this.name,
    required this.lastMessage,
    required this.time,
    required this.avatarUrl,
    this.pinned = false,
    this.muted = false,
    this.unread = 0,
  });
}
