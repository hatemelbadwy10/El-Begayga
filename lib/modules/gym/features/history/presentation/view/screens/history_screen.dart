import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gym_cycle/core/config/router/app_route.dart';

import '../../../../../../../core/config/router/route_manager.dart';
import '../../../../workout/data/model/workout_schema.dart';
import '../../controller/history_cubit/history_cubit.dart';

class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: Text('history'.tr()),
          bottom: TabBar(
            tabs: [
              Tab(text: 'calendar'.tr()),
              Tab(text: 'list'.tr()),
            ],
          ),
        ),
        body: BlocBuilder<HistoryCubit, HistoryState>(
          builder: (context, state) {
            if (state.status == HistoryStatus.loading ||
                state.status == HistoryStatus.initial) {
              return const Center(child: CircularProgressIndicator());
            }

            if (state.status == HistoryStatus.failure) {
              return Center(
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Text(
                    state.errorMessage,
                    textAlign: TextAlign.center,
                    style: const TextStyle(color: Color(0xFFEF4444)),
                  ),
                ),
              );
            }

            if (state.sessions.isEmpty) {
              return const _EmptyHistoryView();
            }

            return TabBarView(
              children: [
                _CalendarHistoryView(sessions: state.sessions),
                _SessionListView(sessions: state.sessions),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _CalendarHistoryView extends StatelessWidget {
  final List<WorkoutSessionLog> sessions;

  const _CalendarHistoryView({required this.sessions});

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now().subtract(const Duration(hours: 3));
    final focusedMonth = now; // We focus on current logical month
    final monthStart = DateTime(focusedMonth.year, focusedMonth.month);
    final daysInMonth = DateUtils.getDaysInMonth(
      focusedMonth.year,
      focusedMonth.month,
    );
    final leadingEmptyCells = monthStart.weekday % DateTime.daysPerWeek;
    final sessionsByDay = _groupSessionsByDay(sessions);

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text(
          DateFormat('MMMM yyyy').format(focusedMonth),
          style: Theme.of(
            context,
          ).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w900),
        ),
        const SizedBox(height: 14),
        const _WeekdayHeader(),
        const SizedBox(height: 8),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 7,
            mainAxisSpacing: 8,
            crossAxisSpacing: 8,
          ),
          itemCount: leadingEmptyCells + daysInMonth,
          itemBuilder: (context, index) {
            if (index < leadingEmptyCells) return const SizedBox.shrink();

            final day = index - leadingEmptyCells + 1;
            final date = DateTime(focusedMonth.year, focusedMonth.month, day);
            final daySessions = sessionsByDay[_dayKey(date)] ?? const [];

            return _CalendarDayCell(
              day: day,
              date: date,
              sessions: daySessions,
            );
          },
        ),
        const SizedBox(height: 22),
        Text(
          'month_workouts'.tr(),
          style: Theme.of(
            context,
          ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w900),
        ),
        const SizedBox(height: 10),
        ...sessions
            .where((session) {
              final logicalDate = session.timestamp.subtract(
                const Duration(hours: 3),
              );
              return logicalDate.year == focusedMonth.year &&
                  logicalDate.month == focusedMonth.month;
            })
            .map((session) => _SessionCard(session: session)),
      ],
    );
  }
}

class _WeekdayHeader extends StatelessWidget {
  const _WeekdayHeader();

  @override
  Widget build(BuildContext context) {
    final days = DateFormat.E().dateSymbols.SHORTWEEKDAYS;
    return Row(
      children: [
        for (final day in days)
          Expanded(
            child: Text(
              day,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: Color(0xFFB5A78E),
                fontWeight: FontWeight.w800,
                fontSize: 12,
              ),
            ),
          ),
      ],
    );
  }
}

class _CalendarDayCell extends StatelessWidget {
  final int day;
  final DateTime date;
  final List<WorkoutSessionLog> sessions;

  const _CalendarDayCell({
    required this.day,
    required this.date,
    required this.sessions,
  });

