part of 'home_cubit.dart';

enum HomeStatus { initial, ready }

class HomeState extends Equatable {
  final HomeStatus status;
  final String? userName;
  final bool needsName;
  final String nameError;
  final String nextRoutineName;
  final bool hasSessionToday;
  final String? todaySessionName;
  final bool allowMultipleSessionsToday;

  const HomeState({
    this.status = HomeStatus.initial,
    this.userName,
    this.needsName = false,
    this.nameError = '',
    this.nextRoutineName = 'Push Day',
    this.hasSessionToday = false,
    this.todaySessionName,
    this.allowMultipleSessionsToday = false,
  });

  HomeState copyWith({
    HomeStatus? status,
    String? userName,
    bool clearUserName = false,
    bool? needsName,
    String? nameError,
    String? nextRoutineName,
    bool? hasSessionToday,
    String? todaySessionName,
    bool clearTodaySessionName = false,
    bool? allowMultipleSessionsToday,
  }) {
    return HomeState(
      status: status ?? this.status,
      userName: clearUserName ? null : userName ?? this.userName,
      needsName: needsName ?? this.needsName,
      nameError: nameError ?? this.nameError,
      nextRoutineName: nextRoutineName ?? this.nextRoutineName,
      hasSessionToday: hasSessionToday ?? this.hasSessionToday,
      todaySessionName: clearTodaySessionName
          ? null
          : todaySessionName ?? this.todaySessionName,
      allowMultipleSessionsToday:
          allowMultipleSessionsToday ?? this.allowMultipleSessionsToday,
    );
  }

  @override
  List<Object?> get props => [
    status,
    userName,
    needsName,
    nameError,
    nextRoutineName,
    hasSessionToday,
    todaySessionName,
    allowMultipleSessionsToday,
  ];
}
