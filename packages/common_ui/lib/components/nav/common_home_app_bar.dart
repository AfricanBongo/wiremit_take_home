import 'dart:ui';

import 'package:material_ui/material_ui.dart';

import '../../anim/common_skeleton.dart';
import '../../icons/common_icons.dart';
import '../../theme/common_dimens.dart';
import '../../theme/common_theme.dart';
import '../../utils/formatters.dart';
import '../buttons/common_buttons.dart';

class CommonHomeAppBar extends StatelessWidget implements PreferredSizeWidget {
  final BuildContext parentContext;
  final String firstName;
  final ImageProvider profileImageProvider;
  final VoidCallback? onDebugPressed;
  final bool _skeleton;

  const CommonHomeAppBar({
    super.key,
    required this.parentContext,
    required this.firstName,
    required this.profileImageProvider,
    this.onDebugPressed,
  }) : _skeleton = false;

  const CommonHomeAppBar.skeleton({super.key, required this.parentContext})
    : firstName = '',
      profileImageProvider = const AssetImage(
        'assets/images/profile_picture.png',
      ),
      onDebugPressed = null,
      _skeleton = true;

  @override
  Size get preferredSize => const Size.fromHeight(88);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      automaticallyImplyLeading: false,
      toolbarHeight: 0,
      elevation: 0,
      scrolledUnderElevation: 0,
      backgroundColor: Colors.white.withValues(alpha: 0.1),
      surfaceTintColor: Colors.transparent,
      animateColor: false,
      foregroundColor: parentContext.theme.colors.textPrimary,
      flexibleSpace: ClipRect(
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
          child: Container(color: Colors.transparent),
        ),
      ),
      bottom: PreferredSize(
        preferredSize: const Size.fromHeight(88),
        child: Align(
          alignment: Alignment.topCenter,
          child: Padding(
            padding: const EdgeInsets.all(CommonDimens.pScreen),
            child: _skeleton ? _buildSkeleton() : _buildContent(),
          ),
        ),
      ),
    );
  }

  Widget _buildContent() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        CircleAvatar(maxRadius: 24, foregroundImage: profileImageProvider),
        SizedBox(width: CommonDimens.s2),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '${GreetingFormatter.greeting()},',
              style: parentContext.theme.textStyles.caption1.copyWith(
                color: parentContext.theme.colors.textSecondary,
              ),
            ),
            Text(
              firstName,
              style: parentContext.theme.textStyles.heading.copyWith(
                color: parentContext.theme.colors.textPrimary,
              ),
            ),
          ],
        ),
        Spacer(),
        CommonSecondaryButton.icon(
          icon: CommonIcons.bugBeetle,
          size: CommonButtonSize.small,
          onPressed: onDebugPressed ?? () {},
        ),
      ],
    );
  }

  Widget _buildSkeleton() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        CommonBone.circle(size: 48),
        SizedBox(width: CommonDimens.s2),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CommonBone(width: 80, height: 10),
            SizedBox(height: CommonDimens.s2),
            CommonBone(width: 100, height: 16),
          ],
        ),
        Spacer(),
        CommonBone.circle(size: 40),
      ],
    );
  }
}
