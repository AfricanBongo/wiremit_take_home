part of 'otp_verification_bloc.dart';

sealed class OtpVerificationEvent extends Equatable {
  const OtpVerificationEvent();

  @override
  List<Object?> get props => [identityHashCode(this)];
}

final class OtpVerificationRequested extends OtpVerificationEvent {
  final String otp;
  const OtpVerificationRequested(this.otp);
}
