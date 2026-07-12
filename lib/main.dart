import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'core/bloc_observer/app_bloc_observer.dart';
import 'core/config/router/route_manager.dart';
import 'core/config/service_locator/injection.dart';
import 'modules/gym/features/app/presentation/view/gym_cycle_app.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await EasyLocalization.ensureInitialized();
  await configureDependencies();
  RouteManager.configureRoutes();
  Bloc.observer = AppBlocObserver();

  runApp(
    EasyLocalization(
      supportedLocales: const [Locale('ar', 'EG'), Locale('en')],
      path: 'assets/lang',
      fallbackLocale: const Locale('ar', 'EG'),
      startLocale: const Locale('ar', 'EG'),
      child: const GymCycleApp(),
    ),
  );
}
