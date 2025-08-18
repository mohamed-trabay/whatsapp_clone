import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:whatsapp_clone/features/stories/presentation/manger/story_cubit/story_cubit.dart';
import 'package:whatsapp_clone/features/stories/presentation/views/widgets/story_view_body.dart';

class StoryView extends StatelessWidget {
  const StoryView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => StoryCubit()..loadStories(),
      child: const Scaffold(body: StoryViewBody()),
    );
  }
}
