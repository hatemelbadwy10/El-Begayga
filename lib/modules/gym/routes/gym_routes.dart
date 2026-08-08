import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../core/config/router/app_route.dart';
import '../../../core/config/router/route_manager.dart';
import '../../../core/config/service_locator/injection.dart';
import '../features/history/presentation/controller/history_cubit/history_cubit.dart';
import '../features/history/presentation/view/screens/history_screen.dart';
import '../features/home/presentation/controller/home_cubit/home_cubit.dart';
import '../features/home/presentation/view/screens/home_screen.dart';
import '../features/progress/presentation/view/screens/progress_screen.dart';
import '../features/settings/presentation/view/screens/settings_screen.dart';
import '../features/splash/presentation/view/screens/splash_screen.dart';
import '../features/workout/presentation/controller/active_workout_cubit/active_workout_cubit.dart';
import '../features/workout/presentation/view/screens/active_workout_screen.dart';
import '../features/workout/presentation/view/screens/workout_summary_screen.dart';
import '../features/workout/data/model/workout_schema.dart';

class GymRoutes extends BaseRouter {
  @override
  void registerRoutes() {
    BaseRouter.routes.addAll([
      GoRoute(
        name: AppRoutes.splash.name,
        path: AppRoutes.splash.path,
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        name: AppRoutes.home.name,
        path: AppRoutes.home.path,
        builder: (context, state) => BlocProvider.value(
          value: sl<HomeCubit>()..loadUser(),
          child: const HomeScreen(),
        ),
      ),
      GoRoute(
        name: AppRoutes.activeWorkout.name,
        path: AppRoutes.activeWorkout.path,
        builder: (context, state) => BlocProvider(
          create: (_) {
            String routineName = 'Push Day';
            DateTime? backdateTimestamp;
            WorkoutSessionLog? editingSession;
            
            if (state.extra is String) {
              routineName = state.extra as String;
            } else if (state.extra is WorkoutSessionLog) {
              editingSession = state.extra as WorkoutSessionLog;
            } else if (state.extra is Map<String, dynamic>) {
              final extra = state.extra as Map<String, dynamic>;
              if (extra.containsKey('session')) {
                editingSession = extra['session'] as WorkoutSessionLog?;
              } else {
                routineName = extra['routineName'] as String? ?? 'Push Day';
                backdateTimestamp = extra['backdateTimestamp'] as DateTime?;
              }
            }

            final cubit = sl<ActiveWorkoutCubit>();
            if (editingSession != null) {
              cubit.loadSessionForEdit(editingSession);
            } else {
              cubit.loadRoutine(
                routineName,
                backdateTimestamp: backdateTimestamp,
              );
            }
            return cubit;
          },
          child: const ActiveWorkoutScreen(),
        ),
      ),
      GoRoute(
        name: AppRoutes.workoutSummary.name,
        path: AppRoutes.workoutSummary.path,
        builder: (context, state) => const WorkoutSummaryScreen(),
      ),
      GoRoute(
        name: AppRoutes.history.name,
        path: AppRoutes.history.path,
        builder: (context, state) => BlocProvider(
          create: (_) => HistoryCubit(sl())..loadHistory(),
          child: const HistoryScreen(),
        ),
      ),
      GoRoute(
        name: AppRoutes.progress.name,
        path: AppRoutes.progress.path,
        builder: (context, state) => const ProgressScreen(),
      ),
      GoRoute(
        name: AppRoutes.settings.name,
        path: AppRoutes.settings.path,
        builder: (BuildContext context, GoRouterState state) =>
            const SettingsScreen(),
      ),
    ]);
  }
}
