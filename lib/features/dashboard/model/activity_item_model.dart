import 'package:common_ui/utils/formatters.dart';
import 'package:equatable/equatable.dart';

class ActivityItemModel with Equatable {
  final String transactionId;
  final String firstName;
  final String lastName;
  final int amount;
  final TransactionType transactionType;
  final TransactionStatus status;
  final DateTime time;


  const ActivityItemModel({
    required this.transactionId,
    required this.firstName,
    required this.lastName,
    required this.amount,
    required this.transactionType,
    required this.status,
    required this.time,
  });

  String get formattedAmount =>
    CurrencyFormatter.format(
      amount,
      isNegative: transactionType == TransactionType.transfer,
    );

  String get formattedTime =>
      DateTimeFormatter.formatActivity(
        time,
      );

  @override
  List<Object?> get props => [
    transactionId,
    firstName,
    lastName,
    amount,
    transactionType,
    status,
    time,
  ];

}

enum TransactionType {
  deposit,
  transfer;

  static TransactionType from(String value) {
    switch (value) {
      case 'deposit':
        return TransactionType.deposit;
      case 'transfer':
        return TransactionType.transfer;
      default:
        throw ArgumentError('Invalid transaction type');
    }
  }
}

enum TransactionStatus {
  pending,
  paid,
  failed,
  cancelled;

  static TransactionStatus from(String value) {
    switch (value) {
      case 'pending':
        return TransactionStatus.pending;
      case 'paid':
        return TransactionStatus.paid;
      case 'failed':
        return TransactionStatus.failed;
      case 'cancelled':
        return TransactionStatus.cancelled;
      default:
        throw ArgumentError('Invalid transaction status');
    }
  }
}
