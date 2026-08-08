import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gym_cycle/modules/gym/features/home/data/datasource/home_local_datasource.dart';
import 'package:gym_cycle/modules/gym/features/home/data/repository/home_repository.dart';
import 'package:gym_cycle/modules/gym/features/home/presentation/controller/home_cubit/home_cubit.dart';
import 'package:gym_cycle/modules/gym/features/home/presentation/view/screens/home_screen.dart';
import 'package:gym_cycle/modules/gym/features/workout/data/datasource/workout_local_datasource.dart';
import 'package:gym_cycle/modules/gym/features/workout/data/model/workout_schema.dart';
import 'package:gym_cycle/modules/gym/features/workout/data/repository/workout_repository.dart';
import 'package:gym_cycle/core/data/database/isar_database_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  testWidgets('renders home screen scaffold', (WidgetTester tester) async {
    SharedPreferences.setMockInitialValues({'user_name': 'حاتم'});
    final preferences = await SharedPreferences.getInstance();
    final repository = HomeRepository(HomeLocalDataSource(preferences));
    final workoutRepository = _FakeWorkoutRepository(repository);

    await tester.pumpWidget(
      MaterialApp(
        home: BlocProvider(
          create: (_) => HomeCubit(repository, workoutRepository)..loadUser(),
          child: const HomeScreen(),
        ),
      ),
    );

    expect(find.text('app_name'), findsOneWidget);
    expect(find.text('start_workout'), findsOneWidget);
  });
}

class _FakeWorkoutRepository extends WorkoutRepository {
  _FakeWorkoutRepository(HomeRepository homeRepository)
    : super(WorkoutLocalDataSource(IsarDatabaseService()), homeRepository);

  @override
  Future<String> getNextRoutineName() async => 'Push Day';

  @override
  Future<bool> hasSessionToday() async => false;

  @override
  Future<WorkoutSessionLog?> getLastSession() async => null;

  @override
  Future<List<ExerciseDefinition>> getRoutineExercises(
    String routineName,
  ) async {
    return [];
  }

  @override
  Future<void> saveCompletedRoutine({
    required String routineName,
    required List<ExerciseLog> exercises,
    DateTime? timestamp,
    int? sessionId,
  }) async {}

  @override
  Future<void> saveRestDay() async {}

  @override
  Future<List<WorkoutSessionLog>> getWorkoutSessions() async => [];

  @override
  Future<List<ExerciseLogHistoryEntry>> getExerciseHistory(
    String exerciseName,
  ) async {
    return [];
  }

  @override
  Future<void> seedInitialRoutines() async {}
}
