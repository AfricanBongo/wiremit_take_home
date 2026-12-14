import 'package:common_ui/common_ui.dart';
import 'package:common_ui/components/chips/common_status_chip.dart';
import 'package:common_ui/components/misc/common_initials_avatar.dart';
import 'package:material_ui/material_ui.dart';

enum ActivityType { credit, debit }

enum ActivityStatus { pending, paid, failed, cancelled }

class CommonActivityListTile extends StatelessWidget {
  final String fullName;
  final int amount;
  final ActivityType activityType;
  final ActivityStatus activityStatus;
  final DateTime timestamp;
  final bool _skeleton;

  const CommonActivityListTile({
    super.key,
    required this.fullName,
    required this.amount,
    required this.activityType,
    required this.activityStatus,
    required this.timestamp,
  }) : _skeleton = false;

  CommonActivityListTile.skeleton({super.key})
      : fullName = '',
        amount = 0,
        activityType = ActivityType.debit,
        activityStatus = ActivityStatus.paid,
        timestamp = DateTime(2000),
        _skeleton = true;

  @override
  Widget build(BuildContext context) {
    if (_skeleton) return _buildSkeleton();

    final CommonChipStatus? trailingSubtitle;
    final String statusLabel = activityStatus.name.substring(0, 1).toUpperCase() + activityStatus.name.substring(1);

    if (activityStatus != ActivityStatus.paid) {
      trailingSubtitle = switch (activityStatus) {
        ActivityStatus.pending => CommonChipStatus.warning,
        ActivityStatus.failed => CommonChipStatus.error,
        ActivityStatus.cancelled => CommonChipStatus.error,
        ActivityStatus.paid => CommonChipStatus.success,
      };
    } else {
      trailingSubtitle = null;
    }

    return ListTile(
      contentPadding: EdgeInsets.zero,
      visualDensity: VisualDensity.comfortable,
      leading: SizedBox(
        height: 48,
        width: 48,
        child: Stack(
          children: [
            CommonInitialsAvatar(fullName: fullName),
            Align(
              alignment: Alignment.bottomRight,
              child: ActivityTypeIndicator(activityType: activityType),
            ),
          ],
        ),
      ),
      title: Text(
        NameFormatter.firstNameLastNameInitial(fullName),
        style: context.theme.textStyles.body1.copyWith(
          color: context.theme.colors.textPrimary,
        ),
      ),
      subtitle: Text(
        DateTimeFormatter.toStringFromNow(timestamp),
        style: context.theme.textStyles.caption1.copyWith(
          color: context.theme.colors.textSecondary,
        ),
      ),

      trailing: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Text(
            CurrencyFormatter.format(
                amount, isNegative: activityType == ActivityType.debit),
            style: context.theme.textStyles.body2.copyWith(
              color: context.theme.colors.textPrimary,
            ),
          ),

          if (activityStatus != ActivityStatus.paid)
            CommonStatusChip(label: statusLabel, status: trailingSubtitle!),
        ],
      ),
    );
  }

  Widget _buildSkeleton() {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 10),
      child: Row(
        children: [
          CommonBone.circle(size: 48),
          SizedBox(width: 12),
          Expanded(child: CommonBone(width: double.infinity, height: 14)),
          SizedBox(width: 12),
          CommonBone(width: 80, height: 14),
        ],
      ),
    );
  }
}

class ActivityTypeIndicator extends StatelessWidget {
  final ActivityType activityType;

  const ActivityTypeIndicator({super.key, required this.activityType});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 16,
      width: 16,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: activityType == ActivityType.credit
            ? context.theme.colors.warning
            : context.theme.colors.surface,
        border: BoxBorder.all(color: context.theme.colors.border),
      ),
      child: CommonIcon(
        activityType == ActivityType.credit
            ? CommonIcons.arrowDownLeft
            : CommonIcons.arrowUpRight,
        size: 12,
        color: activityType == ActivityType.credit
            ? context.theme.colors.onWarning
            : context.theme.colors.foreground,
      ),
    );
  }
}
