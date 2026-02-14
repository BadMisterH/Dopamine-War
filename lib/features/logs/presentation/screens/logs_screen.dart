import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:dopamine_war/core/theme/app_colors.dart';
import 'package:dopamine_war/core/theme/app_typography.dart';
import 'package:dopamine_war/core/widgets/status_badge.dart';
import 'package:dopamine_war/core/widgets/interception_list_item.dart';
import 'package:dopamine_war/features/logs/presentation/providers/logs_provider.dart';

class LogsScreen extends ConsumerWidget {
  const LogsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final logsAsync = ref.watch(logsProvider);

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 16),
              child: Row(
                children: [
                  Text(
                    'INTERCEPTION_LOGS',
                    style: AppTypography.sectionLabel.copyWith(
                      color: AppColors.textSecondary,
                    ),
                  ),
                  const SizedBox(width: 12),
                  const StatusBadge(label: 'RECORDING'),
                ],
              ),
            ),

            // Divider
            Container(
              height: 1,
              color: AppColors.border,
            ),

            // List
            Expanded(
              child: logsAsync.when(
                data: (events) {
                  if (events.isEmpty) {
                    return Center(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.inbox_outlined,
                              size: 48, color: AppColors.textTertiary),
                          const SizedBox(height: 12),
                          Text(
                            'NO_LOGS_RECORDED',
                            style: AppTypography.codeBadge,
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'Interceptions will appear here',
                            style: AppTypography.listSubtitle,
                          ),
                        ],
                      ),
                    );
                  }

                  return ListView.builder(
                    padding: const EdgeInsets.only(top: 8),
                    itemCount: events.length,
                    itemBuilder: (context, index) {
                      return InterceptionListItem(event: events[index]);
                    },
                  );
                },
                loading: () => const Center(
                  child: CircularProgressIndicator(color: AppColors.primary),
                ),
                error: (error, _) => Center(
                  child: Text(
                    'ERROR: $error',
                    style: AppTypography.codeBadge
                        .copyWith(color: AppColors.danger),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
