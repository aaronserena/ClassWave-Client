import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../constants/colors.dart';
import '../data/mock_data.dart';
import '../widgets/notification_card.dart';
import '../services/api_service.dart';
import '../models/schedule_model.dart';

/// Notifications / Alerts screen showing dynamic notification cards based on schedule.
class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  bool _isLoading = true;
  List<MockNotification> _notifications = [];

  @override
  void initState() {
    super.initState();
    _fetchData();
  }

  Future<void> _fetchData() async {
    final studentId = ApiService.currentUser?.studentId ?? '2023-00421';
    final schedules = await ApiService.getSchedule(studentId);

    final generated = _generateNotifications(schedules);

    if (mounted) {
      setState(() {
        _notifications = generated;
        _isLoading = false;
      });
    }
  }

  List<MockNotification> _generateNotifications(List<Schedule> schedules) {
    final List<MockNotification> alerts = [];
    final now = DateTime.now();
    const days = [
      'Monday', 'Tuesday', 'Wednesday', 'Thursday',
      'Friday', 'Saturday', 'Sunday'
    ];
    final currentDay = days[now.weekday - 1];
    
    // Sort schedules by start time strings
    schedules.sort((a, b) => a.startTime.compareTo(b.startTime));

    final todayClasses = schedules.where((s) => s.day == currentDay).toList();
    
    if (todayClasses.isNotEmpty) {
      alerts.add(
        MockNotification(
          title: 'Daily Schedule',
          message: 'You have ${todayClasses.length} classes scheduled for today.',
          time: 'Just now',
          type: 'info',
        )
      );

      final nextClass = todayClasses.first;
      alerts.add(
        MockNotification(
          title: 'Class Reminder',
          message: '${nextClass.subject} starts at ${nextClass.startTime} in ${nextClass.room}.',
          time: 'Upcoming',
          type: 'reminder',
        )
      );
    } else {
      alerts.add(
        const MockNotification(
          title: 'Free Day!',
          message: 'You have no classes scheduled for today. Enjoy your day off!',
          time: 'Just now',
          type: 'info',
        )
      );
    }

    final nextDayName = days[now.weekday % 7];
    final tomorrowClasses = schedules.where((s) => s.day == nextDayName).toList();
    if (tomorrowClasses.isNotEmpty) {
      alerts.add(
        MockNotification(
          title: 'Tomorrow\'s Schedule',
          message: 'Don\'t forget you have ${tomorrowClasses.length} classes tomorrow, starting with ${tomorrowClasses.first.subject} at ${tomorrowClasses.first.startTime}.',
          time: 'Upcoming',
          type: 'change',
        )
      );
    }

    alerts.add(
      MockNotification(
        title: 'Weekly Overview',
        message: 'You are enrolled in ${schedules.length} total class sessions this week.',
        time: 'System',
        type: 'info',
      )
    );

    return alerts;
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const Center(child: CircularProgressIndicator(color: AppColors.primary));
    }

    return SafeArea(
        child: CustomScrollView(
          slivers: [
            // ── Header ────────────────────────────────────────────────
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(24, 24, 24, 0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Alerts',
                          style: TextStyle(
                            fontFamily: 'Inter',
                            fontSize: 22,
                            fontWeight: FontWeight.w700,
                            color: AppColors.textDark,
                            letterSpacing: -0.3,
                          ),
                        ),
                        SizedBox(height: 2),
                        Text(
                          'Your class reminders & updates',
                          style: TextStyle(
                            fontFamily: 'Inter',
                            fontSize: 13,
                            color: AppColors.textMuted,
                          ),
                        ),
                      ],
                    ),
                    // Unread badge
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: AppColors.primaryLight,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Row(
                        children: [
                          Container(
                            width: 7,
                            height: 7,
                            decoration: const BoxDecoration(
                              color: AppColors.primary,
                              shape: BoxShape.circle,
                            ),
                          ),
                          const SizedBox(width: 6),
                          Text(
                            '${_notifications.length} new',
                            style: const TextStyle(
                              fontFamily: 'Inter',
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: AppColors.primary,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // ── Legend ────────────────────────────────────────────────
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(24, 20, 24, 4),
                child: const Row(
                  children: [
                    _LegendDot(color: AppColors.primary, label: 'Reminder'),
                    SizedBox(width: 16),
                    _LegendDot(color: AppColors.alertOrange, label: 'Change'),
                    SizedBox(width: 16),
                    _LegendDot(color: AppColors.nextBlue, label: 'Info'),
                  ],
                ).animate().fadeIn(delay: 200.ms).slideY(begin: 0.2),
              ),
            ),

            const SliverToBoxAdapter(child: SizedBox(height: 12)),

            // ── Notification Cards ────────────────────────────────────
            SliverList(
              delegate: SliverChildBuilderDelegate(
                (context, index) => Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: NotificationCard(notification: _notifications[index])
                    .animate(delay: (300 + (index * 80)).ms)
                    .fadeIn()
                    .slideX(begin: 0.05),
                ),
                childCount: _notifications.length,
              ),
            ),

            const SliverToBoxAdapter(child: SizedBox(height: 24)),
          ],
        ),
    );
  }
}

class _LegendDot extends StatelessWidget {
  final Color color;
  final String label;
  const _LegendDot({required this.color, required this.label});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 8,
          height: 8,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: 5),
        Text(
          label,
          style: const TextStyle(
            fontFamily: 'Inter',
            fontSize: 12,
            color: AppColors.textMuted,
          ),
        ),
      ],
    );
  }
}
