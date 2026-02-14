import 'package:flutter/material.dart';
import 'package:dopamine_war/core/theme/app_colors.dart';
import 'package:dopamine_war/core/theme/app_typography.dart';

class StatTile extends StatelessWidget {
  final String value;
  final String label;
  final String? sublabel;
  final Color? valueColor;

  const StatTile({
    super.key,
    required this.value,
    required this.label,
    this.sublabel,
    this.valueColor,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          value,
          style: AppTypography.statValue.copyWith(
            color: valueColor ?? AppColors.textPrimary,
          ),
        ),
        const SizedBox(height: 4),
        Text(label, style: AppTypography.statLabel),
        if (sublabel != null) ...[
          const SizedBox(height: 2),
          Text(sublabel!, style: AppTypography.codeBadge),
        ],
      ],
    );
  }
}
