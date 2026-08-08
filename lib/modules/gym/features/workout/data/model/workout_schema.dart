import 'package:isar/isar.dart';

part 'workout_schema.g.dart';

@collection
class ExerciseDefinition {
  Id id = Isar.autoIncrement;

  @Index(unique: true, caseSensitive: false)
  late String name;

  String englishName = '';

  late String targetMuscleGroup;
}

@collection
class RoutineTemplate {
  Id id = Isar.autoIncrement;

  @Index(unique: true, caseSensitive: false)
  late String routineName;

  late int cycleIndex;

  late List<int> exerciseIds;

  List<int> exerciseSetCounts = [];

  List<bool> exerciseSetsToFailure = [];
}

@collection
class WorkoutSessionLog {
  Id id = Isar.autoIncrement;

  late DateTime timestamp;

  late String executedRoutineName;

  late int cycleIndex;

  List<ExerciseLog> exercises = [];
}

@collection
class ActiveWorkoutDraft {
  Id id = Isar.autoIncrement;

  @Index(unique: true, caseSensitive: false)
  late String routineName;

  late DateTime updatedAt;

  List<ActiveWorkoutSetDraft> sets = [];

  int? cardioDurationMinutes;

  double? cardioDistanceKm;

  int? cardioCalories;

  String cardioNotes = '';

  int? editingSessionId;
}

@embedded
class ExerciseLog {
  String exerciseName = '';

  String englishName = '';

  String targetMuscleGroup = '';

  int? durationMinutes;

  double? distanceKm;

  int? calories;

  String notes = '';

  List<WorkoutSetLog> sets = [];
}

@embedded
class ActiveWorkoutSetDraft {
  int exerciseIndex = 0;

  int setNumber = 0;

  double? weightKg;

  String weightUnit = 'kg';

  int? reps;

  bool isCompleted = false;
}

@embedded
class WorkoutSetLog {
  int setNumber = 0;

  double? weightKg;

  String weightUnit = 'kg';

  int? reps;

  bool isCompleted = false;
}
