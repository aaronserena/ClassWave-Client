import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:table_calendar/table_calendar.dart';
import '../constants/colors.dart';
import '../models/schedule_model.dart';
import '../services/api_service.dart';
import '../widgets/schedule_tile.dart';

/// Weekly Timetable screen – day selector tabs + schedule list per day.
class TimetableScreen extends StatefulWidget {
  const TimetableScreen({super.key});

  @override
  State<TimetableScreen> createState() => _TimetableScreenState();
}

class _TimetableScreenState extends State<TimetableScreen> {
  static const List<String> _days = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
  static const List<String> _fullDays = ['Monday', 'Tuesday', 'Wednesday', 'Thursday', 'Friday', 'Saturday', 'Sunday'];
  
  int _selectedDayIndex = 0; // default to Monday
  bool _isCalendarMode = false;
  CalendarFormat _calendarFormat = CalendarFormat.week;
  DateTime _focusedDay = DateTime.now();
  DateTime? _selectedDay;
  
  bool _isLoading = true;
  List<Schedule> _allSchedules = [];

  @override
  void initState() {
    super.initState();
    _selectedDay = _focusedDay;
    final weekday = _focusedDay.weekday;
    if (weekday >= 1 && weekday <= 7) {
      _selectedDayIndex = weekday - 1;
    }
    _fetchData();
  }

  Future<void> _fetchData() async {
    final studentId = ApiService.currentUser?.studentId ?? '2023-00421';
    final schedules = await ApiService.getSchedule(studentId);
    if (mounted) {
      setState(() {
        _allSchedules = schedules;
        _isLoading = false;
      });
    }
  }

  List<Schedule> get _scheduleForDay {
    final fullDay = _fullDays[_selectedDayIndex];
    return _allSchedules.where((s) => s.day == fullDay).toList()
      ..sort((a, b) => a.startTime.compareTo(b.startTime));
  }

