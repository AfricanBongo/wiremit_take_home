import 'package:auto_route/auto_route.dart';
import 'package:common_ui/common_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:wiremit_take_home/routing/nav.gr.dart';

import '../../../dependency_injection.dart';
import '../../dashboard/bloc/settings_bloc.dart';
import '../bloc/review_submit_cubit.dart';
import '../model/document_capture_model.dart';
import '../repository/image_security_repository.dart';

@RoutePage()
class ReviewSubmitScreen extends StatelessWidget implements AutoRouteWrapper {
  final String documentPath;
  final String selfiePath;
  final DocumentType documentType;

  const ReviewSubmitScreen({
    super.key,
    required this.documentPath,
    required this.selfiePath,
    required this.documentType,
  });

  @override
  Widget wrappedRoute(BuildContext context) {
    return BlocProvider(
      create: (_) => ReviewSubmitCubit(
        imageRepo: getIt<ImageSecurityRepository>(),
        settingsBloc: getIt<SettingsBloc>(),
        documentPath: documentPath,
        selfiePath: selfiePath,
        documentType: documentType,
      )..loadThumbnails(),
      child: this,
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.theme.colors;

    return BlocConsumer<ReviewSubmitCubit, ReviewSubmitState>(
      listener: (context, state) {
        if (state.isSubmitted) {
          // Pop all the way back to dashboard
          context.router.popUntil((route) => route.isFirst);
        }
        if (state.error != null) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(state.error!)),
          );
        }
      },
      builder: (context, state) {
        return Scaffold(
          extendBodyBehindAppBar: true,
          appBar: CommonAppBar(
            title: 'Check your photos',
            onBackPressed: () => context.router.pop(),
            bottom: PreferredSize(
              preferredSize: const Size.fromHeight(40),
              child: Padding(
                padding: const EdgeInsets.fromLTRB(
                  CommonDimens.pScreen, CommonDimens.s0,
                  CommonDimens.pScreen, CommonDimens.s3,
                ),
                child: CommonStepper(totalSteps: 3, currentStep: 2),
              ),
            ),
          ),
          body: SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: CommonDimens.pScreen),
              child: Column(
                children: [
                  const SizedBox(height: CommonDimens.s4),

                  // Document review card
                  CommonPhotoReviewCard(
                    thumbnail: state.documentThumbnail != null
                        ? Image.memory(state.documentThumbnail!, fit: BoxFit.cover)
                        : _placeholderBox(colors),
                    title: state.documentLabel,
                    subtitle: 'Clear and readable',
                    onRetakePressed: () {
                      // Pop back to document screen to retake
                      context.router.popUntil(
                        (route) => route.settings.name == VerifyDocumentRoute.name,
                      );
                    },
                  ),

                  const SizedBox(height: CommonDimens.s3),

                  // Selfie review card
                  CommonPhotoReviewCard(
                    thumbnail: ClipOval(
                      child: state.selfieThumbnail != null
                          ? Image.memory(state.selfieThumbnail!, fit: BoxFit.cover)
                          : _placeholderBox(colors),
                    ),
                    title: 'Selfie check',
                    subtitle: 'Liveness passed',
                    onRetakePressed: () {
                      // Pop back to liveness screen to retake
                      context.router.pop();
                    },
                  ),

                  const SizedBox(height: CommonDimens.s6),

                  // Consent checkbox
                  CommonCheckbox(
                    state: state.consentGiven,
                    onStateChanged: (_) {
                      context.read<ReviewSubmitCubit>().toggleConsent();
                    },
                    text: Text(
                      'I confirm these photos are of me and agree to Wiremit '
                      'checking them to verify my identity.',
                      style: context.theme.textStyles.body1.copyWith(
                        color: colors.textPrimary,
                      ),
                    ),
                  ),

                  const SizedBox(height: CommonDimens.s6),

                  // Encryption notice
                  CommonDashedContainer(
                    padding: EdgeInsets.all(
                      CommonDimens.s4
                    ),
                    prefix: CommonIcon(
                      CommonIcons.shieldCheck,
                      color: colors.foregroundMuted,
                    ),
                    text: 'Your photos are encrypted on this phone and deleted '
                        'once submitted.',
                  ),

                  const Spacer(),

                  // Submit button
                  Padding(
                    padding: const EdgeInsets.only(bottom: CommonDimens.s6),
                    child: SizedBox(
                      width: double.infinity,
                      child: CommonPrimaryButton(
                        text: state.isSubmitting ? 'Submitting…' : 'Submit',
                        onPressed: state.canSubmit
                            ? () => context.read<ReviewSubmitCubit>().submit()
                            : null,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _placeholderBox(CommonColorsExtension colors) {
    return Container(
      color: colors.surface0,
      child: Center(
        child: CircularProgressIndicator(
          color: colors.primary,
          strokeWidth: 2,
        ),
      ),
    );
  }
}
