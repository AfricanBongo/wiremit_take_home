import 'package:material_ui/material_ui.dart';

import '../../theme/common_dimens.dart';
import '../../theme/common_theme.dart';
import '../buttons/common_plain_button.dart';

/// Card for the review screen showing a captured photo thumbnail with a retake button.
/// Used for both the document and selfie review items.
class CommonPhotoReviewCard extends StatelessWidget {
  final Widget thumbnail;
  final String title;
  final String subtitle;
  final VoidCallback? onRetakePressed;

  const CommonPhotoReviewCard({
    super.key,
    required this.thumbnail,
    required this.title,
    required this.subtitle,
    this.onRetakePressed,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.theme.colors;
    final textStyles = context.theme.textStyles;

    return Container(
      padding: const EdgeInsets.all(CommonDimens.s3),
      decoration: BoxDecoration(
        color: colors.primarySoft,
        borderRadius: CommonDimens.r3,
      ),
      child: Row(
        children: [
          // Thumbnail
          ClipRRect(
            borderRadius: CommonDimens.r2,
            child: SizedBox(
              width: 64,
              height: 64,
              child: thumbnail,
            ),
          ),
          const SizedBox(width: CommonDimens.s3),

          // Title and subtitle
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: textStyles.body2.copyWith(color: colors.textPrimary),
                ),
                const SizedBox(height: CommonDimens.s1),
                Text(
                  subtitle,
                  style: textStyles.caption1.copyWith(
                    color: colors.foregroundMuted,
                  ),
                ),
              ],
            ),
          ),

          // Retake button
          CommonPlainButton(
            text: 'Retake',
            onPressed: onRetakePressed,
          ),
        ],
      ),
    );
  }
}
