import 'dart:io';

import 'package:auto_route/auto_route.dart';
import 'package:common_ui/common_ui.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:wiremit_take_home/dependency_injection.dart';
import 'package:wiremit_take_home/features/dashboard/bloc/settings_bloc.dart';

import '../../../routing/nav.gr.dart';
import '../../dashboard/model/user_model.dart';
import '../bloc/otp_verification_cubit.dart';
import 'wallet_terms_dialog.dart';

@RoutePage()
class AddToWalletScreen extends StatelessWidget implements AutoRouteWrapper {
  final UserModel user;

  const AddToWalletScreen({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    final card = user.card;
    return Scaffold(
      appBar: CommonAppBar(
        title: 'Add to Apple Wallet',
        leading: CommonPlainButton.icon(
          icon: CommonIcons.x,
          iconColor: context.theme.colors.foregroundMuted,
          onPressed: () => context.router.maybePop(),
        ),
      ),
      body: Padding(
        padding: EdgeInsets.all(CommonDimens.pScreen),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    CommonDebitCardMini(
                      title:
                          'Wiremit ${StringFormatter.capitalize(card.type.name)} •••• ${card.last4}',
                      subtitle:
                          '${user.fullName} • Expires ${card.formattedExpiry}',
                      onVerifyPressed: null,
                    ),
                    SizedBox(height: CommonDimens.s6),
                    Text(
                      'Confirm it\'s you',
                      style: context.theme.textStyles.title.copyWith(
                        color: context.theme.colors.textPrimary,
                      ),
                    ),
                    SizedBox(height: CommonDimens.s1),
                    Text(
                      'We sent a 6-digit code to ${user.maskedPhone}',
                      style: context.theme.textStyles.body1.copyWith(
                        color: context.theme.colors.textSecondary,
                      ),
                    ),
                    SizedBox(height: CommonDimens.s6),
                    BlocListener<OtpVerificationCubit, OtpVerificationState>(
                      listenWhen: (prev, curr) =>
                          curr.status is OtpVerificationFailure &&
                          prev.status is! OtpVerificationFailure,
                      listener: (context, state) {
                        final failure =
                            state.status as OtpVerificationFailure;
                        if (failure.isBlocked) {
                          final walletName = Platform.isIOS
                              ? 'Apple Wallet'
                              : 'Google Wallet';
                          CommonIncorrectPinDialog.show(
                            context,
                            walletName: walletName,
                            onDismiss: () {
                              context.router.popUntilRouteWithName(
                                CardDetailsRoute.name,
                              );
                            },
                          );
                        }
                      },
                      child: BlocBuilder<OtpVerificationCubit,
                          OtpVerificationState>(
                        builder: (context, state) {
                          return CommonPinput(
                            enabled: state.status is OtpVerificationInitial ||
                                state.status is OtpVerificationFailure,
                            hasError:
                                state.status is OtpVerificationFailure,
                            isSuccess:
                                state.status is OtpVerificationSuccess,
                            errorMessage:
                                state.status is OtpVerificationFailure
                                    ? 'Pin entered is invalid, try again'
                                    : null,
                            onCompleted: (value) {
                              context
                                  .read<OtpVerificationCubit>()
                                  .verify(value);
                            },
                          );
                        },
                      ),
                    ),
                    SizedBox(height: CommonDimens.s4),
                    BlocBuilder<OtpVerificationCubit, OtpVerificationState>(
                      builder: (context, state) {
                        if (state.status is OtpVerificationSuccess) {
                          return SizedBox.shrink();
                        }
                        final isVerifying =
                            state.status is OtpVerificationInProgress;
                        final text = isVerifying
                            ? 'Verifying'
                            : state.canResend
                                ? 'Resend code'
                                : 'Resend code in ${TimerFormatter.formatSeconds(state.timeLeftInS)}';
                        return CommonSecondaryButton(
                          text: text,
                          onPressed: state.canResend && !isVerifying
                              ? () =>
                                  context.read<OtpVerificationCubit>().resend()
                              : null,
                        );
                      },
                    ),
                    SizedBox(height: CommonDimens.s10),
                    BlocBuilder<OtpVerificationCubit, OtpVerificationState>(
                      builder: (context, state) {
                        return CommonCheckbox(
                          state: state.agreedToTerms,
                          onStateChanged: (value) {
                            context
                                .read<OtpVerificationCubit>()
                                .updateTerms(value);
                          },
                          text: Text.rich(
                            TextSpan(
                              text: 'I agree to the ',
                              style:
                                  context.theme.textStyles.body1.copyWith(),
                              children: [
                                TextSpan(
                                  text: 'card terms for digital wallets',
                                  recognizer: TapGestureRecognizer()
                                    ..onTap =
                                        () => showWalletTermsDialog(context),
                                  style: context.theme.textStyles.body1
                                      .copyWith(
                                    color: context.theme.colors.primary,
                                    decoration: TextDecoration.underline,
                                  ),
                                ),
                              ],
                            ),
                            softWrap: true,
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),

            // Pinned at the bottom
            SizedBox(height: CommonDimens.s4),
            BlocBuilder<OtpVerificationCubit, OtpVerificationState>(
              builder: (context, state) {
                final enabled = state.status is OtpVerificationSuccess &&
                    state.agreedToTerms;
                return CommonPrimaryButton(
                  text: 'Verify and add card',
                  onPressed:
                      enabled ? () => _addCardToWallet(context) : null,
                );
              },
            ),
            SizedBox(height: CommonDimens.s2),
            CommonPlainButton(
              text: 'Cancel',
              onPressed: () => context.router.maybePop(),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _addCardToWallet(BuildContext context) async {
    final card = user.card;
    final walletName = Platform.isIOS ? 'Apple Wallet' : 'Google Wallet';
    final cardName = 'Wiremit ${StringFormatter.capitalize(card.type.name)}';

    CommonWalletProvisioningDialog.show(
      context,
      dialog: CommonWalletProvisioningDialog.loading(walletName: walletName),
    );

    // Simulate provisioning delay
    await Future.delayed(const Duration(seconds: 4));

    if (context.mounted) context.router.maybePop();

    // Small delay between dialogs
    await Future.delayed(const Duration(milliseconds: 200));

    if (!context.mounted) return;

    final settingsState = context.read<SettingsBloc>().state;
    if (settingsState is SettingsLoadSuccess) {
      context.read<SettingsBloc>().add(
        SettingsUpdated(settingsState.settings.copyWith(cardInWallet: true)),
      );
    }

    await CommonWalletProvisioningDialog.show(
      context,
      dialog: CommonWalletProvisioningDialog.success(
        cardName: cardName,
        last4: card.last4,
        walletName: walletName,
        onDone: () {
          context.router.popUntilRouteWithName(CardDetailsRoute.name);
        },
      ),
    );
  }

  @override
  Widget wrappedRoute(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<OtpVerificationCubit>()..start(),
      child: this,
    );
  }
}
