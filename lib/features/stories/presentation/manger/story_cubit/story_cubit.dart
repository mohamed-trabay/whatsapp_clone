import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:whatsapp_clone/features/stories/data/models/story_model.dart';

class StoryCubit extends Cubit<List<StoryModel>> {
  StoryCubit(List<StoryModel> initialStories) : super(initialStories);

  void markAsSeen(int index) {
    final updatedStories = List<StoryModel>.from(state);
    updatedStories[index] = updatedStories[index].copyWith(isNew: false);
    emit(updatedStories);
  }
}
