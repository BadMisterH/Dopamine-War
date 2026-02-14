import 'package:flutter/material.dart';
import 'package:dopamine_war/core/theme/app_colors.dart';
import 'package:dopamine_war/core/theme/app_typography.dart';
import 'package:dopamine_war/core/utils/app_icon_mapper.dart';
import 'package:dopamine_war/features/interception/domain/entities/interception_event.dart';
import 'package:intl/intl.dart';

class InterceptionListItem extends StatelessWidget {
  final InterceptionEvent event;

  const InterceptionListItem({super.key, required this.event});

  @override
  Widget build(BuildContext context) {
    final color = AppIconMapper.getColor(event.appName);
    final label = AppIconMapper.getInterceptionLabel(event.appName);
    final timeStr = DateFormat('HH:mm').format(event.timestamp);
    final isToday = DateUtils.isSameDay(event.timestamp, DateTime.now());

    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(color: AppColors.border, width: 0.5),
        ),
      ),
      child: Row(
        children: [
          // App icon
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(
              AppIconMapper.getIcon(event.appName),
              color: color,
              size: 18,
            ),
          ),
          const SizedBox(width: 12),

          // App name & label
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(event.appName, style: AppTypography.listTitle),
                const SizedBox(height: 2),
                Text(label, style: AppTypography.listSubtitle),
              ],
            ),
          ),

          // Time & date
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(timeStr, style: AppTypography.timestamp),
              const SizedBox(height: 2),
              Text(
                isToday ? 'TODAY' : DateFormat('dd/MM').format(event.timestamp),
                style: AppTypography.listSubtitle,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
