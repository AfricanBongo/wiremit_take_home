import 'dart:async';

import 'package:common_ui/utils/validators.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

part 'otp_verification_state.dart';

@injectable
class OtpVerificationCubit extends Cubit<OtpVerificationState> {
  int _retries = 0;
  Timer? _resendTimer;

  OtpVerificationCubit()
      : super(const OtpVerificationState(
          status: OtpVerificationInitial(),
        ));

  void start() {
    _startResendTimer();
  }

  Future<void> verify(String otp) async {
    if (OtpValidator.isBlocked(_retries)) {
      emit(state.copyWith(
        status: const OtpVerificationFailure(
          'You have exceeded the maximum number of attempts. Please try again later.',
          isBlocked: true,
        ),
      ));
      return;
    }

    emit(state.copyWith(status: const OtpVerificationInProgress()));

    // Simulate server-side verification
    await Future.delayed(const Duration(seconds: 5));

    final String? error = OtpValidator.validate(otp);

    if (error != null) {
      _retries++;
      final blocked = OtpValidator.isBlocked(_retries);
      emit(state.copyWith(
        status: OtpVerificationFailure(
          error,
          isBlocked: blocked,
        ),
      ));
    } else {
      emit(state.copyWith(status: const OtpVerificationSuccess()));
    }
  }

  void resend() {
    _retries = 0;
    _startResendTimer();
    emit(state.copyWith(status: const OtpVerificationInitial()));
  }

  void updateTerms(bool value) {
    emit(state.copyWith(agreedToTerms: value));
  }

  void _startResendTimer() {
    _resendTimer?.cancel();
    emit(state.copyWith(timeLeftInS: 60));

    _resendTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      final remaining = state.timeLeftInS - 1;
      if (remaining <= 0) {
        timer.cancel();
        emit(state.copyWith(timeLeftInS: 0));
      } else {
        emit(state.copyWith(timeLeftInS: remaining));
      }
    });
  }

  @override
  Future<void> close() {
    _resendTimer?.cancel();
    return super.close();
  }
}
