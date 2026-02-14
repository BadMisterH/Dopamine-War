import 'package:equatable/equatable.dart';

enum TransactionType {
  resist,
  replace,
  continueAnyway,
  levelUp,
  levelDown,
}

class XpTransaction extends Equatable {
  final String id;
  final int xpChange;
  final TransactionType type;
  final String? reason;
  final DateTime timestamp;

  const XpTransaction({
    required this.id,
    required this.xpChange,
    required this.type,
    this.reason,
    required this.timestamp,
  });

  bool get isGain => xpChange > 0;
  bool get isLoss => xpChange < 0;

  @override
  List<Object?> get props => [id, xpChange, type, reason, timestamp];
}
