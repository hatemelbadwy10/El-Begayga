import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../data/repository/home_repository.dart';
import '../../../../workout/data/repository/workout_repository.dart';

part 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  final HomeRepository _repository;
  final WorkoutRepository _workoutRepository;

  HomeCubit(this._repository, this._workoutRepository)
    : super(const HomeState());

  Future<void> loadUser() async {
    final userName = _repository.getUserName();
    final nextRoutineName = await _workoutRepository.getNextRoutineName();
    final allowMultipleSessionsToday = _repository
        .getAllowMultipleSessionsToday();
    final hasSessionToday = allowMultipleSessionsToday
        ? false
        : await _workoutRepository.hasSessionToday();
    final lastSession = await _workoutRepository.getLastSession();
    emit(
      state.copyWith(
        status: HomeStatus.ready,
        userName: userName,
        needsName: userName == null,
        nextRoutineName: nextRoutineName,
        hasSessionToday: hasSessionToday,
        allowMultipleSessionsToday: allowMultipleSessionsToday,
        todaySessionName: hasSessionToday
            ? lastSession?.executedRoutineName
            : null,
      ),
    );
  }

  Future<void> saveUserName(String name) async {
    final trimmedName = name.trim();
    if (trimmedName.isEmpty) {
      emit(state.copyWith(nameError: 'enter_name_first'));
      return;
    }

    await _repository.saveUserName(trimmedName);
    final nextRoutineName = await _workoutRepository.getNextRoutineName();
    final allowMultipleSessionsToday = _repository
        .getAllowMultipleSessionsToday();
    final hasSessionToday = allowMultipleSessionsToday
        ? false
        : await _workoutRepository.hasSessionToday();
    final lastSession = await _workoutRepository.getLastSession();
    emit(
      state.copyWith(
        status: HomeStatus.ready,
        userName: trimmedName,
        needsName: false,
        nameError: '',
        nextRoutineName: nextRoutineName,
        hasSessionToday: hasSessionToday,
        allowMultipleSessionsToday: allowMultipleSessionsToday,
        todaySessionName: hasSessionToday
            ? lastSession?.executedRoutineName
            : null,
      ),
    );
  }

  Future<void> saveRestDay() async {
    if (!_repository.getAllowMultipleSessionsToday() &&
        await _workoutRepository.hasSessionToday()) {
      return;
    }
    await _workoutRepository.saveRestDay();
    await loadUser();
  }
}
