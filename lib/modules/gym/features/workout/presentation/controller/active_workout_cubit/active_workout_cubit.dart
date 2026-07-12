import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';

import '../../../data/datasource/workout_local_datasource.dart';
import '../../../data/model/workout_schema.dart';
import '../../../data/repository/workout_repository.dart';

part 'active_workout_state.dart';

class ActiveWorkoutCubit extends Cubit<ActiveWorkoutState> {
  final WorkoutRepository _repository;
  Timer? _timer;

  ActiveWorkoutCubit(this._repository) : super(const ActiveWorkoutState());

  Future<void> loadRoutine(String routineName) async {
    emit(state.copyWith(status: ActiveWorkoutStatus.loading));
    try {
      if (await _repository.hasSessionToday()) {
        emit(
          state.copyWith(
            status: ActiveWorkoutStatus.failure,
            errorMessage: 'already_logged_today',
          ),
        );
        return;
      }

      final exercises = await _repository.getRoutineExercises(routineName);
      final exerciseSetCounts = await _repository.getRoutineExerciseSetCounts(
        routineName,
      );
      final exerciseSetsToFailure = await _repository
          .getRoutineExerciseSetsToFailure(routineName);
      final previousStats = <String, String>{};
      final exerciseHistory = <String, List<String>>{};

      for (final exercise in exercises) {
        var historyEntries = await _repository.getExerciseHistory(
          exercise.name,
        );
        if (historyEntries.isEmpty && exercise.englishName.isNotEmpty) {
          historyEntries = await _repository.getExerciseHistory(
            exercise.englishName,
          );
        }
        previousStats[exercise.name] = _formatPreviousStat(historyEntries);
        exerciseHistory[exercise.name] = historyEntries
            .take(8)
            .map(_formatHistoryEntry)
            .toList();
      }

      emit(
        state.copyWith(
          status: ActiveWorkoutStatus.ready,
          routineName: routineName,
          exercises: exercises,
          exerciseSetCounts: exerciseSetCounts,
          exerciseSetsToFailure: exerciseSetsToFailure,
          previousStats: previousStats,
          exerciseHistory: exerciseHistory,
          elapsed: Duration.zero,
        ),
      );
      _startTimer();
    } catch (error) {
      emit(
        state.copyWith(
          status: ActiveWorkoutStatus.failure,
          errorMessage: error.toString(),
        ),
      );
    }
  }

  Future<void> finishWorkout() async {
    if (state.isCardioDay) {
      await finishCardio();
      return;
    }

    final exerciseLogs = <ExerciseLog>[];

    for (
      var exerciseIndex = 0;
      exerciseIndex < state.exercises.length;
      exerciseIndex++
    ) {
      final exercise = state.exercises[exerciseIndex];
      final setLogs = <WorkoutSetLog>[];

      for (
        var setNumber = 1;
        setNumber <= state.plannedSetCount(exerciseIndex);
        setNumber++
      ) {
        final setInput = state.setInput(
          exerciseIndex: exerciseIndex,
          setNumber: setNumber,
        );
        setLogs.add(
          WorkoutSetLog()
            ..setNumber = setNumber
            ..weightKg = setInput.weightKg
            ..reps = setInput.reps
            ..isCompleted = state.isSetCompleted(
              exerciseIndex: exerciseIndex,
              setNumber: setNumber,
            ),
        );
      }

      exerciseLogs.add(
        ExerciseLog()
          ..exerciseName = exercise.name
          ..englishName = exercise.englishName
          ..targetMuscleGroup = exercise.targetMuscleGroup
          ..sets = setLogs,
      );
    }

    await _repository.saveCompletedRoutine(
      routineName: state.routineName,
      exercises: exerciseLogs,
    );
  }

  Future<void> finishCardio() {
    final cardio = state.cardioInput;
    return _repository.saveCompletedRoutine(
      routineName: state.routineName,
      exercises: [
        ExerciseLog()
          ..exerciseName = 'Cardio Session'
          ..englishName = 'Cardio Session'
          ..targetMuscleGroup = 'Cardio'
          ..durationMinutes = cardio.durationMinutes
          ..distanceKm = cardio.distanceKm
          ..calories = cardio.calories
          ..notes = cardio.notes
          ..sets = [],
      ],
    );
  }

  void toggleSet({required int exerciseIndex, required int setNumber}) {
    final setId = _setId(exerciseIndex: exerciseIndex, setNumber: setNumber);
    final completedSets = Set<String>.from(state.completedSets);

    if (completedSets.contains(setId)) {
      completedSets.remove(setId);
    } else {
      completedSets.add(setId);
    }

    emit(state.copyWith(completedSets: completedSets));
  }

  String? validateSetCompletion({
    required int exerciseIndex,
    required int setNumber,
  }) {
    if (state.isSetCompleted(
      exerciseIndex: exerciseIndex,
      setNumber: setNumber,
    )) {
      return null;
    }

    if (setNumber > 1 &&
        !state.isSetCompleted(
          exerciseIndex: exerciseIndex,
          setNumber: setNumber - 1,
        )) {
      return 'complete_previous_set';
    }

    final setInput = state.setInput(
      exerciseIndex: exerciseIndex,
      setNumber: setNumber,
    );

    if (setInput.weightKg == null || setInput.weightKg! <= 0) {
      return 'enter_weight';
    }

    if (setInput.reps == null || setInput.reps! <= 0) {
      return 'enter_reps';
    }

    return null;
  }

