import 'package:material_ui/material_ui.dart';

import '../../icons/common_icon.dart';
import '../../icons/common_icons.dart';
import '../../theme/common_theme.dart';
import '../buttons/common_plain_button.dart';
import 'common_dashed_container.dart';

class CommonVerifyIdentityCard extends StatelessWidget {
  final VoidCallback? onStartPressed;

  const CommonVerifyIdentityCard({super.key, this.onStartPressed});

  @override
  Widget build(BuildContext context) {
    return CommonDashedContainer(
      prefix: CommonIcon(
        CommonIcons.sealQuestion,
        color: context.theme.colors.error,
      ),
      text: 'Verify your identity to unlock your card',
      trailing: CommonPlainButton(
        text: 'Start',
        onPressed: onStartPressed,
      ),
    );
  }
}
