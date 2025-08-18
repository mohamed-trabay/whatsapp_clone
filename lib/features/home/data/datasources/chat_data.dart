import 'package:whatsapp_clone/features/home/data/models/chat_model.dart';
import 'package:whatsapp_clone/features/stories/data/models/story_model.dart';

class ChatData {
  static List<ChatModel> chats = [
    ChatModel(
      name: "Hagar",
      lastMessage: "Reacted ❤️ to 'Done Deal'",
      time: "8:05 PM",
      unreadCount: 0,
      imageUrl:
          "https://images.unsplash.com/photo-1544005313-94ddf0286df2?w=200&h=200&fit=crop&crop=face",
    ),
    ChatModel(
      name: "Hassan",
      lastMessage: "شوفت الفيلم الجديد؟ احلى حاجة! 😍",
      time: "6:00 PM",
      unreadCount: 1,
      imageUrl: "https://cdn-icons-png.flaticon.com/128/7710/7710521.png",
    ),
    ChatModel(
      name: "Omar Khaled",
      lastMessage: 'Check your email bro, I sent you the report.',
      time: "5:40 PM",
      unreadCount: 0,
      imageUrl:
          "https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=200&h=200&fit=crop&crop=face",
    ),
    ChatModel(
      name: "Ahmed Ali",
      lastMessage: "بعتلك الملفات اللي طلبتها على الإيميل",
      time: "3:30 PM",
      unreadCount: 0,
      imageUrl:
          "https://images.unsplash.com/photo-1472099645785-5658abf4ff4e?w=200&h=200&fit=crop&crop=face",
    ),
    ChatModel(
      name: "hatem",
      lastMessage: "الديدلاين بكرة! مش بلاش تأجيل تاني 😅",
      time: "2:22 PM",
      unreadCount: 3,
      imageUrl:
          'https://images.unsplash.com/photo-1568602471122-7832951cc4c5?w=600&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8Mnx8bWFufGVufDB8fDB8fHww',
    ),
    ChatModel(
      name: "جامعة - كلية الهندسة",
      lastMessage: "تنبيه: محاضرة الرياضة بكرة اونلاين الساعة 10",
      time: "1:00 PM",
      unreadCount: 5,
      imageUrl:
          "https://images.unsplash.com/photo-1607703703520-bb638e84caf2?w=200&h=200&fit=crop&crop=center",
    ),
    ChatModel(
      name: "عائلة الشغل 👥",
      lastMessage: "اجتماع بكرة الساعة 9 صباحا في المكتب",
      time: "11:45 AM",
      unreadCount: 8,
      imageUrl:
          "https://images.unsplash.com/photo-1521737711867-e3b97375f902?w=200&h=200&fit=crop&crop=center",
    ),
    ChatModel(
      name: "محمد نبيل",
      lastMessage: "ايه رأيك نلعب فيفا النهاردة؟ 🎮",
      time: "10:15 AM",
      unreadCount: 0,
      imageUrl:
          "https://images.unsplash.com/photo-1463453091185-61582044d556?w=200&h=200&fit=crop&crop=face",
    ),
    ChatModel(
      name: "Aya Hassan",
      lastMessage: 'See you soon 💖',
      time: "Yesterday",
      unreadCount: 0,
      imageUrl:
          "https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=200&h=200&fit=crop&crop=face",
    ),
    ChatModel(
      name: "كريم ⚽",
      lastMessage: "مباراة الأهلي النهاردة! مين هيكسب؟",
      time: "Yesterday",
      unreadCount: 0,
      imageUrl:
          "https://images.unsplash.com/photo-1500648767791-00dcc994a43e?w=200&h=200&fit=crop&crop=face",
    ),
  ];

  static List<StoryModel> stories = [
    const StoryModel(
      name: "محمد نبيل",
      imageUrl:
          "https://images.unsplash.com/photo-1463453091185-61582044d556?w=200&h=200&fit=crop&crop=face",
      time: "Just now",
      isNew: true,
    ),
    const StoryModel(
      name: "Aya Hassan",
      imageUrl:
          "https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=200&h=200&fit=crop&crop=face",
      time: "15 min ago",
      isNew: false,
    ),
    const StoryModel(
      name: "Ebrahim",
      imageUrl:
          "https://images.unsplash.com/photo-1578852612716-854e527abf2e?w=600&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MTV8fHN0b3J5fGVufDB8fDB8fHww",
      time: "30 min ago",
      isNew: false,
    ),
    const StoryModel(
      name: "Ahmed Ali",
      imageUrl:
          "https://images.unsplash.com/photo-1472099645785-5658abf4ff4e?w=200&h=200&fit=crop&crop=face",
      time: "1 hour ago",
      isNew: true,
    ),
    const StoryModel(
      name: "عائلة الشغل",
      imageUrl:
          "https://images.unsplash.com/photo-1521737711867-e3b97375f902?w=200&h=200&fit=crop&crop=center",
      time: "2 hours ago",
      isNew: true,
    ),
    const StoryModel(
      name: "كريم",
      imageUrl:
          "https://images.unsplash.com/photo-1500648767791-00dcc994a43e?w=200&h=200&fit=crop&crop=face",
      time: "Yesterday",
      isNew: true,
    ),
    const StoryModel(
      name: "Nour",
      imageUrl:
          "https://images.unsplash.com/photo-1502086223501-7ea6ecd79368?w=600&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8Mnx8cGxheXxlbnwwfHwwfHx8MA%3D%3D",
      time: "Yesterday",
      isNew: true,
    ),
  ];
}
