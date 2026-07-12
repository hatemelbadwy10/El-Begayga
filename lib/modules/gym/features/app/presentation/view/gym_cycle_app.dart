import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import 'package:gym_cycle/core/config/router/route_manager.dart';
import 'package:gym_cycle/core/config/theme/theme_manager.dart';

class GymCycleApp extends StatelessWidget {
  const GymCycleApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'El Begayga',
      debugShowCheckedModeBanner: false,
      theme: ThemeManager.lightTheme,
      darkTheme: ThemeManager.darkTheme,
      themeMode: ThemeMode.dark,
      locale: context.locale,
      supportedLocales: context.supportedLocales,
      localizationsDelegates: context.localizationDelegates,
      routerConfig: BaseRouter.routerConfig,
    );
  }
}
