import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter/services.dart';
import 'package:gym_cycle/core/config/router/app_route.dart';
import 'package:gym_cycle/core/config/router/route_manager.dart';

import '../../../data/model/workout_schema.dart';
import '../../controller/active_workout_cubit/active_workout_cubit.dart';

class ActiveWorkoutScreen extends StatelessWidget {
  const ActiveWorkoutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ActiveWorkoutCubit, ActiveWorkoutState>(
      builder: (context, state) {
        return Scaffold(
          appBar: AppBar(
            title: Text(state.routineName),
            actions: [
              Padding(
                padding: const EdgeInsetsDirectional.only(end: 16),
                child: Center(
                  child: Text(
                    _formatDuration(state.elapsed),
                    style: const TextStyle(
                      color: Color(0xFFF97316),
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                ),
              ),
            ],
          ),
          body: _ActiveWorkoutBody(state: state),
          bottomNavigationBar: SafeArea(
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: const BoxDecoration(
                color: Color(0xFF080B10),
                border: Border(top: BorderSide(color: Color(0xFF1F2937))),
              ),
              child: FilledButton(
                onPressed: () async {
                  final cubit = context.read<ActiveWorkoutCubit>();
                  final validationMessage = cubit.validateWorkoutCompletion();
                  if (validationMessage != null) {
                    ScaffoldMessenger.of(context)
                      ..hideCurrentSnackBar()
                      ..showSnackBar(
                        SnackBar(content: Text(validationMessage.tr())),
                      );
                    return;
                  }

                  try {
                    await cubit.finishWorkout();
                  } catch (error) {
                    if (context.mounted) {
                      ScaffoldMessenger.of(context)
                        ..hideCurrentSnackBar()
                        ..showSnackBar(SnackBar(content: Text('$error')));
                    }
                    return;
                  }
                  if (context.mounted) {
                    AppRoutes.workoutSummary.push();
                  }
                },
                child: Text(
                  state.isCardioDay
                      ? 'save_cardio'.tr()
                      : 'finish_workout'.tr(),
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  String _formatDuration(Duration duration) {
    final minutes = duration.inMinutes.remainder(60).toString().padLeft(2, '0');
    final seconds = duration.inSeconds.remainder(60).toString().padLeft(2, '0');
    return '$minutes:$seconds';
  }
}

class _ActiveWorkoutBody extends StatelessWidget {
  final ActiveWorkoutState state;

  const _ActiveWorkoutBody({required this.state});

  @override
  Widget build(BuildContext context) {
    if (state.status == ActiveWorkoutStatus.loading ||
        state.status == ActiveWorkoutStatus.initial) {
      return const Center(child: CircularProgressIndicator());
    }

    if (state.status == ActiveWorkoutStatus.failure) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Text(
            state.errorMessage.tr(),
            textAlign: TextAlign.center,
            style: const TextStyle(color: Color(0xFFEF4444)),
          ),
        ),
      );
    }

    if (state.isCardioDay) {
      return const _CardioWorkoutBody();
    }

    if (state.exercises.isEmpty) {
      return Center(
        child: Text(
          'no_exercises'.tr(),
          style: const TextStyle(color: Color(0xFF94A3B8)),
        ),
      );
    }

    return ListView.separated(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 110),
      itemBuilder: (context, index) {
        return _ExerciseLogCard(
          exerciseIndex: index,
          exercise: state.exercises[index],
        );
      },
      separatorBuilder: (_, _) => const SizedBox(height: 12),
      itemCount: state.exercises.length,
    );
  }
}

class _CardioWorkoutBody extends StatelessWidget {
  const _CardioWorkoutBody();

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 110),
      children: [
        Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: const Color(0xFF111827),
            borderRadius: BorderRadius.circular(24),
            border: Border.all(color: const Color(0xFF263241)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF97316).withValues(alpha: 0.14),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: const Icon(
                      Icons.directions_run_rounded,
                      color: Color(0xFFF97316),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Text(
                    'cardio_session'.tr(),
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 18),
              TextField(
                onChanged: context
                    .read<ActiveWorkoutCubit>()
                    .updateCardioDuration,
                keyboardType: TextInputType.number,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                decoration: InputDecoration(
                  labelText: 'duration_minutes'.tr(),
                  prefixIcon: const Icon(Icons.timer_outlined),
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                onChanged: context
                    .read<ActiveWorkoutCubit>()
                    .updateCardioDistance,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                inputFormatters: [
                  FilteringTextInputFormatter.allow(RegExp(r'[0-9.]')),
                ],
                decoration: InputDecoration(
                  labelText: 'distance_optional'.tr(),
                  prefixIcon: const Icon(Icons.route_outlined),
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                onChanged: context
                    .read<ActiveWorkoutCubit>()
                    .updateCardioCalories,
                keyboardType: TextInputType.number,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                decoration: InputDecoration(
                  labelText: 'calories_optional'.tr(),
                  prefixIcon: const Icon(Icons.local_fire_department_outlined),
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                onChanged: context.read<ActiveWorkoutCubit>().updateCardioNotes,
                minLines: 2,
                maxLines: 4,
                decoration: InputDecoration(
                  labelText: 'notes_optional'.tr(),
                  prefixIcon: const Icon(Icons.notes_rounded),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _ExerciseLogCard extends StatefulWidget {
  final int exerciseIndex;
  final ExerciseDefinition exercise;

  const _ExerciseLogCard({required this.exerciseIndex, required this.exercise});

  @override
  State<_ExerciseLogCard> createState() => _ExerciseLogCardState();
}

class _ExerciseLogCardState extends State<_ExerciseLogCard> {
  final List<FocusNode> _weightFocusNodes = [];

  @override
  void dispose() {
    for (final node in _weightFocusNodes) {
      node.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final workoutState = context.watch<ActiveWorkoutCubit>().state;
    final plannedSetCount = workoutState.plannedSetCount(widget.exerciseIndex);
    final isToFailure = workoutState.isToFailureExercise(widget.exerciseIndex);
    _syncFocusNodes(plannedSetCount);

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF111827),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: const Color(0xFF263241)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.exercise.name,
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    if (widget.exercise.englishName.isNotEmpty) ...[
                      const SizedBox(height: 3),
                      Text(
                        widget.exercise.englishName,
                        style: const TextStyle(color: Color(0xFF94A3B8)),
                      ),
                    ],
                  ],
                ),
              ),
              IconButton(
                onPressed: () => _showExerciseHistory(context),
                icon: const Icon(Icons.timeline_rounded),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            workoutState.previousStatFor(widget.exercise.name),
            style: TextStyle(color: Color(0xFF94A3B8)),
          ),
          if (isToFailure) ...[
            const SizedBox(height: 6),
            Text(
              'to_failure_sets'.tr(namedArgs: {'sets': '$plannedSetCount'}),
              style: TextStyle(
                color: Color(0xFFF97316),
                fontWeight: FontWeight.w800,
              ),
            ),
          ],
          const SizedBox(height: 16),
          for (int setIndex = 0; setIndex < plannedSetCount; setIndex++) ...[
            BlocBuilder<ActiveWorkoutCubit, ActiveWorkoutState>(
              buildWhen: (previous, current) =>
                  previous.completedSets != current.completedSets,
              builder: (context, state) {
                final setNumber = setIndex + 1;
                return _SetInputRow(
                  exerciseIndex: widget.exerciseIndex,
                  setNumber: setNumber,
                  weightFocusNode: _weightFocusNodes[setIndex],
                  nextWeightFocusNode: setIndex + 1 < _weightFocusNodes.length
                      ? _weightFocusNodes[setIndex + 1]
                      : null,
                  isCompleted: state.isSetCompleted(
                    exerciseIndex: widget.exerciseIndex,
                    setNumber: setNumber,
                  ),
                );
              },
            ),
            if (setIndex != plannedSetCount - 1) const SizedBox(height: 10),
          ],
        ],
      ),
    );
  }

  void _syncFocusNodes(int plannedSetCount) {
    while (_weightFocusNodes.length < plannedSetCount) {
      _weightFocusNodes.add(FocusNode());
    }
    while (_weightFocusNodes.length > plannedSetCount) {
      _weightFocusNodes.removeLast().dispose();
    }
  }

  void _showExerciseHistory(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      backgroundColor: const Color(0xFF111827),
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 28),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                widget.exercise.name,
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w900,
                ),
              ),
              const SizedBox(height: 12),
              BlocBuilder<ActiveWorkoutCubit, ActiveWorkoutState>(
                builder: (context, state) {
                  final history = state.historyFor(widget.exercise.name);
                  if (history.isEmpty) {
                    return Text(
                      'no_exercise_history'.tr(),
                      style: const TextStyle(color: Color(0xFF94A3B8)),
                    );
                  }

                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      for (final item in history)
                        Padding(
                          padding: const EdgeInsets.only(bottom: 8),
                          child: Text(
                            item,
                            style: const TextStyle(
                              color: Color(0xFFCBD5E1),
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                    ],
                  );
                },
              ),
            ],
          ),
        );
      },
    );
  }
}

