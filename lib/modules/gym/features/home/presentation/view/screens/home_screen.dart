import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gym_cycle/core/config/router/app_route.dart';
import 'package:gym_cycle/core/config/router/route_manager.dart';

import '../../controller/home_cubit/home_cubit.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _nameController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeCubit, HomeState>(
      builder: (context, state) {
        return Scaffold(
          appBar: AppBar(
            title: Text('app_name'.tr()),
            actions: [
              IconButton(
                onPressed: AppRoutes.settings.push,
                icon: const Icon(Icons.settings_outlined),
              ),
            ],
          ),
          body: AnimatedSwitcher(
            duration: const Duration(milliseconds: 250),
            child: state.needsName
                ? _NameSetupView(
                    controller: _nameController,
                    errorText: state.nameError.isEmpty
                        ? null
                        : state.nameError.tr(),
                    onSubmit: () => context.read<HomeCubit>().saveUserName(
                      _nameController.text,
                    ),
                  )
                : _SmartHubView(
                    userName: state.userName ?? 'session'.tr(),
                    nextRoutineName: state.nextRoutineName,
                    hasSessionToday: state.hasSessionToday,
                    todaySessionName: state.todaySessionName,
                    canUndoRestDay: state.todaySessionName == 'Rest Day',
                  ),
          ),
        );
      },
    );
  }
}

class _NameSetupView extends StatelessWidget {
  final TextEditingController controller;
  final String? errorText;
  final VoidCallback onSubmit;

