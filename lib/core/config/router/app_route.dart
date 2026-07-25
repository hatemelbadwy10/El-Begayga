class AppRoutes {
  static const BaseRoute splash = BaseRoute('splash', '/splash');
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
  static const BaseRoute progress = BaseRoute('progress', '/progress');
  static const BaseRoute settings = BaseRoute('settings', '/settings');
}

class BaseRoute {
  final String name;
  final String path;

  const BaseRoute(this.name, this.path);
}
