part of 'ubdate_cubit.dart';

sealed class UbdateState {}

final class UbdateInitial extends UbdateState {}

final class UbdateLoading extends UbdateState {}

class UpdatesSuccess extends UbdateState {
  final List<StoryModel> recent;
  UpdatesSuccess({required this.recent});

  List<Object?> get props => [recent];
}
