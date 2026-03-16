import 'package:flutter/material.dart';
import 'package:world_clock/core/theme/app_colors.dart';

class DayNightIndicator extends StatelessWidget {
  const DayNightIndicator({
    required this.isDaytime,
    this.size = 24,
    super.key,
  });

  final bool isDaytime;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: isDaytime
              ? [AppColors.dayStart, AppColors.dayEnd]
              : [AppColors.nightStart, AppColors.nightEnd],
        ),
      ),
      child: Icon(
        isDaytime ? Icons.wb_sunny_rounded : Icons.nightlight_round,
        size: size * 0.6,
        color: isDaytime ? Colors.orange : Colors.yellow.shade200,
      ),
    );
  }
}
