import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:gym_cycle/core/config/router/app_route.dart';
import 'package:gym_cycle/core/config/router/route_manager.dart';
import 'package:gym_cycle/core/config/service_locator/injection.dart';

import '../../../data/model/workout_schema.dart';
import '../../../data/repository/workout_repository.dart';
import 'package:gym_cycle/modules/gym/features/home/presentation/controller/home_cubit/home_cubit.dart';

class WorkoutSummaryScreen extends StatelessWidget {
  const WorkoutSummaryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('workout_summary'.tr())),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: FutureBuilder<WorkoutSessionLog?>(
          future: sl<WorkoutRepository>().getLastSession(),
          builder: (context, snapshot) {
            final session = snapshot.data;
            final cardioExercise = session == null
                ? null
                : _cardioExercise(session);
            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Container(
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: const Color(0xFF15120D),
                    borderRadius: BorderRadius.circular(28),
                    border: Border.all(color: const Color(0xFF3A2F1D)),
                  ),
                  child: Column(
                    children: [
                      const Icon(
                        Icons.check_circle_rounded,
                        size: 78,
                        color: Color(0xFFF5B942),
                      ),
                      const SizedBox(height: 18),
                      Text(
                        session?.executedRoutineName ?? 'workout_saved'.tr(),
                        style: Theme.of(context).textTheme.headlineSmall
                            ?.copyWith(fontWeight: FontWeight.w900),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'session_saved_new_day'.tr(),
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          color: Color(0xFFB5A78E),
                          height: 1.4,
                        ),
                      ),
                      if (session != null) ...[
                        const SizedBox(height: 20),
                        Row(
                          children: [
                            Expanded(
                              child: _SummaryMetric(
                                label: cardioExercise == null
                                    ? 'exercises'.tr()
                                    : 'duration'.tr(),
                                value: cardioExercise == null
                                    ? '${session.exercises.length}'
                                    : '${cardioExercise.durationMinutes ?? '--'}',
                              ),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: _SummaryMetric(
                                label: cardioExercise == null
                                    ? 'sets'.tr()
                                    : 'distance'.tr(),
                                value: cardioExercise == null
                                    ? '${_completedSetCount(session)}'
                                    : cardioExercise.distanceKm
                                              ?.toStringAsFixed(2) ??
                                          '--',
                              ),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: _SummaryMetric(
                                label: cardioExercise == null
                                    ? 'volume'.tr()
                                    : 'calories'.tr(),
                                value: cardioExercise == null
                                    ? _totalVolume(session).toStringAsFixed(0)
                                    : '${cardioExercise.calories ?? '--'}',
                              ),
                            ),
                          ],
                        ),
                      ],
                    ],
                  ),
                ),
                const Spacer(),
                FilledButton(
                  onPressed: () {
                    sl<HomeCubit>().loadUser();
                    AppRoutes.home.go();
                  },
                  child: Text('back_home'.tr()),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _SummaryMetric extends StatelessWidget {
  final String label;
  final String value;

  const _SummaryMetric({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 14),
      decoration: BoxDecoration(
        color: const Color(0xFF0E0C09),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFF3A2F1D)),
      ),
      child: Column(
        children: [
          Text(
            value,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w900),
          ),
          const SizedBox(height: 4),
          Text(label, style: const TextStyle(color: Color(0xFFB5A78E))),
        ],
      ),
    );
  }
}

int _completedSetCount(WorkoutSessionLog session) {
  var count = 0;
  for (final exercise in session.exercises) {
    count += exercise.sets.where((set) => set.isCompleted).length;
  }
  return count;
}

double _totalVolume(WorkoutSessionLog session) {
  var total = 0.0;
  for (final exercise in session.exercises) {
    for (final set in exercise.sets) {
      if (set.isCompleted && set.weightKg != null && set.reps != null) {
        total += set.weightKg! * set.reps!;
      }
    }
  }
  return total;
}

ExerciseLog? _cardioExercise(WorkoutSessionLog session) {
  for (final exercise in session.exercises) {
    if (exercise.targetMuscleGroup == 'Cardio') return exercise;
  }
  return null;
}
