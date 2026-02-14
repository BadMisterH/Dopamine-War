import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:dopamine_war/core/theme/app_theme.dart';
import 'package:dopamine_war/features/navigation/presentation/screens/main_shell.dart';
import 'package:dopamine_war/features/gamification/data/models/player_profile_model.dart';
import 'package:dopamine_war/features/gamification/data/models/xp_transaction_model.dart';
import 'package:dopamine_war/features/interception/data/models/interception_event_model.dart';
import 'package:dopamine_war/features/settings/data/models/app_settings_model.dart';
import 'package:dopamine_war/features/settings/presentation/providers/settings_provider.dart';
import 'package:dopamine_war/l10n/app_localizations.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Hive.initFlutter();

  Hive.registerAdapter(PlayerProfileModelAdapter());
  Hive.registerAdapter(XpTransactionModelAdapter());
  Hive.registerAdapter(InterceptionEventModelAdapter());
  Hive.registerAdapter(AppSettingsModelAdapter());

  runApp(
    const ProviderScope(
      child: DopamineWarApp(),
    ),
  );
}

class DopamineWarApp extends ConsumerWidget {
  const DopamineWarApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final locale = ref.watch(localeProvider);

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Dopamine War',
      theme: AppTheme.darkTheme,
      locale: locale,
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: const [
        Locale('en'),
        Locale('fr'),
      ],
      home: const MainShell(),
    );
  }
}
