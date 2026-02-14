import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:dopamine_war/core/theme/app_colors.dart';
import 'package:dopamine_war/core/theme/app_typography.dart';
import 'package:dopamine_war/core/constants/app_constants.dart';
import 'package:dopamine_war/core/widgets/cyber_card.dart';
import 'package:dopamine_war/core/widgets/system_footer.dart';
import 'package:dopamine_war/features/gamification/domain/usecases/calculate_xp_gain.dart';
import 'package:dopamine_war/features/gamification/presentation/providers/player_profile_provider.dart';
import 'package:dopamine_war/features/interception/presentation/providers/interception_state_provider.dart';
import 'package:dopamine_war/features/interception/presentation/providers/reflection_timer_provider.dart';
import 'package:dopamine_war/features/interception/presentation/providers/interception_stats_provider.dart';

class InterceptionScreen extends ConsumerStatefulWidget {
  const InterceptionScreen({super.key});

  @override
  ConsumerState<InterceptionScreen> createState() => _InterceptionScreenState();
}

class _InterceptionScreenState extends ConsumerState<InterceptionScreen> {
  @override
  Widget build(BuildContext context) {
    final playerProfileAsync = ref.watch(playerProfileProvider);
    final screenStats = ref.watch(interceptionScreenStatsProvider);

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            children: [
              const SizedBox(height: 16),

              // Header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Container(
                        width: 8,
                        height: 8,
                        decoration: BoxDecoration(
                          color: AppColors.warning,
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: AppColors.warning.withValues(alpha: 0.5),
                              blurRadius: 6,
                              spreadRadius: 2,
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 10),
                      Text(
                        'INTERCEPTION_ACTIVE',
                        style: AppTypography.sectionLabel.copyWith(
                          color: AppColors.warning,
                        ),
                      ),
                    ],
                  ),
                  IconButton(
                    onPressed: () => Navigator.of(context).pop(),
                    icon: const Icon(Icons.close_rounded,
                        color: AppColors.textSecondary, size: 22),
                  ),
                ],
              ),

              const SizedBox(height: 12),

              // Score display
              playerProfileAsync.when(
                data: (profile) => CyberCard(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 20, vertical: 14),
                  borderColor: AppColors.warning.withValues(alpha: 0.3),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('IDENTITY_SCORE', style: AppTypography.statLabel),
                      Text(
                        '${profile.totalXp.clamp(0, 1000)}/1000',
                        style: AppTypography.codeBadge.copyWith(
                          color: AppColors.primary,
                        ),
                      ),
                    ],
                  ),
                ),
                loading: () => const SizedBox.shrink(),
                error: (_, _) => const SizedBox.shrink(),
              ),

              const SizedBox(height: 32),

              // Warning icon
              Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  color: AppColors.warning.withValues(alpha: 0.1),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.warning_amber_rounded,
                  color: AppColors.warning,
                  size: 44,
                ),
              ),

              const SizedBox(height: 24),

              // Main question
              Text(
                'Are you sure you\nwant to proceed?',
                style: AppTypography.scoreDisplay.copyWith(
                  fontSize: 28,
                  color: AppColors.primary,
                  height: 1.3,
                ),
                textAlign: TextAlign.center,
              ),

              const SizedBox(height: 12),

              Text(
                'PROTOCOL_VIOLATION_DETECTED\nDOPAMINE_REQUEST_INTERCEPTED',
                style: AppTypography.codeBadge.copyWith(
                  color: AppColors.textTertiary,
                  height: 1.5,
                ),
                textAlign: TextAlign.center,
              ),

              const SizedBox(height: 28),

              // Stats row
              screenStats.when(
                data: (stats) => Row(
                  children: [
                    Expanded(
                      child: CyberCard(
                        padding: const EdgeInsets.all(14),
                        child: Column(
                          children: [
                            Text(
                              _formatDuration(stats.timeSinceLastUse),
                              style: AppTypography.statValue.copyWith(
                                fontSize: 20,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text('TIME_SINCE_LAST',
                                style: AppTypography.statLabel),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: CyberCard(
                        padding: const EdgeInsets.all(14),
                        child: Column(
                          children: [
                            Text(
                              stats.opensToday.toString(),
                              style: AppTypography.statValue.copyWith(
                                fontSize: 20,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text('OPENS_TODAY',
                                style: AppTypography.statLabel),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: CyberCard(
                        padding: const EdgeInsets.all(14),
                        child: Column(
                          children: [
                            Text(
                              '${stats.estimatedCostMinutes}m',
                              style: AppTypography.statValue.copyWith(
                                fontSize: 20,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text('EST._COST',
                                style: AppTypography.statLabel),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
                loading: () => const SizedBox(height: 80),
                error: (_, _) => const SizedBox.shrink(),
              ),

              const SizedBox(height: 32),

              // RESIST button
              SizedBox(
                width: double.infinity,
                height: 56,
                child: ElevatedButton.icon(
                  onPressed: () => _showReflectionSheet(context),
                  icon: const Icon(Icons.check_rounded, size: 22),
                  label: Text(
                    'RESIST',
                    style: AppTypography.buttonLabel.copyWith(
                      color: AppColors.background,
                    ),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    foregroundColor: AppColors.background,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                    elevation: 0,
                  ),
                ),
              ),

              const SizedBox(height: 12),

              // SET 5M TIMER
              SizedBox(
                width: double.infinity,
                height: 48,
                child: OutlinedButton(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: const Text('5M TIMER SET'),
                        backgroundColor:
                            AppColors.primary.withValues(alpha: 0.9),
                      ),
                    );
                    Navigator.of(context).pop();
                  },
                  style: OutlinedButton.styleFrom(
                    side: const BorderSide(color: AppColors.primary),
                    foregroundColor: AppColors.primary,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  child: Text(
                    'SET 5M TIMER',
                    style: AppTypography.buttonLabel.copyWith(
                      color: AppColors.primary,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 16),

              // Proceed anyway
              TextButton(
                onPressed: () => _handleChoice(UserChoice.continueAnyway),
                child: Text(
                  'PROCEED ANYWAY \u2192',
                  style: AppTypography.codeBadge.copyWith(
                    color: AppColors.danger,
                    letterSpacing: 1.5,
                  ),
                ),
              ),

              const SizedBox(height: 8),
              const SystemFooter(
                  message: 'SYSTEM: AWAITING CONSCIOUS DECISION'),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }

  String _formatDuration(Duration d) {
    if (d.inHours > 0) {
      return '${d.inHours}h ${d.inMinutes.remainder(60)}m';
    }
    if (d.inMinutes > 0) {
      return '${d.inMinutes}m';
    }
    return '${d.inSeconds}s';
  }

  void _showReflectionSheet(BuildContext context) {
    final textController = TextEditingController();

    ref.read(reflectionTimerProvider.notifier).start();
    ref.read(interceptionStateProvider.notifier).updateReflectionText('');

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.backgroundCard,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (sheetContext) {
        return Consumer(
          builder: (context, ref, _) {
            final interceptionState = ref.watch(interceptionStateProvider);
            final elapsed = ref.watch(reflectionTimerProvider);

            ref.listen(reflectionTimerProvider, (previous, next) {
              ref
                  .read(interceptionStateProvider.notifier)
                  .updateElapsedTime(next);
            });

            final remainingSeconds =
                (AppConstants.minimumReflectionTimeSeconds -
                        elapsed.inSeconds)
                    .clamp(0, AppConstants.minimumReflectionTimeSeconds);
            final canSubmit = interceptionState.canSubmit;

            return Padding(
              padding: EdgeInsets.only(
                left: 24,
                right: 24,
                top: 24,
                bottom: MediaQuery.of(context).viewInsets.bottom + 24,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Handle bar
                  Center(
                    child: Container(
                      width: 40,
                      height: 4,
                      decoration: BoxDecoration(
                        color: AppColors.textTertiary,
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),

                  Text(
                    'REFLECTION_PROTOCOL',
                    style: AppTypography.sectionLabel.copyWith(
                      color: AppColors.primary,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Take a moment to reflect before confirming',
                    style: AppTypography.codeBadge,
                  ),

                  const SizedBox(height: 16),

                  // Timer
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 14, vertical: 10),
                    decoration: BoxDecoration(
                      color: AppColors.backgroundElevated,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(
                        color:
                            canSubmit ? AppColors.primary : AppColors.border,
                      ),
                    ),
                    child: Row(
                      children: [
                        Icon(
                          canSubmit
                              ? Icons.check_circle_rounded
                              : Icons.timer_outlined,
                          color: canSubmit
                              ? AppColors.primary
                              : AppColors.textSecondary,
                          size: 18,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          canSubmit
                              ? 'READY TO CONFIRM'
                              : 'WAIT ${remainingSeconds}s...',
                          style: AppTypography.codeBadge.copyWith(
                            color: canSubmit
                                ? AppColors.primary
                                : AppColors.textSecondary,
                          ),
                        ),
                        const Spacer(),
                        Text(
                          '${interceptionState.reflectionText.length}/${AppConstants.minimumReflectionCharacters}',
                          style: AppTypography.codeBadge.copyWith(
                            color: interceptionState
                                        .reflectionText.length >=
                                    AppConstants.minimumReflectionCharacters
                                ? AppColors.primary
                                : AppColors.textTertiary,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 16),

                  // Text field
                  TextField(
                    controller: textController,
                    maxLines: 4,
                    style: const TextStyle(
                        fontSize: 14, color: AppColors.textPrimary),
                    decoration: InputDecoration(
                      hintText: 'Why do you want to resist?',
                      hintStyle: TextStyle(
                          color:
                              AppColors.textTertiary.withValues(alpha: 0.7)),
                      filled: true,
                      fillColor: AppColors.backgroundElevated,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide:
                            const BorderSide(color: AppColors.border),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide:
                            const BorderSide(color: AppColors.border),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide:
                            const BorderSide(color: AppColors.primary),
                      ),
                    ),
                    onChanged: (text) {
                      ref
                          .read(interceptionStateProvider.notifier)
                          .updateReflectionText(text);
                    },
                  ),

                  const SizedBox(height: 20),

                  // Confirm RESIST
                  SizedBox(
                    width: double.infinity,
                    height: 52,
                    child: ElevatedButton(
                      onPressed: canSubmit
                          ? () {
                              Navigator.pop(context);
                              _handleChoice(UserChoice.resist,
                                  reason: textController.text.trim());
                            }
                          : null,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primary,
                        foregroundColor: AppColors.background,
                        disabledBackgroundColor:
                            AppColors.primary.withValues(alpha: 0.3),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                      child: Text(
                        'CONFIRM RESIST',
                        style: AppTypography.buttonLabel.copyWith(
                          color: canSubmit
                              ? AppColors.background
                              : AppColors.textTertiary,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    ).whenComplete(() {
      ref.read(reflectionTimerProvider.notifier).stop();
      textController.dispose();
    });
  }

  Future<void> _handleChoice(UserChoice choice, {String? reason}) async {
    final profile = ref.read(playerProfileProvider).valueOrNull;
    if (profile == null) return;

    await ref.read(playerProfileProvider.notifier).processUserChoice(
          choice: choice,
          reason: reason ?? '',
        );

    await ref.read(interceptionStateProvider.notifier).recordChoice(
          choice: choice,
          xpGained: 0,
        );

    ref.read(interceptionStateProvider.notifier).reset();

    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          choice == UserChoice.continueAnyway
              ? 'STABILITY DECREASED'
              : 'RESISTANCE LOGGED (+XP)',
        ),
        backgroundColor: choice == UserChoice.continueAnyway
            ? AppColors.danger
            : AppColors.primary,
      ),
    );

    Navigator.of(context).pop();
  }
}
