import '../datasource/workout_local_datasource.dart';
import '../model/workout_schema.dart';
import '../../../home/data/repository/home_repository.dart';

class WorkoutRepository {
  final WorkoutLocalDataSource _localDataSource;
  final HomeRepository _homeRepository;

  WorkoutRepository(this._localDataSource, this._homeRepository);

  Future<void> seedInitialRoutines() => _localDataSource.seedInitialRoutines();

  Future<String> getNextRoutineName() => _localDataSource.getNextRoutineName();

  bool get allowMultipleSessionsToday =>
      _homeRepository.getAllowMultipleSessionsToday();

  Future<bool> hasSessionToday() async {
    if (allowMultipleSessionsToday) return false;
    return _localDataSource.hasSessionToday();
  }

  Future<WorkoutSessionLog?> getLastSession() =>
      _localDataSource.getLastSession();

  Future<void> saveCompletedRoutine({
    required String routineName,
    required List<ExerciseLog> exercises,
    DateTime? timestamp,
    int? sessionId,
  }) async {
    return _localDataSource.saveCompletedRoutine(
      routineName: routineName,
      exercises: exercises,
      allowMultipleSessionsToday: allowMultipleSessionsToday,
      timestamp: timestamp,
      sessionId: sessionId,
    );
  }

  Future<void> saveRestDay() {
    return _localDataSource.saveRestDay(
      allowMultipleSessionsToday: allowMultipleSessionsToday,
    );
  }

  Future<bool> deleteTodayRestDay() => _localDataSource.deleteTodayRestDay();

  Future<List<ExerciseDefinition>> getRoutineExercises(String routineName) {
    return _localDataSource.getRoutineExercises(routineName);
  }

  Future<List<WorkoutSessionLog>> getWorkoutSessions() {
    return _localDataSource.getWorkoutSessions();
  }

  Future<ActiveWorkoutDraft?> getActiveWorkoutDraft(String routineName) {
    return _localDataSource.getActiveWorkoutDraft(routineName);
  }

  Future<void> saveActiveWorkoutDraft(ActiveWorkoutDraft draft) {
    return _localDataSource.saveActiveWorkoutDraft(draft);
  }

  Future<void> clearActiveWorkoutDraft(String routineName) {
    return _localDataSource.clearActiveWorkoutDraft(routineName);
  }

  Future<List<ExerciseLogHistoryEntry>> getExerciseHistory(
    String exerciseName,
  ) {
    return _localDataSource.getExerciseHistory(exerciseName);
  }

  Future<List<int>> getRoutineExerciseSetCounts(String routineName) {
    return _localDataSource.getRoutineExerciseSetCounts(routineName);
  }

  Future<List<bool>> getRoutineExerciseSetsToFailure(String routineName) {
    return _localDataSource.getRoutineExerciseSetsToFailure(routineName);
  }
}
