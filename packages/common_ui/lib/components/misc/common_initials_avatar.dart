import 'package:material_ui/material_ui.dart';

import '../../theme/common_theme.dart';
import '../../utils/formatters.dart';

class CommonInitialsAvatar extends StatelessWidget {
  final String fullName;

  const CommonInitialsAvatar({super.key, required this.fullName});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 48,
      width: 48,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: context.theme.colors.surface,
      ),
      child: Text(
        NameFormatter.initials(fullName),
        style: context.theme.textStyles.body1,
        textAlign: TextAlign.center,
        // Disregard line-heights so that text is truly centered.
        textHeightBehavior: TextHeightBehavior(
          applyHeightToFirstAscent: false,
          applyHeightToLastDescent: false,
        ),
      ),
    );
  }
}
