part of 'history_cubit.dart';

enum HistoryStatus { initial, loading, ready, failure }

class HistoryState extends Equatable {
  final HistoryStatus status;
  final List<WorkoutSessionLog> sessions;
  final String errorMessage;

  const HistoryState({
    this.status = HistoryStatus.initial,
    this.sessions = const [],
    this.errorMessage = '',
  });

  HistoryState copyWith({
    HistoryStatus? status,
    List<WorkoutSessionLog>? sessions,
    String? errorMessage,
  }) {
    return HistoryState(
      status: status ?? this.status,
      sessions: sessions ?? this.sessions,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [status, sessions, errorMessage];
}
