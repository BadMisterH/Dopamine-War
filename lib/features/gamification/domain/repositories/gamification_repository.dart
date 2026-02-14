import 'package:dopamine_war/features/gamification/domain/entities/player_profile.dart';
import 'package:dopamine_war/features/gamification/domain/entities/xp_transaction.dart';

abstract class GamificationRepository {
  Future<PlayerProfile> getPlayerProfile();
  Future<void> savePlayerProfile(PlayerProfile profile);
  Future<void> addXpTransaction(XpTransaction transaction);
  Future<List<XpTransaction>> getRecentTransactions({int limit = 10});
  Future<void> resetProfile();
}
