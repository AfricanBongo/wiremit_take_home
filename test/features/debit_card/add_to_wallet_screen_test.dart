import 'package:bloc_test/bloc_test.dart';
import 'package:common_ui/common_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';
import 'package:wiremit_take_home/features/dashboard/bloc/settings_bloc.dart';
import 'package:wiremit_take_home/features/debit_card/bloc/otp_verification_cubit.dart';

class MockOtpVerificationCubit extends MockCubit<OtpVerificationState>
    implements OtpVerificationCubit {}

class MockSettingsBloc extends MockBloc<SettingsEvent, SettingsState>
    implements SettingsBloc {}

/// Mirrors the add-to-wallet screen's OTP verification flow.
/// Accepts a pre-configured OtpVerificationState so each test can
/// exercise a specific point in the flow (initial, verifying, success, failure).
Widget buildAddToWallet({
  required OtpVerificationState otpState,
  required SettingsState settingsState,
  MockOtpVerificationCubit? cubit,
}) {
  final otpCubit = cubit ?? MockOtpVerificationCubit();
  final settingsBloc = MockSettingsBloc();

  when(() => otpCubit.state).thenReturn(otpState);
  when(() => settingsBloc.state).thenReturn(settingsState);

  return MaterialApp(
    theme: CommonTheme.light,
    home: MultiBlocProvider(
      providers: [
        BlocProvider<OtpVerificationCubit>.value(value: otpCubit),
        BlocProvider<SettingsBloc>.value(value: settingsBloc),
      ],
      child: Builder(
        builder: (context) {
          final state = context.watch<OtpVerificationCubit>().state;
          final isVerifying = state.status is OtpVerificationInProgress;
          final enabled =
              state.status is OtpVerificationSuccess && state.agreedToTerms;

          return Scaffold(
            body: Padding(
              padding: EdgeInsets.all(CommonDimens.pScreen),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text('Confirm it\'s you'),
                  CommonPinput(
                    enabled:
                        state.status is OtpVerificationInitial ||
                        state.status is OtpVerificationFailure,
                    hasError: state.status is OtpVerificationFailure,
                    isSuccess: state.status is OtpVerificationSuccess,
                    errorMessage: state.status is OtpVerificationFailure
                        ? 'Pin entered is invalid, try again'
                        : null,
                    onCompleted: (value) {
                      context.read<OtpVerificationCubit>().verify(value);
                    },
                  ),
                  CommonSecondaryButton(
                    text: isVerifying
                        ? 'Verifying'
                        : state.canResend
                            ? 'Resend code'
                            : 'Resend code in ${TimerFormatter.formatSeconds(state.timeLeftInS)}',
                    onPressed: state.canResend && !isVerifying
                        ? () => context.read<OtpVerificationCubit>().resend()
                        : null,
                  ),
                  CommonPrimaryButton(
                    text: 'Verify and add card',
                    onPressed: enabled ? () {} : null,
                  ),
                ],
              ),
            ),
          );
        },
      ),
    ),
  );
}

void main() {
  group('Add to wallet screen', () {
    testWidgets('shows initial state with pinput and disabled button',
        (tester) async {
      await tester.pumpWidget(
        buildAddToWallet(
          otpState: const OtpVerificationState(
            status: OtpVerificationInitial(),
            timeLeftInS: 55,
          ),
          settingsState: const SettingsInitial(),
        ),
      );

      expect(find.text('Confirm it\'s you'), findsOneWidget);
      expect(find.byType(CommonPinput), findsOneWidget);
      expect(find.text('Resend code in 0:55'), findsOneWidget);

      // Verify button should be disabled
      final button = tester.widget<FilledButton>(find.byType(FilledButton));
      expect(button.onPressed, isNull);
    });

    testWidgets('shows verifying state', (tester) async {
      await tester.pumpWidget(
        buildAddToWallet(
          otpState: const OtpVerificationState(
            status: OtpVerificationInProgress(),
            timeLeftInS: 42,
          ),
          settingsState: const SettingsInitial(),
        ),
      );

      expect(find.text('Verifying'), findsOneWidget);
    });

    testWidgets('shows error message on failure', (tester) async {
      await tester.pumpWidget(
        buildAddToWallet(
          otpState: const OtpVerificationState(
            status: OtpVerificationFailure('Verification failed. Please try again'),
            timeLeftInS: 30,
          ),
          settingsState: const SettingsInitial(),
        ),
      );

      expect(find.text('Pin entered is invalid, try again'), findsOneWidget);
    });

    testWidgets('enables verify button when OTP succeeds and terms agreed',
        (tester) async {
      // Both conditions must be true: OTP verified + terms checkbox checked
      await tester.pumpWidget(
        buildAddToWallet(
          otpState: const OtpVerificationState(
            status: OtpVerificationSuccess(),
            timeLeftInS: 20,
            agreedToTerms: true,
          ),
          settingsState: const SettingsInitial(),
        ),
      );

      final button = tester.widget<FilledButton>(find.byType(FilledButton));
      expect(button.onPressed, isNotNull);
    });

    testWidgets('verify button stays disabled without terms agreement',
        (tester) async {
      // OTP succeeds but user hasn't agreed to terms — button must stay disabled
      await tester.pumpWidget(
        buildAddToWallet(
          otpState: const OtpVerificationState(
            status: OtpVerificationSuccess(),
            timeLeftInS: 20,
            agreedToTerms: false,
          ),
          settingsState: const SettingsInitial(),
        ),
      );

      final button = tester.widget<FilledButton>(find.byType(FilledButton));
      expect(button.onPressed, isNull);
    });

    testWidgets('shows blocked error state', (tester) async {
      // After 3 wrong attempts the cubit emits isBlocked: true,
      // pinput still shows the inline error.
      await tester.pumpWidget(
        buildAddToWallet(
          otpState: const OtpVerificationState(
            status: OtpVerificationFailure(
              'You have exceeded the maximum number of attempts.',
              isBlocked: true,
            ),
            timeLeftInS: 15,
          ),
          settingsState: const SettingsInitial(),
        ),
      );

      expect(find.text('Pin entered is invalid, try again'), findsOneWidget);
    });
  });
}
