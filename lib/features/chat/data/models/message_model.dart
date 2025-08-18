class Message {
  final String text;
  final bool isMe;
  final DateTime time;

  Message({required this.text, required this.isMe, required this.time});
}

List<Message> demoMessages = [
  Message(
    text: "Hey! How are you?",
    isMe: false,
    time: DateTime.now().subtract(const Duration(minutes: 6)),
  ),
  Message(
    text: "I’m good, thanks! And you?",
    isMe: true,
    time: DateTime.now().subtract(const Duration(minutes: 5)),
  ),
  Message(
    text: "Doing well 😊",
    isMe: false,
    time: DateTime.now().subtract(const Duration(minutes: 4)),
  ),
  Message(
    text: "What are you up to?",
    isMe: false,
    time: DateTime.now().subtract(const Duration(minutes: 3)),
  ),
  Message(
    text: "Just working on Flutter.",
    isMe: true,
    time: DateTime.now().subtract(const Duration(minutes: 2)),
  ),
  Message(
    text: " Check your email bro, I sent you the report",
    isMe: false,
    time: DateTime.now().subtract(const Duration(minutes: 1)),
  ),
];
