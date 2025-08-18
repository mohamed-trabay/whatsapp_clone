import 'package:bloc/bloc.dart';
import 'package:whatsapp_clone/features/home/data/datasources/chat_data.dart';
import 'package:whatsapp_clone/features/stories/data/models/story_model.dart';

part 'ubdate_state.dart';

class UbdateCubit extends Cubit<UbdateState> {
  UbdateCubit() : super(UbdateInitial());
  void loadUpdates() {
    emit(UbdateLoading());
    final recent = ChatData.stories;
    emit(UpdatesSuccess(recent: recent));
  }
}
