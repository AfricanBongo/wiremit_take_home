import 'package:equatable/equatable.dart';

enum LivenessStep {
  lookStraight,
  blink,
  turnLeft,
  turnRight,
  smile;

  String get instruction {
    switch (this) {
      case LivenessStep.lookStraight:
        return 'Look straight ahead';
      case LivenessStep.blink:
        return 'Blink slowly';
      case LivenessStep.turnLeft:
        return 'Turn your head slowly to the left';
      case LivenessStep.turnRight:
        return 'Turn your head slowly to the right';
      case LivenessStep.smile:
        return 'Smile';
    }
  }

  String get chipLabel {
    switch (this) {
      case LivenessStep.lookStraight:
        return 'Look straight';
      case LivenessStep.blink:
        return 'Blink';
      case LivenessStep.turnLeft:
        return 'Turn left';
      case LivenessStep.turnRight:
        return 'Turn right';
      case LivenessStep.smile:
        return 'Smile';
    }
  }
}

enum LivenessStatus { notStarted, inProgress, passed, failed, timedOut }

/// Tracks an individual liveness check's progress
class LivenessCheckProgress with Equatable {
  final LivenessStep step;
  final double progress;
  final bool completed;

  const LivenessCheckProgress({
    required this.step,
    this.progress = 0.0,
    this.completed = false,
  });

  LivenessCheckProgress copyWith({
    double? progress,
    bool? completed,
  }) {
    return LivenessCheckProgress(
      step: step,
      progress: progress ?? this.progress,
      completed: completed ?? this.completed,
    );
  }

  @override
  List<Object?> get props => [step, progress, completed];
}