  const _NameSetupView({
    required this.controller,
    required this.errorText,
    required this.onSubmit,
  });

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ListView(
        key: const ValueKey('name_setup'),
        padding: const EdgeInsets.all(20),
        children: [
          const SizedBox(height: 36),
          Container(
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(28),
              gradient: const LinearGradient(
                begin: Alignment.topRight,
                end: Alignment.bottomLeft,
                colors: [Color(0xFF2A2318), Color(0xFF15120D)],
              ),
              border: Border.all(color: const Color(0xFF3A2F1D)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Icon(
                  Icons.fitness_center_rounded,
                  color: Color(0xFFF5B942),
                  size: 42,
                ),
                const SizedBox(height: 22),
                Text(
                  'name_welcome'.tr(),
                  style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  'name_intro'.tr(),
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    color: const Color(0xFFE7D8B7),
                    height: 1.45,
                  ),
                ),
                const SizedBox(height: 26),
                TextField(
                  controller: controller,
                  autofocus: true,
                  textInputAction: TextInputAction.done,
                  onSubmitted: (_) => onSubmit(),
                  decoration: InputDecoration(
                    labelText: 'your_name'.tr(),
                    hintText: 'name_hint'.tr(),
                    errorText: errorText,
                    prefixIcon: const Icon(Icons.person_outline_rounded),
                  ),
                ),
                const SizedBox(height: 18),
                FilledButton(onPressed: onSubmit, child: Text('start'.tr())),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _SmartHubView extends StatelessWidget {
  final String userName;
  final String nextRoutineName;
  final bool hasSessionToday;
  final String? todaySessionName;
  final bool canUndoRestDay;

  const _SmartHubView({
    required this.userName,
    required this.nextRoutineName,
    required this.hasSessionToday,
    required this.todaySessionName,
    required this.canUndoRestDay,
  });

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ListView(
        key: const ValueKey('smart_hub'),
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 20),
        children: [
          Text(
            'home_greeting'.tr(namedArgs: {'name': userName}),
            style: Theme.of(
              context,
            ).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w900),
          ),
          const SizedBox(height: 6),
          Text(
            'home_subtitle'.tr(),
            style: Theme.of(
              context,
            ).textTheme.bodyLarge?.copyWith(color: const Color(0xFFB5A78E)),
          ),
          const SizedBox(height: 22),
          Container(
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              color: const Color(0xFF15120D),
              borderRadius: BorderRadius.circular(28),
              border: Border.all(color: const Color(0xFF3A2F1D)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: const Color(0xFFF5B942).withValues(alpha: 0.14),
                        borderRadius: BorderRadius.circular(18),
                      ),
                      child: const Icon(
                        Icons.local_fire_department_rounded,
                        color: Color(0xFFF5B942),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        'home_title'.tr(),
                        style: const TextStyle(
                          color: Color(0xFFE7D8B7),
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 22),
                Text(
                  hasSessionToday ? 'today_logged'.tr() : nextRoutineName,
                  style: Theme.of(context).textTheme.displaySmall?.copyWith(
                    fontWeight: FontWeight.w900,
                    letterSpacing: 0,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  hasSessionToday
                      ? 'today_logged_message'.tr(
                          namedArgs: {
                            'session': todaySessionName ?? 'session'.tr(),
                          },
                        )
                      : 'next_workout_message'.tr(),
                  style: TextStyle(color: Color(0xFFB5A78E), height: 1.4),
                ),
                const SizedBox(height: 22),
                FilledButton.icon(
                  onPressed: hasSessionToday
                      ? null
                      : () => AppRoutes.activeWorkout.push(
                          extra: nextRoutineName,
                        ),
                  icon: Icon(
                    hasSessionToday
                        ? Icons.lock_clock_rounded
                        : Icons.play_arrow_rounded,
                  ),
                  label: Text(
                    hasSessionToday
                        ? 'wait_new_day'.tr()
                        : 'start_workout'.tr(),
                  ),
                ),
                if (canUndoRestDay) ...[
                  const SizedBox(height: 12),
                  OutlinedButton.icon(
                    onPressed: () => _confirmUndoRestDay(context),
                    icon: const Icon(Icons.undo_rounded),
                    label: Text('undo_rest_day'.tr()),
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(height: 14),
          OutlinedButton.icon(
            onPressed: hasSessionToday
                ? null
                : () => _showPlanOptions(context, nextRoutineName),
            icon: const Icon(Icons.swap_horiz_rounded),
            label: Text('change_plan'.tr()),
          ),
          const SizedBox(height: 18),
          Row(
            children: [
              Expanded(
                child: _QuickActionCard(
                  title: 'history'.tr(),
                  subtitle: 'calendar_list'.tr(),
                  icon: Icons.history_rounded,
                  onTap: AppRoutes.history.push,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _QuickActionCard(
                  title: 'settings'.tr(),
                  subtitle: 'language_data'.tr(),
                  icon: Icons.tune_rounded,
                  onTap: AppRoutes.settings.push,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          _QuickActionCard(
            title: 'progress'.tr(),
            subtitle: 'progress_home_subtitle'.tr(),
            icon: Icons.show_chart_rounded,
            onTap: AppRoutes.progress.push,
          ),
        ],
      ),
    );
  }

  void _showPlanOptions(BuildContext context, String nextRoutineName) {
    final workoutOptions = [
      'Push Day',
      'Pull Day',
      'Legs Day',
      'Upper Day',
      'Cardio Day',
    ].where((routineName) => routineName != nextRoutineName).toList();

    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      isScrollControlled: true,
      backgroundColor: const Color(0xFF15120D),
      builder: (bottomSheetContext) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(18, 4, 18, 18),
            child: ListView(
              shrinkWrap: true,
              children: [
                for (final routineName in workoutOptions)
                  _PlanOptionTile(
                    icon: routineName == 'Cardio Day'
                        ? Icons.directions_run_rounded
                        : Icons.fitness_center_rounded,
                    title: routineName == 'Cardio Day'
                        ? 'cardio_day'.tr()
                        : routineName,
                    subtitle: 'choose_workout_today'.tr(),
                    onTap: () => _selectPlanOption(
                      context: context,
                      bottomSheetContext: bottomSheetContext,
                      routineName: routineName,
                    ),
                  ),
                _PlanOptionTile(
                  icon: Icons.hotel_rounded,
                  title: 'rest_day'.tr(),
                  subtitle: 'rest_day_subtitle'.tr(),
                  onTap: () async {
                    Navigator.of(bottomSheetContext).pop();
                    await context.read<HomeCubit>().saveRestDay();
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  void _selectPlanOption({
    required BuildContext context,
    required BuildContext bottomSheetContext,
    required String routineName,
  }) {
    Navigator.of(bottomSheetContext).pop();
    context.read<HomeCubit>().selectTodayWorkout(routineName);
  }

  Future<void> _confirmUndoRestDay(BuildContext context) async {
    final shouldUndo = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text('undo_rest_day'.tr()),
        content: Text('undo_rest_day_message'.tr()),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text('cancel'.tr()),
          ),
          FilledButton.icon(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            icon: const Icon(Icons.undo_rounded),
            label: Text('undo'.tr()),
          ),
        ],
      ),
    );

    if (shouldUndo == true && context.mounted) {
      await context.read<HomeCubit>().undoRestDay();
    }
  }
}

class _PlanOptionTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  const _PlanOptionTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icon, color: const Color(0xFFF5B942)),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.w900)),
      subtitle: Text(subtitle),
      onTap: onTap,
    );
  }
}

class _QuickActionCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final VoidCallback onTap;

  const _QuickActionCard({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(22),
      onTap: onTap,
      child: Ink(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: const Color(0xFF15120D),
          borderRadius: BorderRadius.circular(22),
          border: Border.all(color: const Color(0xFF3A2F1D)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: const Color(0xFFD99A2B)),
            const SizedBox(height: 18),
            Text(
              title,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w900),
            ),
            const SizedBox(height: 4),
            Text(
              subtitle,
              style: const TextStyle(color: Color(0xFFB5A78E), fontSize: 12),
            ),
          ],
        ),
      ),
    );
  }
}
