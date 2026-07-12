class AppRoutes {
  static const BaseRoute home = BaseRoute('home', '/');
  static const BaseRoute activeWorkout = BaseRoute(
    'activeWorkout',
    '/active-workout',
  );
  static const BaseRoute workoutSummary = BaseRoute(
    'workoutSummary',
    '/workout-summary',
  );
  static const BaseRoute history = BaseRoute('history', '/history');
  static const BaseRoute settings = BaseRoute('settings', '/settings');
}

class BaseRoute {
  final String name;
  final String path;

  const BaseRoute(this.name, this.path);
}
