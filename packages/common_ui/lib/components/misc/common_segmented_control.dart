import 'package:cupertino_ui/cupertino_ui.dart';

import '../../theme/common_dimens.dart';
import '../../theme/common_theme.dart';

/// Styled Cupertino segmented control that follows our design system.
/// Uses pill-shaped segments with the primary fill for the selected item.
class CommonSegmentedControl<T extends Object> extends StatelessWidget {
  final Map<T, String> segments;
  final T selectedValue;
  final ValueChanged<T> onValueChanged;

  const CommonSegmentedControl({
    super.key,
    required this.segments,
    required this.selectedValue,
    required this.onValueChanged,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.theme.colors;
    final textStyles = context.theme.textStyles;

    return SizedBox(
      width: double.infinity,
      child: CupertinoSlidingSegmentedControl<T>(
        groupValue: selectedValue,
        onValueChanged: (value) {
          if (value != null) onValueChanged(value);
        },
        backgroundColor: colors.surfaceSoft,
        thumbColor: colors.primary,
        padding: const EdgeInsets.all(CommonDimens.s1),
        children: segments.map((key, label) {
          final isSelected = key == selectedValue;
          return MapEntry(
            key,
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: CommonDimens.s4,
                vertical: CommonDimens.s2,
              ),
              child: Text(
                label,
                style: textStyles.caption1.copyWith(
                  color: isSelected ? colors.onPrimary : colors.foreground,
                ),
              ),
            ),
          );
        }),
      ),
    );
  }
}