class _SetInputRow extends StatelessWidget {
  final int exerciseIndex;
  final int setNumber;
  final FocusNode weightFocusNode;
  final FocusNode? nextWeightFocusNode;
  final bool isCompleted;

  const _SetInputRow({
    required this.exerciseIndex,
    required this.setNumber,
    required this.weightFocusNode,
    required this.nextWeightFocusNode,
    required this.isCompleted,
  });

  @override
  Widget build(BuildContext context) {
    final completedColor = const Color(0xFF64748B);
    final contentOpacity = isCompleted ? 0.45 : 1.0;

    return InkWell(
      borderRadius: BorderRadius.circular(18),
      onTap: () => _toggleSet(context),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: const EdgeInsets.symmetric(vertical: 4),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(18),
          color: isCompleted
              ? const Color(0xFFF97316).withValues(alpha: 0.08)
              : Colors.transparent,
        ),
        child: Stack(
          alignment: Alignment.center,
          children: [
            AnimatedOpacity(
              duration: const Duration(milliseconds: 180),
              opacity: contentOpacity,
              child: Row(
                children: [
                  SizedBox(
                    width: 34,
                    child: Text(
                      '$setNumber',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: isCompleted ? completedColor : null,
                        fontWeight: FontWeight.w900,
                        decoration: isCompleted
                            ? TextDecoration.lineThrough
                            : TextDecoration.none,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: TextField(
                      focusNode: weightFocusNode,
                      enabled: !isCompleted,
                      onChanged: (value) =>
                          context.read<ActiveWorkoutCubit>().updateSetWeight(
                            exerciseIndex: exerciseIndex,
                            setNumber: setNumber,
                            value: value,
                          ),
                      keyboardType: const TextInputType.numberWithOptions(
                        decimal: true,
                      ),
                      inputFormatters: [
                        FilteringTextInputFormatter.allow(RegExp(r'[0-9.]')),
                      ],
                      decoration: InputDecoration(labelText: 'kg'.tr()),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: TextField(
                      enabled: !isCompleted,
                      onChanged: (value) =>
                          context.read<ActiveWorkoutCubit>().updateSetReps(
                            exerciseIndex: exerciseIndex,
                            setNumber: setNumber,
                            value: value,
                          ),
                      keyboardType: TextInputType.number,
                      inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                      decoration: InputDecoration(labelText: 'reps'.tr()),
                    ),
                  ),
                  const SizedBox(width: 8),
                  if (isCompleted)
                    IconButton(
                      tooltip: 'edit_set'.tr(),
                      onPressed: () =>
                          context.read<ActiveWorkoutCubit>().toggleSet(
                            exerciseIndex: exerciseIndex,
                            setNumber: setNumber,
                          ),
                      icon: const Icon(Icons.edit_rounded),
                      color: const Color(0xFFF97316),
                    )
                  else
                    Checkbox(
                      value: false,
                      onChanged: (_) => _toggleSet(context),
                      activeColor: const Color(0xFFF97316),
                    ),
                ],
              ),
            ),
            if (isCompleted)
              PositionedDirectional(
                start: 8,
                end: 52,
                child: IgnorePointer(
                  child: Container(
                    height: 2,
                    decoration: BoxDecoration(
                      color: const Color(0xFFF97316),
                      borderRadius: BorderRadius.circular(999),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  void _toggleSet(BuildContext context) {
    final cubit = context.read<ActiveWorkoutCubit>();
    final validationMessage = cubit.validateSetCompletion(
      exerciseIndex: exerciseIndex,
      setNumber: setNumber,
    );

    if (validationMessage != null) {
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(SnackBar(content: Text(validationMessage.tr())));
      return;
    }

    cubit.toggleSet(exerciseIndex: exerciseIndex, setNumber: setNumber);
    nextWeightFocusNode?.requestFocus();
  }
}
