import 'package:hive/hive.dart';
import 'package:dopamine_war/features/gamification/domain/entities/xp_transaction.dart';

part 'xp_transaction_model.g.dart';

@HiveType(typeId: 1)
class XpTransactionModel extends HiveObject {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final int xpChange;

  @HiveField(2)
  final int transactionTypeIndex;

  @HiveField(3)
  final String? reason;

  @HiveField(4)
  final DateTime timestamp;

  XpTransactionModel({
    required this.id,
    required this.xpChange,
    required this.transactionTypeIndex,
    this.reason,
    required this.timestamp,
  });

  factory XpTransactionModel.fromEntity(XpTransaction transaction) {
    return XpTransactionModel(
      id: transaction.id,
      xpChange: transaction.xpChange,
      transactionTypeIndex: transaction.type.index,
      reason: transaction.reason,
      timestamp: transaction.timestamp,
    );
  }

  XpTransaction toEntity() {
    return XpTransaction(
      id: id,
      xpChange: xpChange,
      type: TransactionType.values[transactionTypeIndex],
      reason: reason,
      timestamp: timestamp,
    );
  }
}
