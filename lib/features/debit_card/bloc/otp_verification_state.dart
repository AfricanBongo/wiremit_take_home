part of 'otp_verification_bloc.dart';

sealed class OtpVerificationState extends Equatable {
  const OtpVerificationState();
  @override
  List<Object> get props => [identityHashCode(this)];
}

final class OtpVerificationInitial extends OtpVerificationState {
  const OtpVerificationInitial();
}

final class OtpVerificationInProgress extends OtpVerificationState {
  const OtpVerificationInProgress();
}

final class OtpVerificationSuccess extends OtpVerificationState {
  const OtpVerificationSuccess();
}

final class OtpVerificationFailure extends OtpVerificationState {
  final String message;
  const OtpVerificationFailure(this.message);
}