part of 'liveness_check_cubit.dart';

class LivenessCheckState extends Equatable {
  final List<LivenessCheckProgress> checks;
  final int currentCheckIndex;
  final LivenessStatus status;
  final int timeRemainingSeconds;
  final bool debugForceFailure;
  final String? selfieEncryptedPath;

  const LivenessCheckState({
    this.checks = const [],
    this.currentCheckIndex = 0,
    this.status = LivenessStatus.notStarted,
    this.timeRemainingSeconds = _overallTimeoutSeconds,
    this.debugForceFailure = false,
    this.selfieEncryptedPath,
  });

  /// Drives the green arc around the face oval.
  /// Calculated from completed checks + current check's partial progress.
  double get overallProgress {
    if (checks.isEmpty) return 0.0;
    final completed = checks.where((c) => c.completed).length;
    final currentProg = currentCheckIndex < checks.length
        ? checks[currentCheckIndex].progress
        : 0.0;
    return (completed + currentProg) / checks.length;
  }

  LivenessCheckProgress? get currentCheck =>
      currentCheckIndex < checks.length ? checks[currentCheckIndex] : null;

  bool get hasSelfie => selfieEncryptedPath != null;

  LivenessCheckState copyWith({
    List<LivenessCheckProgress>? checks,
    int? currentCheckIndex,
    LivenessStatus? status,
    int? timeRemainingSeconds,
    bool? debugForceFailure,
    String? selfieEncryptedPath,
  }) {
    return LivenessCheckState(
      checks: checks ?? this.checks,
      currentCheckIndex: currentCheckIndex ?? this.currentCheckIndex,
      status: status ?? this.status,
      timeRemainingSeconds: timeRemainingSeconds ?? this.timeRemainingSeconds,
      debugForceFailure: debugForceFailure ?? this.debugForceFailure,
      selfieEncryptedPath: selfieEncryptedPath ?? this.selfieEncryptedPath,
    );
  }

  @override
  List<Object?> get props => [
        checks,
        currentCheckIndex,
        status,
        timeRemainingSeconds,
        debugForceFailure,
        selfieEncryptedPath,
      ];
}
