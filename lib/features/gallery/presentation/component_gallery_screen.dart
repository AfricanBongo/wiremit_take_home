import 'package:auto_route/auto_route.dart';
import 'package:common_ui/common_ui.dart';
import 'package:common_ui/components/misc/common_initials_avatar.dart';
import 'package:material_ui/material_ui.dart';

/// In-app component gallery showing every design system component in each state.
/// Accessible via the debug menu. Demonstrates light and dark theme usage.
@RoutePage()
class ComponentGalleryScreen extends StatelessWidget {
  const ComponentGalleryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final textStyles = context.theme.textStyles;

    return Scaffold(
      appBar: CommonAppBar(
        title: 'Component Gallery',
        onBackPressed: () => context.router.pop(),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(CommonDimens.pScreen),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _sectionTitle('Buttons', textStyles),
            _buttonsSection(context),

            _sectionTitle('Chips', textStyles),
            _chipsSection(context),

            _sectionTitle('Toggles', textStyles),
            _togglesSection(context),

            _sectionTitle('Inputs', textStyles),
            _inputsSection(context),

            _sectionTitle('Cards & Tiles', textStyles),
            _cardsSection(context),

            _sectionTitle('Navigation', textStyles),
            _navigationSection(context),

            _sectionTitle('Camera', textStyles),
            _cameraSection(context),

            _sectionTitle('Misc', textStyles),
            _miscSection(context),
          ],
        ),
      ),
    );
  }

  Widget _sectionTitle(String title, CommonTextExtension textStyles) {
    return Padding(
      padding: const EdgeInsets.only(
        top: CommonDimens.s8,
        bottom: CommonDimens.s4,
      ),
      child: Text(title, style: textStyles.title),
    );
  }

  Widget _label(String text, BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(
        top: CommonDimens.s4,
        bottom: CommonDimens.s2,
      ),
      child: Text(
        text,
        style: context.theme.textStyles.caption1.copyWith(
          color: context.theme.colors.foregroundMuted,
        ),
      ),
    );
  }

  // ── Buttons ──────────────────────────────────────────────────────────

  Widget _buttonsSection(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _label('Primary', context),
        Wrap(
          spacing: CommonDimens.s3,
          runSpacing: CommonDimens.s3,
          children: [
            CommonPrimaryButton(text: 'Enabled', onPressed: () {}),
            CommonPrimaryButton(text: 'Disabled', onPressed: null),
            CommonPrimaryButton(
              text: 'With Icon',
              icon: CommonIcons.plus,
              onPressed: () {},
            ),
            CommonPrimaryButton.icon(icon: CommonIcons.plus, onPressed: () {}),
          ],
        ),
        _label('Secondary', context),
        Wrap(
          spacing: CommonDimens.s3,
          runSpacing: CommonDimens.s3,
          children: [
            CommonSecondaryButton(text: 'Enabled', onPressed: () {}),
            CommonSecondaryButton(text: 'Disabled', onPressed: null),
            CommonSecondaryButton.icon(
              icon: CommonIcons.bugBeetle,
              onPressed: () {},
            ),
          ],
        ),
        _label('Plain / Text', context),
        Wrap(
          spacing: CommonDimens.s3,
          runSpacing: CommonDimens.s3,
          children: [
            CommonPlainButton(text: 'Enabled', onPressed: () {}),
            CommonPlainButton(text: 'Disabled', onPressed: null),
            CommonPlainButton.icon(
              icon: CommonIcons.arrowLeft,
              onPressed: () {},
            ),
          ],
        ),
        _label('Wallet', context),
        CommonWalletButton(onPressed: () {}),
        _label('Camera', context),
        Row(
          children: [
            CommonCameraCaptureButton(onPressed: () {}),
            const SizedBox(width: CommonDimens.s4),
            CommonCameraFlipButton(onPressed: () {}),
            const SizedBox(width: CommonDimens.s4),
            CommonCameraCaptureButton(onPressed: null),
          ],
        ),
      ],
    );
  }

  // ── Chips ────────────────────────────────────────────────────────────

  Widget _chipsSection(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _label('Status Chips', context),
        Wrap(
          spacing: CommonDimens.s2,
          runSpacing: CommonDimens.s2,
          children: const [
            CommonStatusChip(
              label: 'Pending',
              status: CommonChipStatus.warning,
            ),
            CommonStatusChip(label: 'Active', status: CommonChipStatus.success),
            CommonStatusChip(label: 'Failed', status: CommonChipStatus.error),
          ],
        ),
        _label('Check Chips', context),
        Wrap(
          spacing: CommonDimens.s2,
          runSpacing: CommonDimens.s2,
          children: const [
            CommonCheckChip(label: 'Unchecked'),
            CommonCheckChip(label: 'Checked', isChecked: true),
            CommonCheckChip(label: 'No glare'),
            CommonCheckChip(label: 'Look straight', isChecked: true),
          ],
        ),
      ],
    );
  }

  // ── Toggles ──────────────────────────────────────────────────────────

  Widget _togglesSection(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _label('Switch', context),
        CommonSwitch(label: 'Off', initialState: false, onStateChanged: (_) {}),
        const SizedBox(height: CommonDimens.s2),
        CommonSwitch(label: 'On', initialState: true, onStateChanged: (_) {}),
        _label('Checkbox', context),
        CommonCheckbox(
          state: false,
          onStateChanged: (_) {},
          text: Text('Unchecked'),
        ),
        const SizedBox(height: CommonDimens.s2),
        CommonCheckbox(
          state: true,
          onStateChanged: (_) {},
          text: Text('Checked'),
        ),
      ],
    );
  }

  // ── Inputs ───────────────────────────────────────────────────────────

  Widget _inputsSection(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _label('PIN Input', context),
        CommonPinput(
          enabled: true,
          hasError: false,
          isSuccess: false,
          onCompleted: (_) {},
        ),
        _label('PIN Input — Error', context),
        CommonPinput(
          enabled: true,
          hasError: true,
          isSuccess: false,
          errorMessage: 'Invalid code',
          onCompleted: (_) {},
        ),
        _label('PIN Input — Success', context),
        CommonPinput(
          enabled: false,
          hasError: false,
          isSuccess: true,
          onCompleted: (_) {},
        ),
        _label('Segmented Control', context),
        CommonSegmentedControl<String>(
          segments: const {'a': 'Passport', 'b': 'National ID', 'c': 'Licence'},
          selectedValue: 'a',
          onValueChanged: (_) {},
        ),
      ],
    );
  }

  // ── Cards & Tiles ────────────────────────────────────────────────────

  Widget _cardsSection(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _label('Amount Display', context),
        CommonAmountDisplay(
          amount: 124050,
          onSendPressed: () {},
          onDepositPressed: () {},
          onRefreshPressed: () {},
        ),
        _label('Debit Card Mini', context),
        CommonDebitCardMini(
          title: 'Wiremit Visa',
          subtitle: '•••• 4417',
          cardInWallet: false,
          onVerifyPressed: () {},
        ),
        _label('Debit Card Mini — In Wallet', context),
        CommonDebitCardMini(
          title: 'Wiremit Visa',
          subtitle: '•••• 4417',
          cardInWallet: true,
          onVerifyPressed: null,
        ),
        _label('Activity List Tile', context),
        CommonActivityListTile(
          fullName: 'Tariro Moyo',
          amount: 10000,
          activityType: ActivityType.debit,
          activityStatus: ActivityStatus.pending,
          timestamp: DateTime.now(),
        ),
        const SizedBox(height: CommonDimens.s2),
        CommonActivityListTile(
          fullName: 'Grace Ndlovu',
          amount: 25000,
          activityType: ActivityType.credit,
          activityStatus: ActivityStatus.paid,
          timestamp: DateTime.now().subtract(const Duration(days: 2)),
        ),
        _label('Photo Review Card', context),
        CommonPhotoReviewCard(
          thumbnail: Image.asset(
            'assets/placeholder/camera-preview.png',
            package: 'common_ui',
            fit: BoxFit.cover,
          ),
          title: 'Passport photo page',
          subtitle: 'Clear and readable',
          onRetakePressed: () {},
        ),
        _label('Verify Identity Card', context),
        CommonVerifyIdentityCard(onStartPressed: () {}),
        _label('Dashed Container', context),
        CommonDashedContainer(
          prefix: CommonIcon(
            CommonIcons.shieldCheck,
            color: context.theme.colors.foregroundMuted,
          ),
          text: 'Your photos are encrypted on this phone.',
        ),
      ],
    );
  }

  // ── Navigation ───────────────────────────────────────────────────────

  Widget _navigationSection(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _label('Stepper — Step 1', context),
        CommonStepper(totalSteps: 3, currentStep: 0),
        _label('Stepper — Step 2', context),
        CommonStepper(totalSteps: 3, currentStep: 1),
        _label('Stepper — Step 3', context),
        CommonStepper(totalSteps: 3, currentStep: 2),
        _label('Initials Avatar', context),
        Row(
          children: [
            CommonInitialsAvatar(fullName: 'Rudo Moyo'),
            SizedBox(width: CommonDimens.s3),
            CommonInitialsAvatar(fullName: 'Tariro Makoni'),
            SizedBox(width: CommonDimens.s3),
            CommonInitialsAvatar(fullName: 'Grace N'),
          ],
        ),
      ],
    );
  }

  // ── Camera ───────────────────────────────────────────────────────────

  Widget _cameraSection(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _label('Document Frame (placeholder)', context),
        CommonCameraWidget.document(
          child: Image.asset(
            'assets/placeholder/camera-preview.png',
            package: 'common_ui',
            fit: BoxFit.cover,
          ),
        ),
        _label('Face Oval — 0% progress', context),
        CommonFaceOvalWidget(
          progress: 0.0,
          child: Image.asset(
            'assets/placeholder/selfie-preview.png',
            package: 'common_ui',
            fit: BoxFit.cover,
          ),
        ),
        _label('Face Oval — 60% progress', context),
        CommonFaceOvalWidget(
          progress: 0.6,
          child: Image.asset(
            'assets/placeholder/selfie-preview.png',
            package: 'common_ui',
            fit: BoxFit.cover,
          ),
        ),
      ],
    );
  }

  // ── Misc ─────────────────────────────────────────────────────────────

  Widget _miscSection(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _label('Skeleton Loader', context),
        CommonSkeleton(enabled: true, child: CommonActivityListTile.skeleton()),
        const SizedBox(height: CommonDimens.s2),
        CommonSkeleton(enabled: true, child: CommonAmountDisplay.skeleton()),
      ],
    );
  }
}
