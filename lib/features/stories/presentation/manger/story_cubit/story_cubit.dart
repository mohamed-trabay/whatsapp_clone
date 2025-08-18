import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:whatsapp_clone/features/home/data/datasources/chat_data.dart';
import 'package:whatsapp_clone/features/stories/data/models/story_model.dart';
import 'package:whatsapp_clone/features/stories/presentation/manger/story_cubit/story_state.dart';

class StoryCubit extends Cubit<StoryState> {
  StoryCubit() : super(StoryInitial());

  List<StoryModel> _allStories = [];
  int _currentUserIndex = 0;

  void loadStories() {
    emit(StoryLoading());
    try {
      _allStories = ChatData.stories;
      emit(StoryLoaded(stories: _allStories));
    } catch (e) {
      emit(StoryError('Failed to load stories: $e'));
    }
  }

  void openStoryAt(int userIndex) {
    if (userIndex < _allStories.length) {
      _currentUserIndex = userIndex;
      emit(
        StoryLoaded(
          stories: _allStories,
          currentUserIndex: userIndex,
          currentStoryIndex: 0,
        ),
      );
    }
  }

  void nextStoryForCurrentUser() {
    if (_currentUserIndex < _allStories.length - 1) {
      _currentUserIndex++;
      emit(
        StoryLoaded(
          stories: _allStories,
          currentUserIndex: _currentUserIndex,
          currentStoryIndex: 0,
        ),
      );
    }
  }

  void previousStoryForCurrentUser() {
    if (_currentUserIndex > 0) {
      _currentUserIndex--;
      emit(
        StoryLoaded(
          stories: _allStories,
          currentUserIndex: _currentUserIndex,
          currentStoryIndex: 0,
        ),
      );
    }
  }

  StoryModel? getCurrentStory() {
    if (_allStories.isNotEmpty && _currentUserIndex < _allStories.length) {
      return _allStories[_currentUserIndex];
    }
    return null;
  }

  void markStoryAsViewed(int index) {
    if (index < _allStories.length) {
      _allStories[index] = _allStories[index].copyWith(isNew: false);
      emit(
        StoryLoaded(stories: _allStories, currentUserIndex: _currentUserIndex),
      );
    }
  }

  int getCurrentUserStoriesCount() {
    return 1;
  }

  int get currentUserIndex => _currentUserIndex;
}
