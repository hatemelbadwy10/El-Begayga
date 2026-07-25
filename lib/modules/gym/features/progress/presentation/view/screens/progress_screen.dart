import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:gym_cycle/core/config/service_locator/injection.dart';
import 'package:gym_cycle/modules/gym/features/workout/data/model/workout_schema.dart';
import 'package:gym_cycle/modules/gym/features/workout/data/repository/workout_repository.dart';

class ProgressScreen extends StatelessWidget {
  const ProgressScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('progress'.tr())),
      body: FutureBuilder<List<WorkoutSessionLog>>(
        future: sl<WorkoutRepository>().getWorkoutSessions(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          final sessions = snapshot.data!;
          if (sessions.isEmpty) {
            return _EmptyProgressView();
          }

          final weekly = _buildWeeklyVolume(sessions);
          final monthly = _buildMonthlyVolume(sessions);
          final overload = _buildOverloadRows(sessions);

          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              _ChartSection(
                title: 'weekly_volume'.tr(),
                subtitle: 'weekly_volume_subtitle'.tr(),
                bars: weekly,
              ),
              const SizedBox(height: 14),
              _ChartSection(
                title: 'monthly_volume'.tr(),
                subtitle: 'monthly_volume_subtitle'.tr(),
                bars: monthly,
              ),
              const SizedBox(height: 18),
              Text(
                'progressive_overload'.tr(),
                style: Theme.of(
                  context,
                ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w900),
              ),
              const SizedBox(height: 6),
              Text(
                'progressive_overload_subtitle'.tr(),
                style: const TextStyle(color: Color(0xFFB5A78E)),
              ),
              const SizedBox(height: 12),
              if (overload.isEmpty)
                _ProgressNote(text: 'not_enough_progress_data'.tr())
              else
                for (final row in overload) ...[
                  _OverloadCard(row: row),
                  const SizedBox(height: 10),
                ],
            ],
          );
        },
      ),
    );
  }
}

class _ChartSection extends StatelessWidget {
  final String title;
  final String subtitle;
  final List<_ChartBar> bars;

  const _ChartSection({
    required this.title,
    required this.subtitle,
    required this.bars,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF15120D),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFF3A2F1D)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: Theme.of(
              context,
            ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w900),
          ),
          const SizedBox(height: 4),
          Text(subtitle, style: const TextStyle(color: Color(0xFFB5A78E))),
          const SizedBox(height: 16),
          SizedBox(height: 180, child: _VolumeBarChart(bars: bars)),
        ],
      ),
    );
  }
}

class _VolumeBarChart extends StatelessWidget {
  final List<_ChartBar> bars;

  const _VolumeBarChart({required this.bars});

  @override
  Widget build(BuildContext context) {
    final maxValue = bars.fold<double>(
      0,
      (previous, bar) => bar.value > previous ? bar.value : previous,
    );

    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        for (final bar in bars) ...[
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Text(
                  bar.value == 0 ? '-' : bar.value.toStringAsFixed(0),
                  style: const TextStyle(
                    color: Color(0xFFE7D8B7),
                    fontSize: 11,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 6),
                Flexible(
                  child: FractionallySizedBox(
                    heightFactor: maxValue == 0 ? 0.04 : bar.value / maxValue,
                    alignment: Alignment.bottomCenter,
                    child: Container(
                      width: 22,
                      decoration: BoxDecoration(
                        color: const Color(0xFFF5B942),
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  bar.label,
                  style: const TextStyle(
                    color: Color(0xFFB5A78E),
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),
          if (bar != bars.last) const SizedBox(width: 8),
        ],
      ],
    );
  }
}

class _OverloadCard extends StatelessWidget {
  final _OverloadRow row;

  const _OverloadCard({required this.row});

  @override
  Widget build(BuildContext context) {
    final isUp = row.volumeDelta > 0;
    final isFlat = row.volumeDelta == 0;
    final color = isUp
        ? const Color(0xFF22C55E)
        : isFlat
        ? const Color(0xFFB5A78E)
        : const Color(0xFFEF4444);
    final icon = isUp
        ? Icons.trending_up_rounded
        : isFlat
        ? Icons.trending_flat_rounded
        : Icons.trending_down_rounded;

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFF15120D),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: const Color(0xFF3A2F1D)),
      ),
      child: Row(
        children: [
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.14),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(icon, color: color),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  row.exerciseName,
                  style: const TextStyle(fontWeight: FontWeight.w900),
                ),
                const SizedBox(height: 4),
                Text(
                  '${row.latest.weightKg.toStringAsFixed(1)} kg x ${row.latest.reps}  •  ${row.previous.weightKg.toStringAsFixed(1)} kg x ${row.previous.reps}',
                  style: const TextStyle(color: Color(0xFFB5A78E)),
                ),
              ],
            ),
          ),
          Text(
            row.volumeDelta > 0
                ? '+${row.volumeDelta.toStringAsFixed(0)}'
                : row.volumeDelta.toStringAsFixed(0),
            style: TextStyle(color: color, fontWeight: FontWeight.w900),
          ),
        ],
      ),
    );
  }
}

