import 'package:material_ui/material_ui.dart';

import '../../icons/common_icon.dart';
import '../../icons/common_icons.dart';
import '../../theme/common_theme.dart';

class CommonNavBar extends StatelessWidget {
  final int selectedIndex;

  /// Callback for when a navigation item is tapped. The index of the tapped item is passed as an argument.
  ///
  /// 0 - Home
  ///
  /// 1 - Cards
  ///
  /// 2 - Activity
  ///
  /// 3 - Profile
  final void Function(int value)? onTap;

  const CommonNavBar({super.key, this.selectedIndex = 0, this.onTap});

  @override
  Widget build(BuildContext context) {
    iconColor(int index) => selectedIndex == index
        ? context.theme.colors.primary
        : context.theme.colors.foregroundMuted;

    // The styling for this is defined in common_theme.dart
    return BottomNavigationBar(
      currentIndex: selectedIndex,
      onTap: onTap,
      items: [
        BottomNavigationBarItem(
          icon: CommonIcon(CommonIcons.house, color: iconColor(0)),
          label: 'Home',
          semanticsLabel: 'Go to home screen',
        ),
        BottomNavigationBarItem(
          icon: CommonIcon(CommonIcons.cardholder, color: iconColor(1)),
          label: 'Cards',
          semanticsLabel: 'Go to cards screen',
        ),
        BottomNavigationBarItem(
          icon: CommonIcon(CommonIcons.clockCounterClockwise, color: iconColor(2)),
          label: 'Activity',
          semanticsLabel: 'Go to activity screen',
        ),
        BottomNavigationBarItem(
          icon: CommonIcon(CommonIcons.user, color: iconColor(3)),
          label: 'Profile',
          semanticsLabel: 'Go to profile screen',
        ),
      ],
      elevation: 24,
      backgroundColor: context.theme.colors.background,
      selectedItemColor: context.theme.colors.primary,
      unselectedItemColor: context.theme.colors.foregroundMuted,
      showSelectedLabels: true,
      showUnselectedLabels: true,
      type: BottomNavigationBarType.fixed,
      selectedLabelStyle: context.theme.textStyles.caption1.copyWith(
        color: context.theme.colors.primary,
      ),
      unselectedLabelStyle: context.theme.textStyles.caption1.copyWith(
        color: context.theme.colors.foregroundMuted,
      ),
    );
  }
}
