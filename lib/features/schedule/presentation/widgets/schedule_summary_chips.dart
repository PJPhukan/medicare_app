import 'package:flutter/material.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/theme/app_colors.dart';

class ScheduleSummaryChips extends StatelessWidget {
  const ScheduleSummaryChips({
    super.key,
    required this.totalCount,
    required this.takenCount,
    required this.skippedCount,
  });

  final int totalCount;
  final int takenCount;
  final int skippedCount;

  @override
  Widget build(BuildContext context) {
    final adherence = totalCount > 0 ? ((takenCount / totalCount) * 100).round() : 0;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      child: Row(
        children: [
          _Pill(
            icon: Icons.medication_outlined,
            label: '$totalCount Total',
            color: AppColors.teal,
          ),
          const SizedBox(width: 8),
          _Pill(
            icon: Icons.check_circle_outline_rounded,
            label: '$takenCount ${AppStrings.taken}',
            color: AppColors.green,
          ),
          if (skippedCount > 0) ...[
            const SizedBox(width: 8),
            _Pill(
              icon: Icons.remove_circle_outline_rounded,
              label: '$skippedCount ${AppStrings.skip}',
              color: AppColors.amber,
            ),
          ],
          const Spacer(),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: AppColors.teal.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: AppColors.teal.withValues(alpha: 0.25)),
            ),
            child: Text(
              '$adherence% Complete',
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w700,
                color: AppColors.teal,
                letterSpacing: 0.2,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Pill extends StatelessWidget {
  const _Pill({
    required this.icon,
    required this.label,
    required this.color,
  });

  final IconData icon;
  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color.withValues(alpha: 0.22)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 13, color: color),
          const SizedBox(width: 4),
          Text(
            label,
            style: TextStyle(
              fontSize: 11.5,
              fontWeight: FontWeight.w700,
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}
