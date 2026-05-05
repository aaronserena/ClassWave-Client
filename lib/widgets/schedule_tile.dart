import 'package:flutter/material.dart';
import '../constants/colors.dart';
import '../models/schedule_model.dart';

/// A single schedule list tile used in the Timetable & Dashboard screens.
class ScheduleTile extends StatelessWidget {
  final Schedule schedule;
  final bool isActive;
  final bool isFinished;

  const ScheduleTile({
    super.key,
    required this.schedule,
    this.isActive = false,
    this.isFinished = false,
  });

  // Derive a color based on the subject name length to keep it dynamic
  Color get _accentColor {
    final colors = [
      AppColors.primary,
      AppColors.nextBlue,
      AppColors.nowGreen,
      AppColors.alertOrange,
    ];
    return colors[schedule.subject.length % colors.length];
  }

  Color get _accentBg {
    final colors = [
      AppColors.primaryLight,
      AppColors.nextBlueLight,
      AppColors.nowGreenLight,
      AppColors.alertOrangeLight,
    ];
    return colors[schedule.subject.length % colors.length];
  }

  @override
  Widget build(BuildContext context) {
    Widget tile = Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color:
            isActive ? _accentColor.withValues(alpha: 0.06) : AppColors.cardBg,
        borderRadius: BorderRadius.circular(16),
        border: isActive
            ? Border.all(color: _accentColor.withValues(alpha: 0.3), width: 1.5)
            : null,
        boxShadow: isFinished
            ? []
            : [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.04),
                  blurRadius: 12,
                  offset: const Offset(0, 3),
                ),
              ],
      ),
      child: Row(
        children: [
          // ── Subject icon bubble ───────────────────────────────────
          Padding(
            padding:
                const EdgeInsets.only(left: 16, right: 14, top: 14, bottom: 14),
            child: Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: isFinished
                    ? AppColors.textLight.withValues(alpha: 0.1)
                    : _accentBg,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                _subjectIcon(schedule.subject),
                color: isFinished ? AppColors.textLight : _accentColor,
                size: 20,
              ),
            ),
          ),

          // ── Info ───────────────────────────────────────────────────
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    schedule.subject,
                    style: TextStyle(
                      fontFamily: 'Inter',
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color:
                          isFinished ? AppColors.textMuted : AppColors.textDark,
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    '${schedule.room} · ${schedule.instructor}',
                    style: const TextStyle(
                      fontFamily: 'Inter',
                      fontSize: 12,
                      color: AppColors.textLight,
                    ),
                  ),
                ],
              ),
            ),
          ),

          // ── Time ───────────────────────────────────────────────────
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  schedule.startTime,
                  style: TextStyle(
                    fontFamily: 'Inter',
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: isFinished ? AppColors.textLight : _accentColor,
                  ),
                ),
                Text(
                  schedule.endTime,
                  style: const TextStyle(
                    fontFamily: 'Inter',
                    fontSize: 11,
                    color: AppColors.textLight,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );

    if (isFinished) {
      return Opacity(
        opacity: 0.6,
        child: tile,
      );
    }
    return tile;
  }

  IconData _subjectIcon(String subject) {
    final s = subject.toLowerCase();
    if (s.contains('web') || s.contains('dev')) return Icons.code_rounded;
    if (s.contains('math')) return Icons.functions_rounded;
    if (s.contains('data') || s.contains('struct')) {
      return Icons.account_tree_rounded;
    }
    if (s.contains('phys')) return Icons.science_rounded;
    return Icons.menu_book_rounded;
  }
}
