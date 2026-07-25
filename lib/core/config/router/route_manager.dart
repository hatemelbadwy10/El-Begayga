import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../modules/gym/routes/gym_routes.dart';
import 'app_route.dart';

final GlobalKey<NavigatorState> rootNavigatorKey = GlobalKey<NavigatorState>();

class RouteManager {
  static void configureRoutes() {
    BaseRouter.routes.clear();
    GymRoutes().registerRoutes();
    BaseRouter.configureRouter();
  }
}

abstract class BaseRouter {
  static final List<RouteBase> routes = [];
  static late GoRouter routerConfig;

  static void configureRouter() {
    routerConfig = GoRouter(
      routes: List<RouteBase>.unmodifiable(routes),
      debugLogDiagnostics: true,
      navigatorKey: rootNavigatorKey,
      initialLocation: AppRoutes.splash.path,
    );
  }

  void registerRoutes();

  static void pop<T extends Object?>([T? result]) {
    if (rootNavigatorKey.currentState?.canPop() ?? false) {
      rootNavigatorKey.currentState?.pop(result);
    } else {
      routerConfig.pop(result);
    }
  }
}

extension BaseRouteNavigation on BaseRoute {
  Future<T?> push<T extends Object?>({
    Object? extra,
    Map<String, String> params = const <String, String>{},
    Map<String, dynamic> queries = const <String, dynamic>{},
  }) {
    return BaseRouter.routerConfig.pushNamed(
      name,
      extra: extra,
      pathParameters: params,
      queryParameters: queries,
    );
  }

  void go({
    Object? extra,
    Map<String, String> params = const <String, String>{},
    Map<String, dynamic> queries = const <String, dynamic>{},
  }) {
    BaseRouter.routerConfig.goNamed(
      name,
      extra: extra,
      pathParameters: params,
      queryParameters: queries,
    );
  }
}
