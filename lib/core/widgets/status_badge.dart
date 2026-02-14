import 'package:flutter/material.dart';
import 'package:dopamine_war/core/theme/app_colors.dart';

class StatusBadge extends StatelessWidget {
  final String label;
  final Color dotColor;
  final Color? textColor;

  const StatusBadge({
    super.key,
    required this.label,
    this.dotColor = AppColors.online,
    this.textColor,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 6,
          height: 6,
          decoration: BoxDecoration(
            color: dotColor,
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: dotColor.withValues(alpha: 0.5),
                blurRadius: 4,
                spreadRadius: 1,
              ),
            ],
          ),
        ),
        const SizedBox(width: 6),
        Text(
          label,
          style: TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.w600,
            letterSpacing: 1.0,
            color: textColor ?? dotColor,
          ),
        ),
      ],
    );
  }
}
