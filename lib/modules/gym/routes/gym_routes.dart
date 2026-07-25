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
        builder: (context, state) => BlocProvider(
          create: (_) => sl<HomeCubit>()..loadUser(),
          child: const HomeScreen(),
        ),
      ),
      GoRoute(
        name: AppRoutes.activeWorkout.name,
        path: AppRoutes.activeWorkout.path,
        builder: (context, state) => BlocProvider(
          create: (_) {
            final routineName = state.extra as String? ?? 'Push Day';
            return sl<ActiveWorkoutCubit>()..loadRoutine(routineName);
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
