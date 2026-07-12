import 'package:isar/isar.dart';

import '../../../../../../core/data/database/isar_database_service.dart';
import '../model/workout_schema.dart';

class WorkoutLocalDataSource {
  static const List<String> routineCycle = [
    'Push Day',
    'Pull Day',
    'Legs Day',
    'Upper Day',
  ];

  static const List<String> _seedRoutineNames = [...routineCycle, 'Cardio Day'];

  final IsarDatabaseService _databaseService;

  WorkoutLocalDataSource(this._databaseService);

  Isar get _isar => _databaseService.instance;

  Future<void> seedInitialRoutines() async {
    await _isar.writeTxn(() async {
      for (final routineName in _seedRoutineNames) {
        final cycleIndex = routineCycle.indexOf(routineName);
        final existingRoutine = await _isar.routineTemplates
            .filter()
            .routineNameEqualTo(routineName, caseSensitive: false)
            .findFirst();

        final seedExercises = _seedExercisesByRoutine[routineName] ?? const [];
        final exerciseIds = await _getOrCreateExerciseIds(seedExercises);
        final setCount = routineName == 'Upper Day'
            ? 2
            : routineName == 'Cardio Day'
            ? 1
            : 3;
        final isToFailure = routineName == 'Pull Day';

        final routine = existingRoutine ?? RoutineTemplate();
        routine
          ..routineName = routineName
          ..cycleIndex = cycleIndex == -1 ? 99 : cycleIndex
          ..exerciseIds = exerciseIds
          ..exerciseSetCounts = List<int>.filled(exerciseIds.length, setCount)
          ..exerciseSetsToFailure = List<bool>.filled(
            exerciseIds.length,
            isToFailure,
          );

        await _isar.routineTemplates.put(routine);
      }
    });
  }

  Future<String> getNextRoutineName() async {
    final lastSession = await _latestCycleSession();

    if (lastSession == null) return routineCycle.first;

    final daysAbsent = DateTime.now().difference(lastSession.timestamp).inDays;
    if (daysAbsent >= 3) return routineCycle.first;

    final nextIndex = (lastSession.cycleIndex + 1) % routineCycle.length;
    return routineCycle[nextIndex];
  }

  Future<bool> hasSessionToday() async {
    final today = DateTime.now();
    final startOfDay = DateTime(today.year, today.month, today.day);
    final startOfTomorrow = startOfDay.add(const Duration(days: 1));
    final session = await _isar.workoutSessionLogs
        .filter()
        .timestampBetween(startOfDay, startOfTomorrow, includeUpper: false)
        .findFirst();
    return session != null;
  }

  Future<WorkoutSessionLog?> getLastSession() {
    return _isar.workoutSessionLogs.where().sortByTimestampDesc().findFirst();
  }

  Future<void> saveCompletedRoutine({
    required String routineName,
    required List<ExerciseLog> exercises,
  }) async {
    if (await hasSessionToday()) {
      throw StateError('You already logged today. Start again tomorrow.');
    }

    final routine = await _isar.routineTemplates
        .filter()
        .routineNameEqualTo(routineName, caseSensitive: false)
        .findFirst();

    final session = WorkoutSessionLog()
      ..timestamp = DateTime.now()
      ..executedRoutineName = routineName
      ..cycleIndex = routine?.cycleIndex ?? 0
      ..exercises = exercises;

    await _isar.writeTxn(() => _isar.workoutSessionLogs.put(session));
  }

  Future<void> saveRestDay() async {
    if (await hasSessionToday()) {
      throw StateError('You already logged today. Start again tomorrow.');
    }

    final session = WorkoutSessionLog()
      ..timestamp = DateTime.now()
      ..executedRoutineName = 'Rest Day'
      ..cycleIndex = -1
      ..exercises = [];

    await _isar.writeTxn(() => _isar.workoutSessionLogs.put(session));
  }

  Future<List<WorkoutSessionLog>> getWorkoutSessions() {
    return _isar.workoutSessionLogs.where().sortByTimestampDesc().findAll();
  }

  Future<List<ExerciseLogHistoryEntry>> getExerciseHistory(
    String exerciseName,
  ) async {
    final sessions = await getWorkoutSessions();
    final entries = <ExerciseLogHistoryEntry>[];

    for (final session in sessions) {
      for (final exercise in session.exercises) {
        final normalizedName = exerciseName.toLowerCase();
        if (exercise.exerciseName.toLowerCase() == normalizedName ||
            exercise.englishName.toLowerCase() == normalizedName) {
          entries.add(
            ExerciseLogHistoryEntry(session: session, exercise: exercise),
          );
        }
      }
    }

    return entries;
  }

  Future<List<ExerciseDefinition>> getRoutineExercises(
    String routineName,
  ) async {
    final routine = await _isar.routineTemplates
        .filter()
        .routineNameEqualTo(routineName, caseSensitive: false)
        .findFirst();

    if (routine == null) return [];

    final exercises = <ExerciseDefinition>[];
    for (final exerciseId in routine.exerciseIds) {
      final exercise = await _isar.exerciseDefinitions.get(exerciseId);
      if (exercise != null) {
        exercises.add(exercise);
      }
    }
    return exercises;
  }

  Future<List<int>> getRoutineExerciseSetCounts(String routineName) async {
    final routine = await _isar.routineTemplates
        .filter()
        .routineNameEqualTo(routineName, caseSensitive: false)
        .findFirst();

    if (routine == null) return [];
    if (routine.exerciseSetCounts.length == routine.exerciseIds.length) {
      return routine.exerciseSetCounts;
    }

    return List<int>.filled(routine.exerciseIds.length, 3);
  }

