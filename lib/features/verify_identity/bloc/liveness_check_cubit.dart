import 'dart:async';
import 'dart:typed_data';

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../model/liveness_check_model.dart';
import '../repository/image_security_repository.dart';

part 'liveness_check_state.dart';

/// Each check takes 3.5s to complete (100ms ticks × 35 = 3500ms)
const _tickInterval = Duration(milliseconds: 100);
const _ticksPerCheck = 35;
const _overallTimeoutSeconds = 30;

/// Debug failure triggers at the third check (index 2) at ~50% progress
const _debugFailCheckIndex = 2;
const _debugFailAtTick = 17;

@injectable
class LivenessCheckCubit extends Cubit<LivenessCheckState> {
  final ImageSecurityRepository _imageRepo;
  Timer? _checkTimer;
  Timer? _timeoutTimer;
  int _currentTick = 0;

  LivenessCheckCubit(this._imageRepo)
      : super(const LivenessCheckState());

  /// Shuffle checks into random order and begin the sequence
  void startChecks() {
    final shuffled = List<LivenessStep>.from(LivenessStep.values)..shuffle();
    final checks = shuffled
        .map((step) => LivenessCheckProgress(step: step))
        .toList();

    emit(state.copyWith(
      checks: checks,
      currentCheckIndex: 0,
      status: LivenessStatus.inProgress,
      timeRemainingSeconds: _overallTimeoutSeconds,
    ));

    _currentTick = 0;
    _startCheckTimer();
    _startTimeoutTimer();
  }

  /// Reset all progress and re-shuffle for another attempt
  void retry() {
    _cancelTimers();
    emit(const LivenessCheckState());
    startChecks();
  }

  void toggleDebugFailure() {
    if (!state.debugForceFailure) {
      // Turning debug on — immediately fail the current check
      _cancelTimers();
      emit(state.copyWith(
        debugForceFailure: true,
        status: LivenessStatus.failed,
      ));
    } else {
      emit(state.copyWith(debugForceFailure: false));
    }
  }

  /// Encrypt the selfie frame after all checks pass
  Future<void> captureSelfie(Uint8List bytes) async {
    try {
      final path = await _imageRepo.saveEncrypted(bytes, 'selfie_capture');
      emit(state.copyWith(selfieEncryptedPath: path));
    } catch (e) {
      emit(state.copyWith(status: LivenessStatus.failed));
    }
  }

  void _startCheckTimer() {
    _checkTimer?.cancel();
    _checkTimer = Timer.periodic(_tickInterval, (_) => _onTick());
  }

  void _onTick() {
    if (state.status != LivenessStatus.inProgress) return;

    _currentTick++;

    // Debug: force failure at the configured check and tick
    if (state.debugForceFailure &&
        state.currentCheckIndex == _debugFailCheckIndex &&
        _currentTick >= _debugFailAtTick) {
      _cancelTimers();
      emit(state.copyWith(status: LivenessStatus.failed));
      return;
    }

    final progress = (_currentTick / _ticksPerCheck).clamp(0.0, 1.0);

    final updatedChecks = List<LivenessCheckProgress>.from(state.checks);
    updatedChecks[state.currentCheckIndex] =
        updatedChecks[state.currentCheckIndex].copyWith(progress: progress);

    emit(state.copyWith(checks: updatedChecks));

    if (_currentTick >= _ticksPerCheck) {
      _onCheckComplete();
    }
  }

  void _onCheckComplete() {
    final updatedChecks = List<LivenessCheckProgress>.from(state.checks);
    updatedChecks[state.currentCheckIndex] =
        updatedChecks[state.currentCheckIndex].copyWith(
      progress: 1.0,
      completed: true,
    );

    final nextIndex = state.currentCheckIndex + 1;
    final allDone = nextIndex >= updatedChecks.length;

    if (allDone) {
      _cancelTimers();
      emit(state.copyWith(
        checks: updatedChecks,
        status: LivenessStatus.passed,
      ));
    } else {
      _currentTick = 0;
      emit(state.copyWith(
        checks: updatedChecks,
        currentCheckIndex: nextIndex,
      ));
    }
  }

  void _startTimeoutTimer() {
    _timeoutTimer?.cancel();
    _timeoutTimer = Timer.periodic(const Duration(seconds: 1), (_) {
      final remaining = state.timeRemainingSeconds - 1;
      if (remaining <= 0) {
        _cancelTimers();
        emit(state.copyWith(
          timeRemainingSeconds: 0,
          status: LivenessStatus.timedOut,
        ));
      } else {
        emit(state.copyWith(timeRemainingSeconds: remaining));
      }
    });
  }

  void _cancelTimers() {
    _checkTimer?.cancel();
    _checkTimer = null;
    _timeoutTimer?.cancel();
    _timeoutTimer = null;
  }

  @override
  Future<void> close() {
    _cancelTimers();
    return super.close();
  }
}