  @override
  Widget build(BuildContext context) {
    final hasSession = sessions.isNotEmpty;
    final now = DateTime.now().subtract(const Duration(hours: 3));
    final todayDate = DateTime(now.year, now.month, now.day);
    final cellDate = DateTime(date.year, date.month, date.day);
    final isFuture = cellDate.isAfter(todayDate);

    return InkWell(
      borderRadius: BorderRadius.circular(12),
      onTap: hasSession
          ? () => _showSessionDetails(context, sessions.first)
          : (isFuture
              ? () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('cannot_add_future_workout'.tr()),
                      duration: const Duration(seconds: 2),
                    ),
                  );
                }
              : () => _showAddPastSessionOptions(context, date)),
      child: Container(
        decoration: BoxDecoration(
          color: hasSession
              ? const Color(0xFF2A2318)
              : (isFuture
                  ? const Color(0xFF0A0907).withValues(alpha: 0.4)
                  : const Color(0xFF0E0C09)),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: hasSession
                ? const Color(0xFFF5B942)
                : (isFuture
                    ? const Color(0xFF1E1912)
                    : const Color(0xFF2A2318)),
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              '$day',
              style: TextStyle(
                fontWeight: FontWeight.w900,
                color: hasSession
                    ? Colors.white
                    : (isFuture
                        ? const Color(0xFF4A4032)
                        : const Color(0xFF8A7B62)),
              ),
            ),
            if (hasSession) ...[
              const SizedBox(height: 4),
              Container(
                width: 6,
                height: 6,
                decoration: const BoxDecoration(
                  color: Color(0xFFF5B942),
                  shape: BoxShape.circle,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _SessionListView extends StatelessWidget {
  final List<WorkoutSessionLog> sessions;

  const _SessionListView({required this.sessions});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      padding: const EdgeInsets.all(16),
      itemBuilder: (context, index) => _SessionCard(session: sessions[index]),
      separatorBuilder: (_, _) => const SizedBox(height: 10),
      itemCount: sessions.length,
    );
  }
}

class _SessionCard extends StatelessWidget {
  final WorkoutSessionLog session;

  const _SessionCard({required this.session});

  @override
  Widget build(BuildContext context) {
    final completedSets = _completedSetCount(session);
    final totalVolume = _totalVolume(session);
    final cardioExercise = _cardioExercise(session);

    return InkWell(
      borderRadius: BorderRadius.circular(18),
      onTap: () => _showSessionDetails(context, session),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: const Color(0xFF15120D),
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: const Color(0xFF3A2F1D)),
        ),
        child: Row(
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: const Color(0xFFF5B942).withValues(alpha: 0.14),
                borderRadius: BorderRadius.circular(14),
              ),
              child: const Icon(
                Icons.fitness_center_rounded,
                color: Color(0xFFF5B942),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    session.executedRoutineName,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    DateFormat(
                      'EEE, d MMM yyyy - h:mm a',
                    ).format(session.timestamp),
                    style: const TextStyle(color: Color(0xFFB5A78E)),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    cardioExercise == null
                        ? '${'sets_completed'.tr(namedArgs: {'sets': '$completedSets'})}  •  ${'kg_volume'.tr(namedArgs: {'volume': totalVolume.toStringAsFixed(0)})}'
                        : '${cardioExercise.durationMinutes ?? '--'} min  •  ${cardioExercise.distanceKm?.toStringAsFixed(2) ?? '--'} km',
                    style: const TextStyle(
                      color: Color(0xFFE7D8B7),
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            ),
            const Icon(Icons.chevron_right_rounded),
          ],
        ),
      ),
    );
  }
}

class _EmptyHistoryView extends StatelessWidget {
  const _EmptyHistoryView();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              Icons.calendar_month_rounded,
              size: 52,
              color: Color(0xFFF5B942),
            ),
            const SizedBox(height: 14),
            Text(
              'empty_history_title'.tr(),
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w900),
            ),
            const SizedBox(height: 8),
            Text(
              'empty_history_subtitle'.tr(),
              textAlign: TextAlign.center,
              style: const TextStyle(color: Color(0xFFB5A78E)),
            ),
          ],
        ),
      ),
    );
  }
}

