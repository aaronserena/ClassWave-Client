import 'package:flutter/material.dart';
import '../constants/colors.dart';
import '../models/schedule_model.dart';

/// Hero card displaying the current (NOW) and upcoming (NEXT) class.
class NowNextCard extends StatelessWidget {
  final Schedule? nowClass;
  final Schedule? nextClass;

  const NowNextCard({
    super.key,
    this.nowClass,
    this.nextClass,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF7C3AED), Color(0xFF5B21B6)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withValues(alpha: 0.35),
            blurRadius: 24,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      padding: const EdgeInsets.all(18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ── NOW section ────────────────────────────────────────────
          const _StatusBadge(label: 'NOW', color: AppColors.nowGreen),
          const SizedBox(height: 6),
          if (nowClass != null) ...[
            Text(
              nowClass!.subject,
              style: const TextStyle(
                fontFamily: 'Inter',
                fontSize: 22,
                fontWeight: FontWeight.w700,
                color: Colors.white,
                letterSpacing: -0.3,
              ),
            ),
            const SizedBox(height: 6),
            Row(
              children: [
                _IconInfo(icon: Icons.room_outlined, label: nowClass!.room),
                const SizedBox(width: 16),
                _IconInfo(
                    icon: Icons.person_outline, label: nowClass!.instructor),
              ],
            ),
            const SizedBox(height: 6),
            _IconInfo(
              icon: Icons.schedule_outlined,
              label: '${nowClass!.startTime} – ${nowClass!.endTime}',
            ),
          ] else ...[
            const Text(
              "No class right now",
              style: TextStyle(
                fontFamily: 'Inter',
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: Colors.white,
              ),
            ),
          ],

          // ── Divider ────────────────────────────────────────────────
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 12),
            child: Divider(color: Colors.white.withValues(alpha: 0.2), height: 1),
          ),

          // ── NEXT section ───────────────────────────────────────────
          const _StatusBadge(label: 'NEXT', color: AppColors.nextBlue),
          const SizedBox(height: 6),
          if (nextClass != null) ...[
            Text(
              nextClass!.subject,
              style: const TextStyle(
                fontFamily: 'Inter',
                fontSize: 17,
                fontWeight: FontWeight.w600,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 6),
            Row(
              children: [
                _IconInfo(icon: Icons.room_outlined, label: nextClass!.room),
                const SizedBox(width: 16),
                _IconInfo(
                  icon: Icons.schedule_outlined,
                  label: nextClass!.startTime,
                ),
              ],
            ),
          ] else ...[
            const Text(
              "No upcoming classes today",
              style: TextStyle(
                fontFamily: 'Inter',
                fontSize: 16,
                fontWeight: FontWeight.w500,
                color: Colors.white70,
              ),
            ),
          ],
        ],
      ),
    );
  }
}

// ── Internal helpers ──────────────────────────────────────────────────────────

class _StatusBadge extends StatelessWidget {
  final String label;
  final Color color;

  const _StatusBadge({required this.label, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        label,
        style: const TextStyle(
          fontFamily: 'Inter',
          fontSize: 11,
          fontWeight: FontWeight.w700,
          color: Colors.white,
          letterSpacing: 1.2,
        ),
      ),
    );
  }
}

class _IconInfo extends StatelessWidget {
  final IconData icon;
  final String label;

  const _IconInfo({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, color: Colors.white70, size: 14),
        const SizedBox(width: 4),
        Text(
          label,
          style: const TextStyle(
            fontFamily: 'Inter',
            fontSize: 13,
            color: Colors.white70,
            fontWeight: FontWeight.w400,
          ),
        ),
      ],
    );
  }
}
