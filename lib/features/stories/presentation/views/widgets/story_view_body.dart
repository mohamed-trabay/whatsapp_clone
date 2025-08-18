import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:whatsapp_clone/features/stories/presentation/manger/story_cubit/story_cubit.dart';
import 'package:whatsapp_clone/features/stories/presentation/manger/story_cubit/story_state.dart';
import 'package:whatsapp_clone/features/stories/presentation/views/widgets/story_bottom_bar.dart';
import 'package:whatsapp_clone/features/stories/presentation/views/widgets/story_content_widget%20.dart';
import 'package:whatsapp_clone/features/stories/presentation/views/widgets/story_header_widget%20.dart';

import 'package:whatsapp_clone/features/stories/data/models/story_model.dart';
import 'dart:async';

import 'package:whatsapp_clone/features/stories/presentation/views/widgets/story_rogress_bar.dart';

class StoryViewBody extends StatefulWidget {
  final StoryModel? storyModel;
  final int initialStoryIndex;

  const StoryViewBody({super.key, this.storyModel, this.initialStoryIndex = 0});

  @override
  State<StoryViewBody> createState() => _StoryViewBodyState();
}

class _StoryViewBodyState extends State<StoryViewBody>
    with TickerProviderStateMixin {
  int currentStoryIndex = 0;
  int totalStories = 1;

  Timer? _timer;
  late AnimationController _progressController;
  late Animation<double> _progressAnimation;

  final int storyDuration = 5;

  @override
  void initState() {
    super.initState();

    _progressController = AnimationController(
      duration: Duration(seconds: storyDuration),
      vsync: this,
    );

    _progressAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _progressController, curve: Curves.linear),
    );

    context.read<StoryCubit>().openStoryAt(widget.initialStoryIndex);
    _startStory();
  }

  @override
  void dispose() {
    _timer?.cancel();
    _progressController.dispose();
    super.dispose();
  }

  void _startStory() {
    _progressController.reset();
    _progressController.forward();

    _timer = Timer(Duration(seconds: storyDuration), () {
      nextStory();
    });
  }

  void _pauseStory() {
    _timer?.cancel();
    _progressController.stop();
  }

  void _resumeStory() {
    if (_progressController.value < 1.0) {
      _progressController.forward();
      final remainingTime =
          (storyDuration * (1.0 - _progressController.value)).round();
      _timer = Timer(Duration(seconds: remainingTime), () {
        nextStory();
      });
    }
  }

  void nextStory() {
    _timer?.cancel();

    final cubit = context.read<StoryCubit>();
    final currentStory = cubit.getCurrentStory();

    if (currentStory != null) {
      // تحديث الستوري كمشاهدة
      cubit.markStoryAsViewed(cubit.currentUserIndex);

      // الانتقال للستوري التالية
      cubit.nextStoryForCurrentUser();

      // التحقق من وجود ستوري أخرى
      final nextStory = cubit.getCurrentStory();
      if (nextStory != null) {
        _startStory();
      } else {
        Navigator.pop(context);
      }
    } else {
      Navigator.pop(context);
    }
  }

  void previousStory() {
    _timer?.cancel();

    final cubit = context.read<StoryCubit>();
    cubit.previousStoryForCurrentUser();

    final previousStory = cubit.getCurrentStory();
    if (previousStory != null) {
      _startStory();
    } else {
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: BlocBuilder<StoryCubit, StoryState>(
        builder: (context, state) {
          if (state is StoryLoading) {
            return const Center(
              child: CircularProgressIndicator(color: Colors.white),
            );
          }

          if (state is StoryError) {
            return Center(
              child: Text(
                state.message,
                style: const TextStyle(color: Colors.white),
              ),
            );
          }

          if (state is StoryLoaded) {
            final currentStory = context.read<StoryCubit>().getCurrentStory();
            totalStories =
                context.read<StoryCubit>().getCurrentUserStoriesCount();

            if (currentStory == null) {
              return const Center(
                child: Text(
                  'No story found',
                  style: TextStyle(color: Colors.white),
                ),
              );
            }

            return SafeArea(
              child: Column(
                children: [
                  AnimatedBuilder(
                    animation: _progressAnimation,
                    builder: (context, child) {
                      return StoryProgressBar(
                        currentIndex: currentStoryIndex,
                        totalStories: totalStories,
                        currentProgress: _progressAnimation.value,
                      );
                    },
                  ),

                  SizedBox(height: 16.h),

                  // هنا هنمرر الـ StoryModel للـ header
                  StoryHeaderWidget(story: currentStory),

                  SizedBox(height: 16.h),

                  Expanded(
                    child: GestureDetector(
                      onTapUp: (details) {
                        final screenWidth = MediaQuery.of(context).size.width;
                        if (details.globalPosition.dx < screenWidth / 2) {
                          previousStory();
                        } else {
                          nextStory();
                        }
                      },
                      onLongPressStart: (_) {
                        _pauseStory();
                      },
                      onLongPressEnd: (_) {
                        _resumeStory();
                      },
                      // هنا هنمرر الـ StoryModel والـ storyIndex للـ content
                      child: StoryContentWidget(
                        story: currentStory,
                        storyIndex: currentStoryIndex, // هنا بنمرر الاندكس
                      ),
                    ),
                  ),

                  SizedBox(height: 16.h),

                  StoryBottomBar(),
                ],
              ),
            );
          }

          return const SizedBox.shrink();
        },
      ),
    );
  }
}
