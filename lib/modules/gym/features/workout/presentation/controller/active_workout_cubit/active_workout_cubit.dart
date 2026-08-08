import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';

import '../../../../../../../core/notifications/local_notification_service.dart';
import '../../../data/datasource/workout_local_datasource.dart';
import '../../../data/model/workout_schema.dart';
import '../../../data/repository/workout_repository.dart';

part 'active_workout_state.dart';

class ActiveWorkoutCubit extends Cubit<ActiveWorkoutState> {
  final WorkoutRepository _repository;
  final LocalNotificationService? _notificationService;
  Future<void> _draftWrite = Future.value();

  ActiveWorkoutCubit(this._repository, [this._notificationService])
    : super(const ActiveWorkoutState());

  @override
  Future<void> close() async {
    await _waitForDraftWrite();
    return super.close();
  }

  Future<void> loadRoutine(String routineName, {DateTime? backdateTimestamp}) async {
    emit(state.copyWith(status: ActiveWorkoutStatus.loading, backdateTimestamp: backdateTimestamp));
    try {
      if (backdateTimestamp == null && await _repository.hasSessionToday()) {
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
      final draft = await _repository.getActiveWorkoutDraft(routineName);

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
          completedSets: _completedSetsFromDraft(draft),
          setInputs: _setInputsFromDraft(draft),
          cardioInput: _cardioInputFromDraft(draft),
        ),
      );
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
            ..weightUnit = setInput.weightUnit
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

    await _waitForDraftWrite();
    await _repository.saveCompletedRoutine(
      routineName: state.routineName,
      exercises: exerciseLogs,
      timestamp: state.backdateTimestamp,
      sessionId: state.editingSessionId,
    );
    await _notificationService?.refreshSchedules();
  }

  Future<void> finishCardio() async {
    final cardio = state.cardioInput;
    await _waitForDraftWrite();
    await _repository.saveCompletedRoutine(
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
      timestamp: state.backdateTimestamp,
      sessionId: state.editingSessionId,
    );
    await _notificationService?.refreshSchedules();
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
    _queuePersistDraft();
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
    _queuePersistDraft();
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
    _queuePersistDraft();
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
    _queuePersistDraft();
  }

  void updateCardioNotes(String value) {
    emit(state.copyWith(cardioInput: state.cardioInput.copyWith(notes: value)));
    _queuePersistDraft();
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
    _queuePersistDraft();
  }

  void updateSetWeightUnit({
    required int exerciseIndex,
    required int setNumber,
  }) {
    final setId = _setId(exerciseIndex: exerciseIndex, setNumber: setNumber);
    final currentInput = state.setInputs[setId] ?? const ActiveSetInput();

    String newUnit;
    switch (currentInput.weightUnit) {
      case 'kg':
        newUnit = 'lbs';
        break;
      case 'lbs':
        newUnit = 'plates';
        break;
      default:
        newUnit = 'kg';
        break;
    }

    final setInputs = Map<String, ActiveSetInput>.from(state.setInputs)
      ..[setId] = currentInput.copyWith(weightUnit: newUnit);

    emit(state.copyWith(setInputs: setInputs));
    _queuePersistDraft();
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
    _queuePersistDraft();
  }

  static String _setId({required int exerciseIndex, required int setNumber}) {
    return '$exerciseIndex-$setNumber';
  }

  void _queuePersistDraft() {
    _draftWrite = _waitForDraftWrite().then((_) => _persistDraft());
    unawaited(_draftWrite);
  }

  Future<void> _waitForDraftWrite() {
    return _draftWrite.catchError((_) {});
  }

  Future<void> _persistDraft() {
    final draft = ActiveWorkoutDraft()
      ..routineName = state.routineName
      ..editingSessionId = state.editingSessionId
      ..updatedAt = DateTime.now()
      ..cardioDurationMinutes = state.cardioInput.durationMinutes
      ..cardioDistanceKm = state.cardioInput.distanceKm
      ..cardioCalories = state.cardioInput.calories
      ..cardioNotes = state.cardioInput.notes
      ..sets = _draftSetsFromState();

    return _repository.saveActiveWorkoutDraft(draft);
  }

