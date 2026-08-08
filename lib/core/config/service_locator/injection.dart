import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../data/database/isar_database_service.dart';
import '../../notifications/local_notification_service.dart';
import '../../../modules/gym/features/home/data/datasource/home_local_datasource.dart';
import '../../../modules/gym/features/home/data/repository/home_repository.dart';
import '../../../modules/gym/features/home/presentation/controller/home_cubit/home_cubit.dart';
import '../../../modules/gym/features/workout/data/datasource/workout_local_datasource.dart';
import '../../../modules/gym/features/workout/data/repository/workout_repository.dart';
import '../../../modules/gym/features/workout/presentation/controller/active_workout_cubit/active_workout_cubit.dart';

final GetIt sl = GetIt.instance;

Future<void> configureDependencies() async {
  final sharedPreferences = await SharedPreferences.getInstance();

  sl.registerLazySingleton<SharedPreferences>(() => sharedPreferences);
  sl.registerLazySingleton<IsarDatabaseService>(IsarDatabaseService.new);
  await sl<IsarDatabaseService>().initialize();

  sl.registerLazySingleton<HomeLocalDataSource>(
    () => HomeLocalDataSource(sl<SharedPreferences>()),
  );
  sl.registerLazySingleton<HomeRepository>(
    () => HomeRepository(sl<HomeLocalDataSource>()),
  );
  sl.registerLazySingleton<WorkoutLocalDataSource>(
    () => WorkoutLocalDataSource(sl<IsarDatabaseService>()),
  );
  sl.registerLazySingleton<WorkoutRepository>(
    () => WorkoutRepository(sl<WorkoutLocalDataSource>(), sl<HomeRepository>()),
  );
  await sl<WorkoutRepository>().seedInitialRoutines();
  sl.registerLazySingleton<LocalNotificationService>(
    () => LocalNotificationService(sl<WorkoutRepository>()),
  );
  await sl<LocalNotificationService>().initialize();
  await sl<LocalNotificationService>().refreshSchedules();

  sl.registerLazySingleton<HomeCubit>(
    () => HomeCubit(
      sl<HomeRepository>(),
      sl<WorkoutRepository>(),
      sl<LocalNotificationService>(),
    ),
  );
  sl.registerFactory<ActiveWorkoutCubit>(
    () => ActiveWorkoutCubit(
      sl<WorkoutRepository>(),
      sl<LocalNotificationService>(),
    ),
  );
}
