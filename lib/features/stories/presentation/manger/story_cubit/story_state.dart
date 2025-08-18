import 'package:whatsapp_clone/features/stories/data/models/story_model.dart';

abstract class StoryState {}

class StoryInitial extends StoryState {}

class StoryLoading extends StoryState {}

class StoryLoaded extends StoryState {
  final List<StoryModel> stories;
  final int currentUserIndex;
  final int currentStoryIndex;

  StoryLoaded({
    required this.stories,
    this.currentUserIndex = 0,
    this.currentStoryIndex = 0,
  });

  StoryLoaded copyWith({
    List<StoryModel>? stories,
    int? currentUserIndex,
    int? currentStoryIndex,
  }) {
    return StoryLoaded(
      stories: stories ?? this.stories,
      currentUserIndex: currentUserIndex ?? this.currentUserIndex,
      currentStoryIndex: currentStoryIndex ?? this.currentStoryIndex,
    );
  }
}

class StoryError extends StoryState {
  final String message;

  StoryError(this.message);
}