  void _onDaySelected(DateTime selectedDay, DateTime focusedDay) {
    if (!isSameDay(_selectedDay, selectedDay)) {
      setState(() {
        _selectedDay = selectedDay;
        _focusedDay = focusedDay;
        final weekday = selectedDay.weekday;
        if (weekday >= 1 && weekday <= 7) {
          _selectedDayIndex = weekday - 1;
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const Center(child: CircularProgressIndicator(color: AppColors.primary));
    }

    return SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── Header ────────────────────────────────────────────────
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 24, 24, 4),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Weekly Timetable',
                    style: TextStyle(
                      fontFamily: 'Inter',
                      fontSize: 22,
                      fontWeight: FontWeight.w700,
                      color: AppColors.textDark,
                      letterSpacing: -0.3,
                    ),
                  ),
                  // Toggle View
                  GestureDetector(
                    onTap: () => setState(() => _isCalendarMode = !_isCalendarMode),
                    child: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: AppColors.primaryLight,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(
                        _isCalendarMode ? Icons.list_alt_rounded : Icons.calendar_month_rounded,
                        color: AppColors.primary,
                        size: 20,
                      ),
                    ),
                  ).animate().scale(delay: 200.ms),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 0, 24, 20),
              child: Text(
                _isCalendarMode 
                  ? 'Swipe to switch months/weeks' 
                  : 'Tap a day to view its schedule',
                style: const TextStyle(
                  fontFamily: 'Inter',
                  fontSize: 13,
                  color: AppColors.textMuted,
                ),
              ),
            ),

            // ── View Switcher ──────────────────────────────────────────
            if (!_isCalendarMode)
              _buildDaySelector()
            else
              _buildCalendarWidget(),

            const SizedBox(height: 20),

            Expanded(
              child: _scheduleForDay.isEmpty
                  ? _buildEmptyState()
                  : _buildScheduleList(),
            ),
          ],
        ),
    );
  }

  Widget _buildDaySelector() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: List.generate(_days.length, (index) {
          final selected = index == _selectedDayIndex;
          return GestureDetector(
            onTap: () => setState(() => _selectedDayIndex = index),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 220),
              curve: Curves.easeInOut,
              width: 46,
              height: 46,
              decoration: BoxDecoration(
                color: selected
                    ? AppColors.primary
                    : AppColors.cardBg,
                shape: BoxShape.circle,
                boxShadow: selected
                    ? [
                        BoxShadow(
                          color: AppColors.primary.withValues(alpha: 0.3),
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        )
                      ]
                    : [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.04),
                          blurRadius: 6,
                          offset: const Offset(0, 2),
                        )
                      ],
              ),
              alignment: Alignment.center,
              child: Text(
                _days[index],
                style: TextStyle(
                  fontFamily: 'Inter',
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: selected ? Colors.white : AppColors.textMuted,
                ),
              ),
            ),
          ).animate(delay: (index * 50).ms).fadeIn().scale(begin: const Offset(0.9, 0.9));
        }),
      ),
    );
  }

  Widget _buildCalendarWidget() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 24),
      decoration: BoxDecoration(
        color: AppColors.cardBg,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: TableCalendar(
        firstDay: DateTime.utc(2023, 1, 1),
        lastDay: DateTime.utc(2030, 12, 31),
        focusedDay: _focusedDay,
        calendarFormat: _calendarFormat,
        selectedDayPredicate: (day) => isSameDay(_selectedDay, day),
        onDaySelected: _onDaySelected,
        onFormatChanged: (format) {
          if (_calendarFormat != format) {
            setState(() => _calendarFormat = format);
          }
        },
        onPageChanged: (focusedDay) {
          _focusedDay = focusedDay;
        },
        headerStyle: const HeaderStyle(
          formatButtonVisible: true,
          titleCentered: true,
          formatButtonShowsNext: false,
          titleTextStyle: TextStyle(
            fontFamily: 'Inter',
            fontWeight: FontWeight.w700,
            fontSize: 16,
            color: AppColors.textDark,
          ),
          leftChevronIcon: Icon(Icons.chevron_left, color: AppColors.primary, size: 24),
          rightChevronIcon: Icon(Icons.chevron_right, color: AppColors.primary, size: 24),
        ),
        calendarStyle: const CalendarStyle(
          todayDecoration: BoxDecoration(
            color: AppColors.primaryLight,
            shape: BoxShape.circle,
          ),
          todayTextStyle: TextStyle(color: AppColors.primary, fontWeight: FontWeight.bold),
          selectedDecoration: BoxDecoration(
            color: AppColors.primary,
            shape: BoxShape.circle,
          ),
          markerDecoration: BoxDecoration(
            color: AppColors.primary,
            shape: BoxShape.circle,
          ),
          outsideDaysVisible: false,
          defaultTextStyle: TextStyle(fontFamily: 'Inter', color: AppColors.textDark),
          weekendTextStyle: TextStyle(fontFamily: 'Inter', color: Colors.redAccent),
        ),
        eventLoader: (day) {
          final fullDay = _fullDays[day.weekday - 1];
          final hasClass = _allSchedules.any((s) => s.day == fullDay);
          return hasClass ? [1] : [];
        },
      ),
    ).animate().fadeIn().slideY(begin: 0.1);
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 72,
            height: 72,
            decoration: BoxDecoration(
              color: AppColors.primaryLight,
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Icon(
              Icons.event_available_rounded,
              color: AppColors.primary,
              size: 34,
            ),
          ),
          const SizedBox(height: 16),
          const Text(
            'No classes today!',
            style: TextStyle(
              fontFamily: 'Inter',
              fontSize: 15,
              fontWeight: FontWeight.w600,
              color: AppColors.textDark,
            ),
          ),
          const SizedBox(height: 4),
          const Text(
            'Enjoy your free day',
            style: TextStyle(
              fontFamily: 'Inter',
              fontSize: 13,
              color: AppColors.textMuted,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildScheduleList() {
    return ListView.builder(
      key: ValueKey('day_$_selectedDayIndex'),
      padding: const EdgeInsets.symmetric(horizontal: 24),
      itemCount: _scheduleForDay.length,
      itemBuilder: (context, index) {
        return ScheduleTile(
          schedule: _scheduleForDay[index],
          isActive: false,
        ).animate(delay: (index * 80).ms).fadeIn().slideX(begin: 0.05);
      },
    );
  }
}