  List<ActiveWorkoutSetDraft> _draftSetsFromState() {
    final setIds = <String>{...state.setInputs.keys, ...state.completedSets};
    final drafts = <ActiveWorkoutSetDraft>[];

    for (final setId in setIds) {
      final parts = setId.split('-');
      if (parts.length != 2) continue;
      final exerciseIndex = int.tryParse(parts[0]);
      final setNumber = int.tryParse(parts[1]);
      if (exerciseIndex == null || setNumber == null) continue;

      final input = state.setInputs[setId] ?? const ActiveSetInput();
      drafts.add(
        ActiveWorkoutSetDraft()
          ..exerciseIndex = exerciseIndex
          ..setNumber = setNumber
          ..weightKg = input.weightKg
          ..weightUnit = input.weightUnit
          ..reps = input.reps
          ..isCompleted = state.completedSets.contains(setId),
      );
    }

    drafts.sort((a, b) {
      final exerciseCompare = a.exerciseIndex.compareTo(b.exerciseIndex);
      if (exerciseCompare != 0) return exerciseCompare;
      return a.setNumber.compareTo(b.setNumber);
    });
    return drafts;
  }

  Set<String> _completedSetsFromDraft(ActiveWorkoutDraft? draft) {
    if (draft == null) return const <String>{};
    return draft.sets
        .where((set) => set.isCompleted)
        .map(
          (set) => _setId(
            exerciseIndex: set.exerciseIndex,
            setNumber: set.setNumber,
          ),
        )
        .toSet();
  }

  Map<String, ActiveSetInput> _setInputsFromDraft(ActiveWorkoutDraft? draft) {
    if (draft == null) return const <String, ActiveSetInput>{};
    return {
      for (final set in draft.sets)
        _setId(exerciseIndex: set.exerciseIndex, setNumber: set.setNumber):
            ActiveSetInput(
              weightKg: set.weightKg,
              weightUnit: set.weightUnit,
              reps: set.reps,
            ),
    };
  }

  CardioInput _cardioInputFromDraft(ActiveWorkoutDraft? draft) {
    if (draft == null) return const CardioInput();
    return CardioInput(
      durationMinutes: draft.cardioDurationMinutes,
      distanceKm: draft.cardioDistanceKm,
      calories: draft.cardioCalories,
      notes: draft.cardioNotes,
    );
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

  Future<void> loadSessionForEdit(WorkoutSessionLog session) async {
    emit(state.copyWith(status: ActiveWorkoutStatus.loading));
    try {
      final routineName = session.executedRoutineName;
      final exercises = await _repository.getRoutineExercises(routineName);
      final exerciseSetCounts = await _repository.getRoutineExerciseSetCounts(routineName);
      final exerciseSetsToFailure = await _repository.getRoutineExerciseSetsToFailure(routineName);

      final completedSets = <String>{};
      final setInputs = <String, ActiveSetInput>{};
      CardioInput cardioInput = const CardioInput();

      for (var exerciseIndex = 0; exerciseIndex < session.exercises.length; exerciseIndex++) {
        final exerciseLog = session.exercises[exerciseIndex];
        
        if (exerciseLog.targetMuscleGroup == 'Cardio') {
          cardioInput = CardioInput(
            durationMinutes: exerciseLog.durationMinutes,
            distanceKm: exerciseLog.distanceKm,
            calories: exerciseLog.calories,
            notes: exerciseLog.notes,
          );
          continue;
        }

        for (final setLog in exerciseLog.sets) {
          final setId = _setId(exerciseIndex: exerciseIndex, setNumber: setLog.setNumber);
          setInputs[setId] = ActiveSetInput(
            weightKg: setLog.weightKg,
            weightUnit: setLog.weightUnit,
            reps: setLog.reps,
          );
          if (setLog.isCompleted) {
            completedSets.add(setId);
          }
        }
      }

      final previousStats = <String, String>{};
      final exerciseHistory = <String, List<String>>{};

      for (final exercise in exercises) {
        var historyEntries = await _repository.getExerciseHistory(exercise.name);
        if (historyEntries.isEmpty && exercise.englishName.isNotEmpty) {
          historyEntries = await _repository.getExerciseHistory(exercise.englishName);
        }
        previousStats[exercise.name] = _formatPreviousStat(historyEntries);
        exerciseHistory[exercise.name] = historyEntries.take(8).map(_formatHistoryEntry).toList();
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
          completedSets: completedSets,
          setInputs: setInputs,
          cardioInput: cardioInput,
          editingSessionId: session.id,
          backdateTimestamp: session.timestamp,
        ),
      );
    } catch (error) {
      emit(
        state.copyWith(
          status: ActiveWorkoutStatus.failure,
          errorMessage: error.toString(),
        ),
      );
    }
  }
}