void _showSessionDetails(BuildContext context, WorkoutSessionLog session) {
  showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    backgroundColor: const Color(0xFF15120D),
    builder: (context) {
      return DraggableScrollableSheet(
        expand: false,
        initialChildSize: 0.72,
        minChildSize: 0.35,
        maxChildSize: 0.92,
        builder: (context, scrollController) {
          return ListView(
            controller: scrollController,
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 28),
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Text(
                      session.executedRoutineName,
                      style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                  ),
                  IconButton(
                    onPressed: () {
                      Navigator.of(context).pop();
                      AppRoutes.activeWorkout.push(
                        extra: {'session': session},
                      );
                    },
                    icon: const Icon(Icons.edit_rounded, color: Color(0xFFF5B942)),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              Text(
                DateFormat(
                  'EEE, d MMM yyyy - h:mm a',
                ).format(session.timestamp),
                style: const TextStyle(color: Color(0xFFB5A78E)),
              ),
              const SizedBox(height: 18),
              for (final exercise in session.exercises) ...[
                Text(
                  exercise.exerciseName,
                  style: const TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const SizedBox(height: 8),
                if (exercise.targetMuscleGroup == 'Cardio') ...[
                  _DetailLine(
                    label: 'duration'.tr(),
                    value: '${exercise.durationMinutes ?? '--'} min',
                  ),
                  _DetailLine(
                    label: 'distance'.tr(),
                    value:
                        '${exercise.distanceKm?.toStringAsFixed(2) ?? '--'} km',
                  ),
                  _DetailLine(
                    label: 'calories'.tr(),
                    value: '${exercise.calories ?? '--'}',
                  ),
                  if (exercise.notes.trim().isNotEmpty)
                    _DetailLine(label: 'notes'.tr(), value: exercise.notes),
                ] else
                  for (final set in exercise.sets)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 6),
                      child: Row(
                        children: [
                          SizedBox(
                            width: 48,
                            child: Text(
                              '${'set'.tr()} ${set.setNumber}',
                              style: const TextStyle(color: Color(0xFFB5A78E)),
                            ),
                          ),
                          Expanded(
                            child: Text(
                              '${set.weightKg?.toStringAsFixed(1) ?? '--'} ${set.weightUnit} x ${set.reps ?? '--'}',
                              style: TextStyle(
                                fontWeight: FontWeight.w800,
                                color: set.isCompleted
                                    ? Colors.white
                                    : const Color(0xFF8A7B62),
                              ),
                            ),
                          ),
                          Icon(
                            set.isCompleted
                                ? Icons.check_circle_rounded
                                : Icons.radio_button_unchecked_rounded,
                            size: 18,
                            color: set.isCompleted
                                ? const Color(0xFFF5B942)
                                : const Color(0xFF8A7B62),
                          ),
                        ],
                      ),
                    ),
                const SizedBox(height: 14),
              ],
            ],
          );
        },
      );
    },
  );
}

void _showAddPastSessionOptions(BuildContext context, DateTime date) {
  final now = DateTime.now().subtract(const Duration(hours: 3));
  final todayDate = DateTime(now.year, now.month, now.day);
  final cellDate = DateTime(date.year, date.month, date.day);
  if (cellDate.isAfter(todayDate)) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('cannot_add_future_workout'.tr()),
        duration: const Duration(seconds: 2),
      ),
    );
    return;
  }

  final workoutOptions = [
    'Push Day',
    'Pull Day',
    'Legs Day',
    'Upper Day',
    'Cardio Day',
  ];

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
              Padding(
                padding: const EdgeInsets.only(bottom: 16, left: 16, right: 16),
                child: Text(
                  DateFormat('MMM d, yyyy').format(date),
                  style: Theme.of(
                    context,
                  ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w900),
                  textAlign: TextAlign.center,
                ),
              ),
              for (final routineName in workoutOptions)
                ListTile(
                  leading: Icon(
                    routineName == 'Cardio Day'
                        ? Icons.directions_run_rounded
                        : Icons.fitness_center_rounded,
                    color: const Color(0xFFF5B942),
                  ),
                  title: Text(
                    routineName == 'Cardio Day'
                        ? 'cardio_day'.tr()
                        : routineName,
                    style: const TextStyle(fontWeight: FontWeight.w900),
                  ),
                  subtitle: Text('choose_workout_today'.tr()),
                  onTap: () {
                    Navigator.of(bottomSheetContext).pop();
                    AppRoutes.activeWorkout.push(
                      extra: {
                        'routineName': routineName,
                        'backdateTimestamp': date.add(
                          const Duration(hours: 12),
                        ), // set time to midday
                      },
                    );
                  },
                ),
            ],
          ),
        ),
      );
    },
  );
}

class _DetailLine extends StatelessWidget {
  final String label;
  final String value;

  const _DetailLine({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Row(
        children: [
          SizedBox(
            width: 82,
            child: Text(
              label,
              style: const TextStyle(color: Color(0xFFB5A78E)),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(fontWeight: FontWeight.w800),
            ),
          ),
        ],
      ),
    );
  }
}

Map<String, List<WorkoutSessionLog>> _groupSessionsByDay(
  List<WorkoutSessionLog> sessions,
) {
  final result = <String, List<WorkoutSessionLog>>{};
  for (final session in sessions) {
    final logicalDate = session.timestamp.subtract(const Duration(hours: 3));
    result.putIfAbsent(_dayKey(logicalDate), () => []).add(session);
  }
  return result;
}

String _dayKey(DateTime date) => '${date.year}-${date.month}-${date.day}';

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