  String? validateWorkoutCompletion() {
    if (state.isCardioDay) {
      return validateCardioCompletion();
    }

    for (
      var exerciseIndex = 0;
      exerciseIndex < state.exercises.length;
      exerciseIndex++
    ) {
      for (
        var setNumber = 1;
        setNumber <= state.plannedSetCount(exerciseIndex);
        setNumber++
      ) {
        if (!state.isSetCompleted(
          exerciseIndex: exerciseIndex,
          setNumber: setNumber,
        )) {
          return 'complete_all_sets';
        }
      }
    }

    return null;
  }

  String? validateCardioCompletion() {
    final duration = state.cardioInput.durationMinutes;
    if (duration == null || duration <= 0) {
      return 'enter_cardio_duration';
    }
    return null;
  }

  void updateCardioDuration(String value) {
    final parsedValue = int.tryParse(value);
    emit(
      state.copyWith(
        cardioInput: state.cardioInput.copyWith(
          durationMinutes: parsedValue,
          clearDurationMinutes: value.trim().isEmpty || parsedValue == null,
        ),
      ),
    );
  }

  void updateCardioDistance(String value) {
    final parsedValue = double.tryParse(value);
    emit(
      state.copyWith(
        cardioInput: state.cardioInput.copyWith(
          distanceKm: parsedValue,
          clearDistanceKm: value.trim().isEmpty || parsedValue == null,
        ),
      ),
    );
  }

  void updateCardioCalories(String value) {
    final parsedValue = int.tryParse(value);
    emit(
      state.copyWith(
        cardioInput: state.cardioInput.copyWith(
          calories: parsedValue,
          clearCalories: value.trim().isEmpty || parsedValue == null,
        ),
      ),
    );
  }

  void updateCardioNotes(String value) {
    emit(state.copyWith(cardioInput: state.cardioInput.copyWith(notes: value)));
  }

  void updateSetWeight({
    required int exerciseIndex,
    required int setNumber,
    required String value,
  }) {
    final parsedValue = double.tryParse(value);
    final setId = _setId(exerciseIndex: exerciseIndex, setNumber: setNumber);
    final currentInput = state.setInputs[setId] ?? const ActiveSetInput();
    final setInputs = Map<String, ActiveSetInput>.from(state.setInputs)
      ..[setId] = currentInput.copyWith(
        weightKg: parsedValue,
        clearWeightKg: value.trim().isEmpty || parsedValue == null,
      );

    emit(state.copyWith(setInputs: setInputs));
  }

  void updateSetReps({
    required int exerciseIndex,
    required int setNumber,
    required String value,
  }) {
    final parsedValue = int.tryParse(value);
    final setId = _setId(exerciseIndex: exerciseIndex, setNumber: setNumber);
    final currentInput = state.setInputs[setId] ?? const ActiveSetInput();
    final setInputs = Map<String, ActiveSetInput>.from(state.setInputs)
      ..[setId] = currentInput.copyWith(
        reps: parsedValue,
        clearReps: value.trim().isEmpty || parsedValue == null,
      );

    emit(state.copyWith(setInputs: setInputs));
  }

  static String _setId({required int exerciseIndex, required int setNumber}) {
    return '$exerciseIndex-$setNumber';
  }

  void _startTimer() {
    _timer?.cancel();
    final startedAt = DateTime.now();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (!isClosed) {
        emit(state.copyWith(elapsed: DateTime.now().difference(startedAt)));
      }
    });
  }

  String _formatPreviousStat(List<ExerciseLogHistoryEntry> entries) {
    if (entries.isEmpty) return 'Last: -- kg x -- reps';
    if (entries.first.exercise.targetMuscleGroup == 'Cardio') {
      final cardio = entries.first.exercise;
      return 'Last: ${cardio.durationMinutes ?? '--'} min';
    }
    final bestSet = _bestSet(entries.first.exercise.sets);
    if (bestSet == null) return 'Last: -- kg x -- reps';
    return 'Last: ${bestSet.weightKg?.toStringAsFixed(1) ?? '--'} kg x ${bestSet.reps ?? '--'} reps';
  }

  String _formatHistoryEntry(ExerciseLogHistoryEntry entry) {
    final bestSet = _bestSet(entry.exercise.sets);
    final date = DateFormat('d MMM').format(entry.session.timestamp);
    if (entry.exercise.targetMuscleGroup == 'Cardio') {
      final distance = entry.exercise.distanceKm == null
          ? ''
          : ' - ${entry.exercise.distanceKm!.toStringAsFixed(2)} km';
      return '$date - ${entry.session.executedRoutineName}: ${entry.exercise.durationMinutes ?? '--'} min$distance';
    }
    if (bestSet == null) {
      return '$date - ${entry.session.executedRoutineName}: --';
    }
    return '$date - ${entry.session.executedRoutineName}: ${bestSet.weightKg?.toStringAsFixed(1) ?? '--'} kg x ${bestSet.reps ?? '--'}';
  }

  WorkoutSetLog? _bestSet(List<WorkoutSetLog> sets) {
    final completedSets = sets
        .where(
          (set) => set.isCompleted && set.weightKg != null && set.reps != null,
        )
        .toList();
    if (completedSets.isEmpty) return null;
    completedSets.sort((a, b) {
      final aVolume = a.weightKg! * a.reps!;
      final bVolume = b.weightKg! * b.reps!;
      return bVolume.compareTo(aVolume);
    });
    return completedSets.first;
  }

  @override
  Future<void> close() {
    _timer?.cancel();
    return super.close();
  }
}
