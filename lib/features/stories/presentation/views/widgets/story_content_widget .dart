import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:whatsapp_clone/features/stories/data/models/story_model.dart';

class StoryContentWidget extends StatelessWidget {
  final StoryModel story;
  final int? storyIndex;

  const StoryContentWidget({super.key, required this.story, this.storyIndex});

  @override
  Widget build(BuildContext context) {
    final List<String> storyImages = [
      'https://images.unsplash.com/photo-1506905925346-21bda4d32df4?w=400&h=600&fit=crop',
      'https://images.unsplash.com/photo-1501594907352-04cda38ebc29?w=400&h=600&fit=crop',
      'https://images.unsplash.com/photo-1518837695005-2083093ee35b?w=400&h=600&fit=crop',
    ];

    return Container(
      width: double.infinity,
      height: double.infinity,
      child: Image.network(
        story.imageUrl.isNotEmpty
            ? story.imageUrl
            : storyImages[storyIndex ?? 0],
        fit: BoxFit.cover,
        loadingBuilder: (context, child, loadingProgress) {
          if (loadingProgress == null) return child;
          return Center(
            child: CircularProgressIndicator(
              color: Colors.white,
              value:
                  loadingProgress.expectedTotalBytes != null
                      ? loadingProgress.cumulativeBytesLoaded /
                          loadingProgress.expectedTotalBytes!
                      : null,
            ),
          );
        },
        errorBuilder: (context, error, stackTrace) {
          return Container(
            color: Colors.grey[800],
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.broken_image, color: Colors.white54, size: 64.sp),
                  SizedBox(height: 16.h),
                  Text(
                    'Failed to load story',
                    style: TextStyle(color: Colors.white54, fontSize: 16.sp),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