class _EmptyProgressView extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              Icons.show_chart_rounded,
              size: 54,
              color: Color(0xFFF5B942),
            ),
            const SizedBox(height: 14),
            Text(
              'no_progress_yet'.tr(),
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w900),
            ),
            const SizedBox(height: 8),
            Text(
              'no_progress_yet_subtitle'.tr(),
              textAlign: TextAlign.center,
              style: const TextStyle(color: Color(0xFFB5A78E)),
            ),
          ],
        ),
      ),
    );
  }
}

class _ProgressNote extends StatelessWidget {
  final String text;

  const _ProgressNote({required this.text});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFF15120D),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: const Color(0xFF3A2F1D)),
      ),
      child: Text(text, style: const TextStyle(color: Color(0xFFB5A78E))),
    );
  }
}

List<_ChartBar> _buildWeeklyVolume(List<WorkoutSessionLog> sessions) {
  final now = DateTime.now();
  final currentWeekStart = _startOfWeek(now);
  return List.generate(8, (index) {
    final weekStart = currentWeekStart.subtract(
      Duration(days: (7 - index) * 7),
    );
    final weekEnd = weekStart.add(const Duration(days: 7));
    final volume = sessions
        .where(
          (session) =>
              !session.timestamp.isBefore(weekStart) &&
              session.timestamp.isBefore(weekEnd),
        )
        .fold<double>(0, (sum, session) => sum + _sessionVolume(session));
    return _ChartBar(label: 'W${index + 1}', value: volume);
  });
}

List<_ChartBar> _buildMonthlyVolume(List<WorkoutSessionLog> sessions) {
  final now = DateTime.now();
  return List.generate(6, (index) {
    final month = DateTime(now.year, now.month - (5 - index));
    final nextMonth = DateTime(month.year, month.month + 1);
    final volume = sessions
        .where(
          (session) =>
              !session.timestamp.isBefore(month) &&
              session.timestamp.isBefore(nextMonth),
        )
        .fold<double>(0, (sum, session) => sum + _sessionVolume(session));
    return _ChartBar(label: DateFormat('MMM').format(month), value: volume);
  });
}

List<_OverloadRow> _buildOverloadRows(List<WorkoutSessionLog> sessions) {
  final bestSetsByExercise = <String, List<_BestSet>>{};
  final sortedSessions = [...sessions]
    ..sort((a, b) => b.timestamp.compareTo(a.timestamp));

  for (final session in sortedSessions) {
    for (final exercise in session.exercises) {
      if (exercise.targetMuscleGroup == 'Cardio') continue;
      final bestSet = _bestSet(exercise.sets);
      if (bestSet == null) continue;
      bestSetsByExercise
          .putIfAbsent(exercise.exerciseName, () => [])
          .add(bestSet);
    }
  }

  final rows = <_OverloadRow>[];
  for (final entry in bestSetsByExercise.entries) {
    if (entry.value.length < 2) continue;
    rows.add(
      _OverloadRow(
        exerciseName: entry.key,
        latest: entry.value[0],
        previous: entry.value[1],
      ),
    );
  }

  rows.sort((a, b) => b.volumeDelta.compareTo(a.volumeDelta));
  return rows;
}

DateTime _startOfWeek(DateTime date) {
  final day = DateTime(date.year, date.month, date.day);
  return day.subtract(Duration(days: day.weekday - 1));
}

double _sessionVolume(WorkoutSessionLog session) {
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

_BestSet? _bestSet(List<WorkoutSetLog> sets) {
  final completedSets = sets
      .where(
        (set) => set.isCompleted && set.weightKg != null && set.reps != null,
      )
      .map((set) => _BestSet(weightKg: set.weightKg!, reps: set.reps!))
      .toList();
  if (completedSets.isEmpty) return null;
  completedSets.sort((a, b) => b.volume.compareTo(a.volume));
  return completedSets.first;
}

class _ChartBar {
  final String label;
  final double value;

  const _ChartBar({required this.label, required this.value});
}

class _BestSet {
  final double weightKg;
  final int reps;

  const _BestSet({required this.weightKg, required this.reps});

  double get volume => weightKg * reps;
}

class _OverloadRow {
  final String exerciseName;
  final _BestSet latest;
  final _BestSet previous;

  const _OverloadRow({
    required this.exerciseName,
    required this.latest,
    required this.previous,
  });

  double get volumeDelta => latest.volume - previous.volume;
}
