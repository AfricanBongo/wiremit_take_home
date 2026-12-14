// Map objects that are associated with widgets in the presentation layer.
import 'package:common_ui/components/misc/common_activity_list_tile.dart';
import 'package:wiremit_take_home/features/dashboard/model/activity_item_model.dart';

extension TransactionTypeMapper on TransactionType {
  ActivityType toActivityType() {
    return switch (this) {
      TransactionType.deposit => ActivityType.credit,
      TransactionType.transfer => ActivityType.debit,
    };
  }
}

extension TransactionStatusMapper on TransactionStatus {
  ActivityStatus toActivityStatus() {
    return switch (this) {
      TransactionStatus.pending => ActivityStatus.pending,
      TransactionStatus.paid => ActivityStatus.paid,
      TransactionStatus.failed => ActivityStatus.failed,
      TransactionStatus.cancelled => ActivityStatus.cancelled,
    };
  }
}