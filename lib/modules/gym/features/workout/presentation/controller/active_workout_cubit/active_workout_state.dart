part of 'active_workout_cubit.dart';

enum ActiveWorkoutStatus { initial, loading, ready, failure }

class ActiveWorkoutState extends Equatable {
  final ActiveWorkoutStatus status;
  final String routineName;
  final List<ExerciseDefinition> exercises;
  final List<int> exerciseSetCounts;
  final List<bool> exerciseSetsToFailure;
  final Set<String> completedSets;
  final Map<String, ActiveSetInput> setInputs;
  final Map<String, String> previousStats;
  final Map<String, List<String>> exerciseHistory;
  final CardioInput cardioInput;
  final String errorMessage;
  final DateTime? backdateTimestamp;
  final int? editingSessionId;

  const ActiveWorkoutState({
    this.status = ActiveWorkoutStatus.initial,
    this.routineName = 'Push Day',
    this.exercises = const [],
    this.exerciseSetCounts = const [],
    this.exerciseSetsToFailure = const [],
    this.completedSets = const <String>{},
    this.setInputs = const <String, ActiveSetInput>{},
    this.previousStats = const <String, String>{},
    this.exerciseHistory = const <String, List<String>>{},
    this.cardioInput = const CardioInput(),
    this.errorMessage = '',
    this.backdateTimestamp,
    this.editingSessionId,
  });

  ActiveWorkoutState copyWith({
    ActiveWorkoutStatus? status,
    String? routineName,
    List<ExerciseDefinition>? exercises,
    List<int>? exerciseSetCounts,
    List<bool>? exerciseSetsToFailure,
    Set<String>? completedSets,
    Map<String, ActiveSetInput>? setInputs,
    Map<String, String>? previousStats,
    Map<String, List<String>>? exerciseHistory,
    CardioInput? cardioInput,
    String? errorMessage,
    DateTime? backdateTimestamp,
    int? editingSessionId,
  }) {
    return ActiveWorkoutState(
      status: status ?? this.status,
      routineName: routineName ?? this.routineName,
      exercises: exercises ?? this.exercises,
      exerciseSetCounts: exerciseSetCounts ?? this.exerciseSetCounts,
      exerciseSetsToFailure:
          exerciseSetsToFailure ?? this.exerciseSetsToFailure,
      completedSets: completedSets ?? this.completedSets,
      setInputs: setInputs ?? this.setInputs,
      previousStats: previousStats ?? this.previousStats,
      exerciseHistory: exerciseHistory ?? this.exerciseHistory,
      cardioInput: cardioInput ?? this.cardioInput,
      errorMessage: errorMessage ?? this.errorMessage,
      backdateTimestamp: backdateTimestamp ?? this.backdateTimestamp,
      editingSessionId: editingSessionId ?? this.editingSessionId,
    );
  }

  bool get isCardioDay => routineName == 'Cardio Day';

  bool isSetCompleted({required int exerciseIndex, required int setNumber}) {
    return completedSets.contains('$exerciseIndex-$setNumber');
  }

  ActiveSetInput setInput({
    required int exerciseIndex,
    required int setNumber,
  }) {
    return setInputs['$exerciseIndex-$setNumber'] ?? const ActiveSetInput();
  }

  int plannedSetCount(int exerciseIndex) {
    if (exerciseIndex < exerciseSetCounts.length) {
      return exerciseSetCounts[exerciseIndex];
    }
    return 3;
  }

  bool isToFailureExercise(int exerciseIndex) {
    if (exerciseIndex < exerciseSetsToFailure.length) {
      return exerciseSetsToFailure[exerciseIndex];
    }
    return false;
  }

  String previousStatFor(String exerciseName) {
    return previousStats[exerciseName] ?? 'Last: -- kg x -- reps';
  }

  List<String> historyFor(String exerciseName) {
    return exerciseHistory[exerciseName] ?? const [];
  }

  @override
  List<Object?> get props => [
    status,
    routineName,
    exercises,
    exerciseSetCounts,
    exerciseSetsToFailure,
    completedSets,
    setInputs,
    previousStats,
    exerciseHistory,
    cardioInput,
    errorMessage,
    backdateTimestamp,
    editingSessionId,
  ];
}

class ActiveSetInput extends Equatable {
  final double? weightKg;
  final String weightUnit;
  final int? reps;

  const ActiveSetInput({
    this.weightKg,
    this.weightUnit = 'kg',
    this.reps,
  });

  ActiveSetInput copyWith({
    double? weightKg,
    bool clearWeightKg = false,
    String? weightUnit,
    int? reps,
    bool clearReps = false,
  }) {
    return ActiveSetInput(
      weightKg: clearWeightKg ? null : weightKg ?? this.weightKg,
      weightUnit: weightUnit ?? this.weightUnit,
      reps: clearReps ? null : reps ?? this.reps,
    );
  }

  @override
  List<Object?> get props => [weightKg, weightUnit, reps];
}

class CardioInput extends Equatable {
  final int? durationMinutes;
  final double? distanceKm;
  final int? calories;
  final String notes;

  const CardioInput({
    this.durationMinutes,
    this.distanceKm,
    this.calories,
    this.notes = '',
  });

  CardioInput copyWith({
    int? durationMinutes,
    bool clearDurationMinutes = false,
    double? distanceKm,
    bool clearDistanceKm = false,
    int? calories,
    bool clearCalories = false,
    String? notes,
  }) {
    return CardioInput(
      durationMinutes: clearDurationMinutes
          ? null
          : durationMinutes ?? this.durationMinutes,
      distanceKm: clearDistanceKm ? null : distanceKm ?? this.distanceKm,
      calories: clearCalories ? null : calories ?? this.calories,
      notes: notes ?? this.notes,
    );
  }

  @override
  List<Object?> get props => [durationMinutes, distanceKm, calories, notes];
}
