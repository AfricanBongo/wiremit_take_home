import 'package:bloc/bloc.dart';
import 'package:common_ui/utils/validators.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';

part 'otp_verification_event.dart';

part 'otp_verification_state.dart';

@injectable
class OtpVerificationBloc
    extends Bloc<OtpVerificationEvent, OtpVerificationState> {
  int retries = 0;

  OtpVerificationBloc() : super(OtpVerificationInitial()) {
    on<OtpVerificationRequested>(_onRequested);
  }

  Future<void> _onRequested(
    OtpVerificationRequested event,
    Emitter<OtpVerificationState> emit,
  ) async {
    if (OtpValidator.isBlocked(retries)) {
      emit(
        OtpVerificationFailure(
          'You have exceeded the maximum number of attempts. Please try again later.',
        ),
      );
      return;
    }

    emit(OtpVerificationInProgress());
    try {
      final String? error = OtpValidator.validate(event.otp);

      if (error != null) {
        retries++;
        emit(OtpVerificationFailure(error));
      } else {
        emit(OtpVerificationSuccess());
      }
    } catch (e) {
      emit(
        OtpVerificationFailure(
          'Something went wrong trying to verify OTP, please try again.',
        ),
      );
    }
  }
}
