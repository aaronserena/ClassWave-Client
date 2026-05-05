import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import '../constants/colors.dart';
import '../models/student_model.dart';
import '../models/schedule_model.dart';
import '../services/api_service.dart';
import '../widgets/now_next_card.dart';
import '../widgets/info_card.dart';
import '../widgets/schedule_tile.dart';

/// Dashboard – main landing screen showing greeting, NOW/NEXT, stats,
/// and today's full schedule list fetched from Supabase.
class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  bool _isLoading = true;
  Student? _student;
  List<Schedule> _todaySchedule = [];
  Schedule? _nowClass;
  Schedule? _nextClass;
  int _totalSubjects = 0;

  @override
  void initState() {
    super.initState();
    _fetchData();
  }

  Future<void> _fetchData() async {
    // Get the logged-in student ID
    final studentId = ApiService.currentUser?.studentId ?? '2023-00421';

    final profile = await ApiService.getProfile(studentId);
    final allSchedules = await ApiService.getSchedule(studentId);

    // Get today's day name (e.g., "Monday")
    final now = DateTime.now();
    const days = [
      'Monday',
      'Tuesday',
      'Wednesday',
      'Thursday',
      'Friday',
      'Saturday',
      'Sunday'
    ];
    final currentDay = days[now.weekday - 1];

    // Filter schedules for today
    final todaysClasses =
        allSchedules.where((s) => s.day == currentDay).toList();

    Schedule? nowClass;
    Schedule? nextClass;

    if (todaysClasses.isNotEmpty) {
      final nowTime = DateTime.now();
      for (int i = 0; i < todaysClasses.length; i++) {
        final c = todaysClasses[i];
        final start = _parseTime(c.startTime);
        final end = _parseTime(c.endTime);

        if (start != null && end != null) {
          // If current time is within the class duration
          if (nowTime.isAfter(start) && nowTime.isBefore(end)) {
            nowClass = c;
            if (i + 1 < todaysClasses.length) {
              nextClass = todaysClasses[i + 1];
            }
            break;
          } 
          // If the class hasn't started yet
          else if (nowTime.isBefore(start)) {
            nextClass = c;
            break;
          }
        }
      }
    }

    // Calculate unique subjects
    final uniqueSubjects = <String>{};
    for (var s in allSchedules) {
      uniqueSubjects.add(s.subject);
    }
    final totalSubjects = uniqueSubjects.length;

    if (mounted) {
      setState(() {
        _student = profile;
        _todaySchedule = todaysClasses;
        _nowClass = nowClass;
        _nextClass = nextClass;
        _totalSubjects = totalSubjects;
        _isLoading = false;
      });
    }
  }

  DateTime? _parseTime(String timeStr) {
    try {
      final parts = timeStr.split(' ');
      if (parts.length != 2) return null;
      final timeParts = parts[0].split(':');
      int hour = int.parse(timeParts[0]);
      int minute = int.parse(timeParts[1]);
      if (parts[1].toUpperCase() == 'PM' && hour != 12) hour += 12;
      if (parts[1].toUpperCase() == 'AM' && hour == 12) hour = 0;
      
      final now = DateTime.now();
      return DateTime(now.year, now.month, now.day, hour, minute);
    } catch (e) {
      return null;
    }
  }

  // Greeting based on current hour
  String get _greeting {
    final h = DateTime.now().hour;
    if (h < 12) return 'Good morning';
    if (h < 17) return 'Good afternoon';
    return 'Good evening';
  }

  String get _formattedDate {
    final now = DateTime.now();
    const months = [
      'January',
      'February',
      'March',
      'April',
      'May',
      'June',
      'July',
      'August',
      'September',
      'October',
      'November',
      'December'
    ];
    const days = [
      'Monday',
      'Tuesday',
      'Wednesday',
      'Thursday',
      'Friday',
      'Saturday',
      'Sunday'
    ];
    final weekday = days[now.weekday - 1];
    return '$weekday, ${months[now.month - 1]} ${now.day}';
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const Scaffold(
        backgroundColor: AppColors.background,
        body: Center(
          child: CircularProgressIndicator(color: AppColors.primary),
        ),
      );
    }

    final firstName = _student?.name.split(' ').first ?? 'Student';
    final initials = firstName.isNotEmpty ? firstName[0].toUpperCase() : 'S';

    return SafeArea(
      child: CustomScrollView(
        slivers: [
          // ── App Bar / Header ──────────────────────────────────────
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(24, 32, 24, 16),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                        Text(
                          '$_greeting,',
                          style: GoogleFonts.inter(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: AppColors.textMuted,
                            letterSpacing: -0.5,
                          ),
                        ),
                        Text(
                          firstName.toUpperCase(),
                          style: GoogleFonts.inter(
                            fontSize: 34,
                            fontWeight: FontWeight.w900,
                            color: AppColors.textDark,
                            letterSpacing: -1.5,
                            height: 1.1,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          _formattedDate.toUpperCase(),
                          style: GoogleFonts.inter(
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                            color: AppColors.primary,
                            letterSpacing: 1.2,
                          ),
                        ),
                      ],
                    ).animate().fadeIn(duration: 600.ms).slideX(begin: -0.1),
                  ),
                  // Avatar
                  Container(
                    width: 52,
                    height: 52,
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Color(0xFF7C3AED), Color(0xFF5B21B6)],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: AppColors.primary.withValues(alpha: 0.3),
                          blurRadius: 12,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Center(
                      child: Text(
                        initials,
                        style: GoogleFonts.inter(
                          fontSize: 18,
                          fontWeight: FontWeight.w800,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ).animate().scale(
                      delay: 200.ms,
                      duration: 400.ms,
                      curve: Curves.easeOutBack),
                ],
              ),
            ),
          ),

          // ── NOW & NEXT Hero Card ──────────────────────────────────
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(24, 16, 24, 0),
              child: NowNextCard(
                nowClass: _nowClass,
                nextClass: _nextClass,
              )
                  .animate()
                  .fadeIn(delay: 300.ms, duration: 600.ms)
                  .slideY(begin: 0.1, curve: Curves.easeOutCubic),
            ),
          ),

          // ── Quick Stats ───────────────────────────────────────────
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(24, 12, 24, 0),
              child: Row(
                children: [
                  Expanded(
                    child: InfoCard(
                      label: "Today's Classes",
                      value: '${_todaySchedule.length}',
                      icon: Icons.calendar_today_rounded,
                      iconColor: AppColors.primary,
                      iconBg: AppColors.primaryLight,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: InfoCard(
                      label: 'Subjects',
                      value: '$_totalSubjects',
                      icon: Icons.auto_stories_rounded,
                      iconColor: AppColors.nextBlue,
                      iconBg: AppColors.nextBlueLight,
                    ),
                  ),
                  const SizedBox(width: 12),
                  const Expanded(
                    child: InfoCard(
                      label: 'Alerts',
                      value: '0',
                      icon: Icons.notifications_active_outlined,
                      iconColor: AppColors.alertOrange,
                      iconBg: AppColors.alertOrangeLight,
                    ),
                  ),
                ],
              )
                  .animate(delay: 450.ms)
                  .fadeIn(duration: 500.ms)
                  .slideY(begin: 0.1),
            ),
          ),

          // ── Today's Schedule List ─────────────────────────────────
          const SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.fromLTRB(24, 24, 24, 8),
              child: Text(
                "Today's Schedule",
                style: TextStyle(
                  fontFamily: 'Inter',
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textDark,
                ),
              ),
            ),
          ),

          if (_todaySchedule.isEmpty)
            const SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 24, vertical: 20),
                child: Center(
                  child: Text(
                    "You have no classes today. Enjoy your free time!",
                    style: TextStyle(
                      fontFamily: 'Inter',
                      color: AppColors.textMuted,
                      fontSize: 14,
                    ),
                  ),
                ),
              ),
            )
          else
            SliverList(
              delegate: SliverChildBuilderDelegate(
                (context, index) {
                  final item = _todaySchedule[index];
                  final endTime = _parseTime(item.endTime);
                  final isFinished = endTime != null && DateTime.now().isAfter(endTime);

                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    child: ScheduleTile(
                      schedule: item, 
                      isActive: _nowClass == item,
                      isFinished: isFinished,
                    )
                        .animate(delay: (600 + (index * 100)).ms)
                        .fadeIn(duration: 400.ms)
                        .slideX(begin: 0.05),
                  );
                },
                childCount: _todaySchedule.length,
              ),
            ),

          const SliverToBoxAdapter(child: SizedBox(height: 24)),
        ],
      ),
    );
  }
}
