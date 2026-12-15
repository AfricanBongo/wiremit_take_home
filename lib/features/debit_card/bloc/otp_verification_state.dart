part of 'otp_verification_cubit.dart';

class OtpVerificationState extends Equatable {
  final OtpVerificationStatus status;
  final int timeLeftInS;
  final bool agreedToTerms;

  const OtpVerificationState({
    required this.status,
    this.timeLeftInS = 60,
    this.agreedToTerms = false,
  });

  bool get canResend => timeLeftInS <= 0;

  OtpVerificationState copyWith({
    OtpVerificationStatus? status,
    int? timeLeftInS,
    bool? agreedToTerms,
  }) {
    return OtpVerificationState(
      status: status ?? this.status,
      timeLeftInS: timeLeftInS ?? this.timeLeftInS,
      agreedToTerms: agreedToTerms ?? this.agreedToTerms,
    );
  }

  @override
  List<Object> get props => [status, timeLeftInS, agreedToTerms];
}

sealed class OtpVerificationStatus extends Equatable {
  const OtpVerificationStatus();

  @override
  List<Object> get props => [identityHashCode(this)];
}

final class OtpVerificationInitial extends OtpVerificationStatus {
  const OtpVerificationInitial();
}

final class OtpVerificationInProgress extends OtpVerificationStatus {
  const OtpVerificationInProgress();
}

final class OtpVerificationSuccess extends OtpVerificationStatus {
  const OtpVerificationSuccess();
}

final class OtpVerificationFailure extends OtpVerificationStatus {
  final String message;
  final bool isBlocked;
  const OtpVerificationFailure(this.message, {this.isBlocked = false});

  @override
  List<Object> get props => [message, isBlocked];
}
