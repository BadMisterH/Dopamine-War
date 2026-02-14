import 'package:dopamine_war/features/gamification/domain/entities/player_profile.dart';
import 'package:dopamine_war/features/gamification/domain/entities/xp_transaction.dart';
import 'package:dopamine_war/features/gamification/domain/repositories/gamification_repository.dart';
import 'package:dopamine_war/features/gamification/data/datasources/gamification_local_datasource.dart';
import 'package:dopamine_war/features/gamification/data/models/player_profile_model.dart';
import 'package:dopamine_war/features/gamification/data/models/xp_transaction_model.dart';

class GamificationRepositoryImpl implements GamificationRepository {
  final GamificationLocalDataSource localDataSource;

  GamificationRepositoryImpl(this.localDataSource);

  @override
  Future<PlayerProfile> getPlayerProfile() async {
    final model = await localDataSource.getPlayerProfile();
    return model?.toEntity() ?? PlayerProfile.initial();
  }

  @override
  Future<void> savePlayerProfile(PlayerProfile profile) async {
    final model = PlayerProfileModel.fromEntity(profile);
    await localDataSource.savePlayerProfile(model);
  }

  @override
  Future<void> addXpTransaction(XpTransaction transaction) async {
    final model = XpTransactionModel.fromEntity(transaction);
    await localDataSource.addXpTransaction(model);
  }

  @override
  Future<List<XpTransaction>> getRecentTransactions({int limit = 10}) async {
    final models = await localDataSource.getRecentTransactions(limit: limit);
    return models.map((model) => model.toEntity()).toList();
  }

  @override
  Future<void> resetProfile() async {
    await localDataSource.clearAllData();
    await savePlayerProfile(PlayerProfile.initial());
  }
}
