import 'package:material_ui/material_ui.dart';

import '../../theme/common_dimens.dart';
import '../../theme/common_theme.dart';
import '../../theme/common_typography.dart';

class CommonStepper extends StatelessWidget {
  final int totalSteps;
  final int currentStep;

  /// A step progress indicator showing the current step in a multi-step flow.
  /// Renders as a row of coloured bars matching the design in the identity verification flow.
  const CommonStepper({
    super.key,
    required this.totalSteps,
    required this.currentStep,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.theme.colors;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          children: List.generate(totalSteps, (index) {
            final isCompleted = index < currentStep;
            final isCurrent = index == currentStep;

            return Expanded(
              child: Padding(
                padding: EdgeInsets.only(
                  right: index < totalSteps - 1 ? CommonDimens.s1 : 0,
                ),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  curve: Curves.easeOut,
                  height: 4,
                  decoration: BoxDecoration(
                    color: (isCompleted || isCurrent)
                        ? colors.primary
                        : colors.borderSubtle,
                    borderRadius: CommonDimens.rFull,
                  ),
                ),
              ),
            );
          }),
        ),
        const SizedBox(height: CommonDimens.s2),
        Text(
          'Step ${currentStep + 1} of $totalSteps: ${_stepLabel(currentStep)}',
          style: CommonTypography.caption1.copyWith(
            color: colors.foregroundMuted,
          ),
        ),
      ],
    );
  }

  /// Override this per-use if needed; default labels match the identity verification flow
  static String _stepLabel(int step) {
    switch (step) {
      case 0:
        return 'Identity document';
      case 1:
        return 'Liveness';
      case 2:
        return 'Review';
      default:
        return '';
    }
  }
}
