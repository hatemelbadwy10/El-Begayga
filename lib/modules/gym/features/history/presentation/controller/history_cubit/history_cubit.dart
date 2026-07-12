import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../workout/data/model/workout_schema.dart';
import '../../../../workout/data/repository/workout_repository.dart';

part 'history_state.dart';

class HistoryCubit extends Cubit<HistoryState> {
  final WorkoutRepository _workoutRepository;

  HistoryCubit(this._workoutRepository) : super(const HistoryState());

  Future<void> loadHistory() async {
    emit(state.copyWith(status: HistoryStatus.loading));
    try {
      final sessions = await _workoutRepository.getWorkoutSessions();
      emit(state.copyWith(status: HistoryStatus.ready, sessions: sessions));
    } catch (error) {
      emit(
        state.copyWith(
          status: HistoryStatus.failure,
          errorMessage: error.toString(),
        ),
      );
    }
  }
}
