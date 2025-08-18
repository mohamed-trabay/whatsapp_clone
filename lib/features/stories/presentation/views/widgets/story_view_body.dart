import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:whatsapp_clone/features/stories/presentation/views/widgets/story_bottom_bar.dart';
import 'package:whatsapp_clone/features/stories/presentation/views/widgets/story_content_widget%20.dart';
import 'package:whatsapp_clone/features/stories/presentation/views/widgets/story_header_widget%20.dart';
import 'package:whatsapp_clone/features/stories/presentation/views/widgets/story_rogress_bar.dart';

import 'dart:async';

class StoryViewBody extends StatefulWidget {
  const StoryViewBody({super.key});

  @override
  State<StoryViewBody> createState() => _StoryViewBodyState();
}

class _StoryViewBodyState extends State<StoryViewBody>
    with TickerProviderStateMixin {
  int currentStoryIndex = 0;
  int totalStories = 3; // عدد الستوريز للشخص الحالي

  Timer? _timer;
  late AnimationController _progressController;
  late Animation<double> _progressAnimation;

  final int storyDuration = 5; // 5 ثوانى لكل ستوري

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

    if (currentStoryIndex < totalStories - 1) {
      setState(() {
        currentStoryIndex++;
      });
      _startStory();
    } else {
      // الانتقال للشخص التالي أو الخروج
      Navigator.pop(context);
    }
  }

  void previousStory() {
    _timer?.cancel();

    if (currentStoryIndex > 0) {
      setState(() {
        currentStoryIndex--;
      });
      _startStory();
    } else {
      // الرجوع للشخص السابق أو الخروج
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Column(
          children: [
            // شريط التقدم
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

            // معلومات المرسل
            StoryHeaderWidget(),

            SizedBox(height: 16.h),

            // محتوى الستوري
            Expanded(
              child: GestureDetector(
                onTapUp: (details) {
                  // تحديد الجانب المضغوط عليه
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
                child: StoryContentWidget(storyIndex: currentStoryIndex),
              ),
            ),

            SizedBox(height: 16.h),

            // الشريط السفلي
            StoryBottomBar(),
          ],
        ),
      ),
    );
  }
}
