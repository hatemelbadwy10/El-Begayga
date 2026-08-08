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

    final today = DateTime.now().subtract(const Duration(hours: 3));
    final logicalStartOfToday = DateTime(today.year, today.month, today.day);

    final lastSessionLogical = lastSession.timestamp.subtract(const Duration(hours: 3));
    final logicalStartOfLastSession = DateTime(lastSessionLogical.year, lastSessionLogical.month, lastSessionLogical.day);

    final daysAbsent = logicalStartOfToday.difference(logicalStartOfLastSession).inDays;
    if (daysAbsent >= 3) return routineCycle.first;

    final nextIndex = (lastSession.cycleIndex + 1) % routineCycle.length;
    return routineCycle[nextIndex];
  }

  Future<bool> hasSessionToday() async {
    final today = DateTime.now().subtract(const Duration(hours: 3));
    final logicalStartOfDay = DateTime(today.year, today.month, today.day);
    final actualStartOfDay = logicalStartOfDay.add(const Duration(hours: 3));
    final actualStartOfTomorrow = actualStartOfDay.add(const Duration(days: 1));
    final session = await _isar.workoutSessionLogs
        .filter()
        .timestampBetween(actualStartOfDay, actualStartOfTomorrow, includeUpper: false)
        .findFirst();
    return session != null;
  }

  Future<WorkoutSessionLog?> getLastSession() {
    return _isar.workoutSessionLogs.where().sortByTimestampDesc().findFirst();
  }

  Future<void> saveCompletedRoutine({
    required String routineName,
    required List<ExerciseLog> exercises,
    required bool allowMultipleSessionsToday,
    DateTime? timestamp,
    int? sessionId,
  }) async {
    if (!allowMultipleSessionsToday && await hasSessionToday()) {
      // If we are backdating or editing, don't throw this error unless we actually check the specific day.
      if (timestamp == null && sessionId == null) {
        throw StateError('You already logged today. Start again tomorrow.');
      }
    }

    final routine = await _isar.routineTemplates
        .filter()
        .routineNameEqualTo(routineName, caseSensitive: false)
        .findFirst();

    final session = WorkoutSessionLog()
      ..id = sessionId ?? Isar.autoIncrement
      ..timestamp = timestamp ?? DateTime.now()
      ..executedRoutineName = routineName
      ..cycleIndex = routine?.cycleIndex ?? 0
      ..exercises = exercises;

    await _isar.writeTxn(() async {
      await _isar.workoutSessionLogs.put(session);
      final draft = await getActiveWorkoutDraft(routineName);
      if (draft != null) {
        await _isar.activeWorkoutDrafts.delete(draft.id);
      }
    });
  }

  Future<void> saveRestDay({required bool allowMultipleSessionsToday}) async {
    if (!allowMultipleSessionsToday && await hasSessionToday()) {
      throw StateError('You already logged today. Start again tomorrow.');
    }

    final session = WorkoutSessionLog()
      ..timestamp = DateTime.now()
      ..executedRoutineName = 'Rest Day'
      ..cycleIndex = -1
      ..exercises = [];

    await _isar.writeTxn(() => _isar.workoutSessionLogs.put(session));
  }

  Future<bool> deleteTodayRestDay() async {
    final today = DateTime.now().subtract(const Duration(hours: 3));
    final logicalStartOfDay = DateTime(today.year, today.month, today.day);
    final actualStartOfDay = logicalStartOfDay.add(const Duration(hours: 3));
    final actualStartOfTomorrow = actualStartOfDay.add(const Duration(days: 1));
    final restSession = await _isar.workoutSessionLogs
        .filter()
        .timestampBetween(actualStartOfDay, actualStartOfTomorrow, includeUpper: false)
        .executedRoutineNameEqualTo('Rest Day', caseSensitive: false)
        .sortByTimestampDesc()
        .findFirst();

    if (restSession == null) return false;
    return _isar.writeTxn(
      () => _isar.workoutSessionLogs.delete(restSession.id),
    );
  }

  Future<List<WorkoutSessionLog>> getWorkoutSessions() {
    return _isar.workoutSessionLogs.where().sortByTimestampDesc().findAll();
  }

  Future<ActiveWorkoutDraft?> getActiveWorkoutDraft(String routineName) {
    return _isar.activeWorkoutDrafts
        .filter()
        .routineNameEqualTo(routineName, caseSensitive: false)
        .findFirst();
  }

  Future<void> saveActiveWorkoutDraft(ActiveWorkoutDraft draft) async {
    final existingDraft = await getActiveWorkoutDraft(draft.routineName);
    draft
      ..id = existingDraft?.id ?? draft.id
      ..updatedAt = DateTime.now();

    await _isar.writeTxn(() => _isar.activeWorkoutDrafts.put(draft));
  }

  Future<void> clearActiveWorkoutDraft(String routineName) async {
    final draft = await getActiveWorkoutDraft(routineName);
    if (draft == null) return;
    await _isar.writeTxn(() => _isar.activeWorkoutDrafts.delete(draft.id));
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
      final existingExercise = await _findSeedExercise(seed);

      if (existingExercise != null) {
        final conflictingArabicExercise = await _isar.exerciseDefinitions
            .filter()
            .nameEqualTo(seed.name, caseSensitive: false)
            .findFirst();
        if (conflictingArabicExercise != null &&
            conflictingArabicExercise.id != existingExercise.id) {
          conflictingArabicExercise.englishName = seed.englishName;
          conflictingArabicExercise.targetMuscleGroup = seed.targetMuscleGroup;
          await _isar.exerciseDefinitions.put(conflictingArabicExercise);
          exerciseIds.add(conflictingArabicExercise.id);
          continue;
        }

        existingExercise.name = seed.name;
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

  Future<ExerciseDefinition?> _findSeedExercise(_SeedExercise seed) async {
    final arabicExercise = await _isar.exerciseDefinitions
        .filter()
        .nameEqualTo(seed.name, caseSensitive: false)
        .findFirst();
    if (arabicExercise != null) return arabicExercise;

    final englishNameExercise = await _isar.exerciseDefinitions
        .filter()
        .nameEqualTo(seed.englishName, caseSensitive: false)
        .findFirst();
    if (englishNameExercise != null) return englishNameExercise;

    final exercises = await _isar.exerciseDefinitions.where().findAll();
    for (final exercise in exercises) {
      final name = exercise.name.toLowerCase();
      final englishName = exercise.englishName.toLowerCase();
      final aliases = seed.aliases.map((alias) => alias.toLowerCase());
      if (englishName == seed.englishName.toLowerCase() ||
          aliases.contains(name)) {
        return exercise;
      }
    }
    return null;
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
  final List<String> aliases;

  const _SeedExercise(
    this.name,
    this.englishName,
    this.targetMuscleGroup, [
    this.aliases = const [],
  ]);
}

const List<_SeedExercise> _pushDayExercises = [
  _SeedExercise('Incline Bench Press', 'Incline Bench Press', 'Chest', [
    'بنش مائل',
  ]),
  _SeedExercise(
    'Machine Flat Bench Press',
    'Machine Flat Bench Press',
    'Chest',
    ['بنش مسطح جهاز'],
  ),
  _SeedExercise('Butterfly', 'Butterfly', 'Chest', ['تفتيح صدر جهاز']),
  _SeedExercise('Cable Lateral Raise', 'Cable Lateral Raise', 'Shoulders', [
    'رفرفة جانبي بالكابل',
  ]),
  _SeedExercise(
    'Shoulder Press Machine',
    'Shoulder Press Machine',
    'Shoulders',
    ['ضغط كتف جهاز'],
  ),
  _SeedExercise('Triceps Pushdown', 'Triceps Pushdown', 'Triceps', [
    'ترايسبس ضغط بالكابل',
  ]),
  _SeedExercise(
    'Overhead Cable Triceps Extension',
    'Overhead Cable Triceps Extension',
    'Triceps',
    ['ترايسبس فوق الرأس بالكابل'],
  ),
];

const List<_SeedExercise> _pullDayExercises = [
  _SeedExercise('Wide Grip Lat Pulldown', 'Wide Grip Lat Pulldown', 'Back', [
    'سحب عالي قبضة واسعة',
  ]),
  _SeedExercise('T-Bar Row', 'T-Bar Row', 'Back', ['سحب تي بار']),
  _SeedExercise('Seated Cable Row', 'Seated Cable Row', 'Back', [
    'سحب أرضي بالكابل',
  ]),
  _SeedExercise('Cable Rear Delt Fly', 'Cable Rear Delt Fly', 'Rear Delts', [
    'تفتيح كتف خلفي بالكابل',
  ]),
  _SeedExercise('Cable Biceps Curl', 'Cable Biceps Curl', 'Biceps', [
    'بايسبس كابل',
  ]),
  _SeedExercise('Hammer Curl', 'Hammer Curl', 'Biceps', ['هامر كيرل']),
];

const List<_SeedExercise> _legsDayExercises = [
  _SeedExercise('Leg Extension', 'Leg Extension', 'Quads', ['فرد رجل']),
  _SeedExercise('Leg Curl', 'Leg Curl', 'Hamstrings', ['ثني رجل']),
  _SeedExercise('Hack Squat', 'Hack Squat', 'Quads', ['هاك سكوات']),
  _SeedExercise('Calf Raise', 'Calf Raise', 'Calves', ['سمانة']),
  _SeedExercise('Hip Adduction Machine', 'Hip Adduction Machine', 'Adductors', [
    'ضم رجل',
  ]),
];

const List<_SeedExercise> _upperDayExercises = [
  _SeedExercise('Incline Bench Press', 'Incline Bench Press', 'Chest', [
    'بنش مائل',
  ]),
  _SeedExercise(
    'Smith Machine Flat Bench Press',
    'Smith Machine Flat Bench Press',
    'Chest',
    ['بنش مسطح سميث'],
  ),
  _SeedExercise('Lat Pulldown', 'Lat Pulldown', 'Back', ['سحب عالي']),
  _SeedExercise('T-Bar Row', 'T-Bar Row', 'Back', ['سحب تي بار']),
  _SeedExercise(
    'Dumbbell Lateral Raise',
    'Dumbbell Lateral Raise',
    'Shoulders',
    ['رفرفة جانبي دمبل'],
  ),
  _SeedExercise('Shoulder Press', 'Shoulder Press', 'Shoulders', ['ضغط كتف']),
  _SeedExercise('Triceps Pushdown', 'Triceps Pushdown', 'Triceps', [
    'ترايسبس ضغط بالكابل',
  ]),
  _SeedExercise('Biceps Curl', 'Biceps Curl', 'Biceps', ['بايسبس كيرل']),
];

const List<_SeedExercise> _cardioDayExercises = [
  _SeedExercise('Cardio Session', 'Cardio Session', 'Cardio', ['جلسة كارديو']),
];

const Map<String, List<_SeedExercise>> _seedExercisesByRoutine = {
  'Push Day': _pushDayExercises,
  'Pull Day': _pullDayExercises,
  'Legs Day': _legsDayExercises,
  'Upper Day': _upperDayExercises,
  'Cardio Day': _cardioDayExercises,
};
