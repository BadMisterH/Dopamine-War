import 'package:flutter/material.dart';
import 'package:dopamine_war/core/theme/app_colors.dart';
import 'package:dopamine_war/features/interception/domain/entities/interception_event.dart';
import 'package:dopamine_war/features/gamification/domain/usecases/calculate_xp_gain.dart';

class InterceptionHeatmap extends StatelessWidget {
  final List<InterceptionEvent> events;
  final int columns;
  final int totalBlocks;

  const InterceptionHeatmap({
    super.key,
    required this.events,
    this.columns = 7,
    this.totalBlocks = 35,
  });

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: columns,
        crossAxisSpacing: 4,
        mainAxisSpacing: 4,
      ),
      itemCount: totalBlocks,
      itemBuilder: (context, index) {
        Color blockColor;
        if (index < events.length) {
          final event = events[index];
          blockColor = event.userChoice == UserChoice.continueAnyway
              ? AppColors.warning
              : AppColors.primary;
        } else {
          blockColor = AppColors.backgroundElevated;
        }

        return Container(
          decoration: BoxDecoration(
            color: blockColor,
            borderRadius: BorderRadius.circular(3),
          ),
        );
      },
    );
  }
}
