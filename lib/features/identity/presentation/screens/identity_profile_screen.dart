import 'package:flutter/material.dart';
import 'package:dopamine_war/core/theme/app_colors.dart';
import 'package:dopamine_war/core/theme/app_typography.dart';
import 'package:dopamine_war/core/widgets/cyber_card.dart';
import 'package:dopamine_war/core/widgets/system_footer.dart';

class IdentityProfileScreen extends StatelessWidget {
  const IdentityProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 32),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Lock icon
                Container(
                  width: 80,
                  height: 80,
                  decoration: BoxDecoration(
                    color: AppColors.backgroundElevated,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: AppColors.border),
                  ),
                  child: const Icon(
                    Icons.lock_outline_rounded,
                    color: AppColors.textTertiary,
                    size: 36,
                  ),
                ),

                const SizedBox(height: 24),

                Text(
                  'IDENTITY_PROFILE',
                  style: AppTypography.sectionLabel.copyWith(
                    color: AppColors.textSecondary,
                    fontSize: 14,
                    letterSpacing: 3.0,
                  ),
                ),

                const SizedBox(height: 12),

                Text(
                  'Build your digital identity\nthrough consistent resistance',
                  style: AppTypography.codeBadge.copyWith(
                    color: AppColors.textTertiary,
                    height: 1.5,
                  ),
                  textAlign: TextAlign.center,
                ),

                const SizedBox(height: 32),

                CyberCard(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    children: [
                      Icon(Icons.qr_code_rounded,
                          color: AppColors.textTertiary, size: 64),
                      const SizedBox(height: 12),
                      Text(
                        'NEURAL_SIGNATURE',
                        style: AppTypography.statLabel,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'LOCKED',
                        style: AppTypography.codeBadge.copyWith(
                          color: AppColors.warning,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 24),

                SizedBox(
                  width: double.infinity,
                  height: 48,
                  child: OutlinedButton(
                    onPressed: null,
                    style: OutlinedButton.styleFrom(
                      side: const BorderSide(color: AppColors.textTertiary),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: Text(
                      'UPGRADE TO UNLOCK',
                      style: AppTypography.buttonLabel.copyWith(
                        color: AppColors.textTertiary,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 32),
                const SystemFooter(message: 'SYSTEM: FEATURE PENDING'),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