  Future<List<bool>> getRoutineExerciseSetsToFailure(String routineName) async {
    final routine = await _isar.routineTemplates
        .filter()
        .routineNameEqualTo(routineName, caseSensitive: false)
        .findFirst();

    if (routine == null) return [];
    if (routine.exerciseSetsToFailure.length == routine.exerciseIds.length) {
      return routine.exerciseSetsToFailure;
    }

    return List<bool>.filled(routine.exerciseIds.length, false);
  }

  Future<List<int>> _getOrCreateExerciseIds(List<_SeedExercise> seeds) async {
    final exerciseIds = <int>[];

    for (final seed in seeds) {
      final existingExercise = await _isar.exerciseDefinitions
          .filter()
          .nameEqualTo(seed.name, caseSensitive: false)
          .findFirst();

      if (existingExercise != null) {
        existingExercise.englishName = seed.englishName;
        existingExercise.targetMuscleGroup = seed.targetMuscleGroup;
        await _isar.exerciseDefinitions.put(existingExercise);
        exerciseIds.add(existingExercise.id);
        continue;
      }

      final exercise = ExerciseDefinition()
        ..name = seed.name
        ..englishName = seed.englishName
        ..targetMuscleGroup = seed.targetMuscleGroup;

      exerciseIds.add(await _isar.exerciseDefinitions.put(exercise));
    }

    return exerciseIds;
  }

  Future<WorkoutSessionLog?> _latestCycleSession() {
    return _isar.workoutSessionLogs
        .filter()
        .cycleIndexGreaterThan(-1)
        .sortByTimestampDesc()
        .findFirst();
  }
}

class ExerciseLogHistoryEntry {
  final WorkoutSessionLog session;
  final ExerciseLog exercise;

  const ExerciseLogHistoryEntry({
    required this.session,
    required this.exercise,
  });
}

class _SeedExercise {
  final String name;
  final String englishName;
  final String targetMuscleGroup;

  const _SeedExercise(this.name, this.englishName, this.targetMuscleGroup);
}

const List<_SeedExercise> _pushDayExercises = [
  _SeedExercise('بنش مائل', 'Incline Bench Press', 'Chest'),
  _SeedExercise('بنش مسطح جهاز', 'Machine Flat Bench Press', 'Chest'),
  _SeedExercise('تفتيح صدر جهاز', 'Butterfly', 'Chest'),
  _SeedExercise('رفرفة جانبي بالكابل', 'Cable Lateral Raise', 'Shoulders'),
  _SeedExercise('ضغط كتف جهاز', 'Shoulder Press Machine', 'Shoulders'),
  _SeedExercise('ترايسبس ضغط بالكابل', 'Triceps Pushdown', 'Triceps'),
  _SeedExercise(
    'ترايسبس فوق الرأس بالكابل',
    'Overhead Cable Triceps Extension',
    'Triceps',
  ),
];

const List<_SeedExercise> _pullDayExercises = [
  _SeedExercise('سحب عالي قبضة واسعة', 'Wide Grip Lat Pulldown', 'Back'),
  _SeedExercise('سحب تي بار', 'T-Bar Row', 'Back'),
  _SeedExercise('سحب أرضي بالكابل', 'Seated Cable Row', 'Back'),
  _SeedExercise('تفتيح كتف خلفي بالكابل', 'Cable Rear Delt Fly', 'Rear Delts'),
  _SeedExercise('بايسبس كابل', 'Cable Biceps Curl', 'Biceps'),
  _SeedExercise('هامر كيرل', 'Hammer Curl', 'Biceps'),
];

const List<_SeedExercise> _legsDayExercises = [
  _SeedExercise('فرد رجل', 'Leg Extension', 'Quads'),
  _SeedExercise('ثني رجل', 'Leg Curl', 'Hamstrings'),
  _SeedExercise('هاك سكوات', 'Hack Squat', 'Quads'),
  _SeedExercise('سمانة', 'Calf Raise', 'Calves'),
  _SeedExercise('ضم رجل', 'Hip Adduction Machine', 'Adductors'),
];

const List<_SeedExercise> _upperDayExercises = [
  _SeedExercise('بنش مائل', 'Incline Bench Press', 'Chest'),
  _SeedExercise('بنش مسطح سميث', 'Smith Machine Flat Bench Press', 'Chest'),
  _SeedExercise('سحب عالي', 'Lat Pulldown', 'Back'),
  _SeedExercise('سحب تي بار', 'T-Bar Row', 'Back'),
  _SeedExercise('رفرفة جانبي دمبل', 'Dumbbell Lateral Raise', 'Shoulders'),
  _SeedExercise('ضغط كتف', 'Shoulder Press', 'Shoulders'),
  _SeedExercise('ترايسبس ضغط بالكابل', 'Triceps Pushdown', 'Triceps'),
  _SeedExercise('بايسبس كيرل', 'Biceps Curl', 'Biceps'),
];

const List<_SeedExercise> _cardioDayExercises = [
  _SeedExercise('جلسة كارديو', 'Cardio Session', 'Cardio'),
];

const Map<String, List<_SeedExercise>> _seedExercisesByRoutine = {
  'Push Day': _pushDayExercises,
  'Pull Day': _pullDayExercises,
  'Legs Day': _legsDayExercises,
  'Upper Day': _upperDayExercises,
  'Cardio Day': _cardioDayExercises,
};
