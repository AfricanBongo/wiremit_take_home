import 'package:auto_route/auto_route.dart';
import 'package:common_ui/common_ui.dart';
import 'package:material_ui/material_ui.dart';

import '../model/document_capture_model.dart';

const _docPlaceholder = 'assets/placeholder/camera-preview.png';
const _selfiePlaceholder = 'assets/placeholder/selfie-preview.png';

@RoutePage()
class ReviewSubmitScreen extends StatefulWidget {
  final DocumentType documentType;

  const ReviewSubmitScreen({
    super.key,
    required this.documentType,
  });

  @override
  State<ReviewSubmitScreen> createState() => _ReviewSubmitScreenState();
}

class _ReviewSubmitScreenState extends State<ReviewSubmitScreen> {
  bool _consentGiven = false;

  @override
  Widget build(BuildContext context) {
    final colors = context.theme.colors;

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: CommonAppBar(
        title: 'Check your photos',
        onBackPressed: () => context.router.pop(),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(40),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(
              CommonDimens.pScreen,
              CommonDimens.s0,
              CommonDimens.pScreen,
              CommonDimens.s3,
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
                thumbnail: Image.asset(
                  _docPlaceholder,
                  package: 'common_ui',
                  fit: BoxFit.cover,
                ),
                title: widget.documentType.reviewLabel,
                subtitle: 'Clear and readable',
                onRetakePressed: () {
                  // Will be wired to pop back to document screen
                },
              ),

              const SizedBox(height: CommonDimens.s3),

              // Selfie review card
              CommonPhotoReviewCard(
                thumbnail: ClipOval(
                  child: Image.asset(
                    _selfiePlaceholder,
                    package: 'common_ui',
                    fit: BoxFit.cover,
                  ),
                ),
                title: 'Selfie check',
                subtitle: 'Liveness passed',
                onRetakePressed: () {
                  // Will be wired to pop back to liveness screen
                },
              ),

              const SizedBox(height: CommonDimens.s6),

              // Consent checkbox
              CommonCheckbox(
                state: _consentGiven,
                onStateChanged: (value) {
                  setState(() => _consentGiven = value);
                },
                text: Text(
                  'I confirm these photos are of me and agree to Wiremit '
                  'checking them to verify my identity.',
                  style: context.theme.textStyles.body1.copyWith(
                    color: colors.textPrimary,
                  ),
                ),
              ),

              const SizedBox(height: CommonDimens.s4),

              // Encryption notice
              CommonDashedContainer(
                prefix: CommonIcon(
                  CommonIcons.shieldCheck,
                  color: colors.foregroundMuted,
                ),
                text:
                    'Your photos are encrypted on this phone and deleted '
                    'once submitted.',
              ),

              const Spacer(),

              // Submit button
              Padding(
                padding: const EdgeInsets.only(bottom: CommonDimens.s6),
                child: SizedBox(
                  width: double.infinity,
                  child: CommonPrimaryButton(
                    text: 'Submit',
                    onPressed: _consentGiven
                        ? () {
                            // Will be wired to ReviewSubmitCubit.submit()
                          }
                        : null,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
