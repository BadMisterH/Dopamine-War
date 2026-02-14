import 'package:hive/hive.dart';
import 'package:dopamine_war/core/constants/storage_keys.dart';
import 'package:dopamine_war/features/gamification/data/models/player_profile_model.dart';
import 'package:dopamine_war/features/gamification/data/models/xp_transaction_model.dart';

class GamificationLocalDataSource {
  Future<PlayerProfileModel?> getPlayerProfile() async {
    final box = await Hive.openBox<PlayerProfileModel>(StorageKeys.playerProfileBox);
    return box.get(StorageKeys.playerProfileKey);
  }

  Future<void> savePlayerProfile(PlayerProfileModel profile) async {
    final box = await Hive.openBox<PlayerProfileModel>(StorageKeys.playerProfileBox);
    await box.put(StorageKeys.playerProfileKey, profile);
  }

  Future<void> addXpTransaction(XpTransactionModel transaction) async {
    final box = await Hive.openBox<XpTransactionModel>(StorageKeys.xpTransactionsBox);
    await box.add(transaction);
  }

  Future<List<XpTransactionModel>> getRecentTransactions({int limit = 10}) async {
    final box = await Hive.openBox<XpTransactionModel>(StorageKeys.xpTransactionsBox);
    final transactions = box.values.toList();
    transactions.sort((a, b) => b.timestamp.compareTo(a.timestamp));
    return transactions.take(limit).toList();
  }

  Future<void> clearAllData() async {
    final profileBox = await Hive.openBox<PlayerProfileModel>(StorageKeys.playerProfileBox);
    final transactionsBox = await Hive.openBox<XpTransactionModel>(StorageKeys.xpTransactionsBox);
    await profileBox.clear();
    await transactionsBox.clear();
  }
}
