import 'package:go_router/go_router.dart';
import 'package:whatsapp_clone/core/widgets/trans.dart';
import 'package:whatsapp_clone/features/chat/presentation/views/chat_view.dart';
import 'package:whatsapp_clone/features/home/presentation/views/home_view.dart';
import 'package:whatsapp_clone/features/splash/presentation/views/splash_view.dart';
import 'package:whatsapp_clone/features/stories/presentation/views/story_view.dart';
import 'package:whatsapp_clone/features/stories/presentation/views/updates_view.dart';

abstract class AppRouter {
  static const kHomeView = '/homeView';
  static const kChatView = '/chat';
  static const kubdateView = '/ubdateView';
  static const kstoryView = '/storyView';

  static final router = GoRouter(
    routes: [
      GoRoute(path: '/', builder: (context, state) => const SplashView()),
      GoRoute(path: kHomeView, builder: (context, state) => const HomeView()),
      GoRoute(path: kChatView, builder: (_, __) => const ChatView()),
      GoRoute(
        path: kubdateView,
        pageBuilder: (context, state) => myPage(const UpdatesView(), state),
      ),
      GoRoute(path: kstoryView, builder: (_, __) => const StoryView()),
    ],
  );
}
