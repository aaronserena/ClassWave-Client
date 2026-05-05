// ClassWave – Mock Data Layer
// All schedule, notification, and profile data is mocked for UI purposes.

class MockSchedule {
  final String subject;
  final String room;
  final String instructor;
  final String startTime;
  final String endTime;
  final String day;
  final String colorTag; // 'purple' | 'blue' | 'green' | 'orange'

  const MockSchedule({
    required this.subject,
    required this.room,
    required this.instructor,
    required this.startTime,
    required this.endTime,
    required this.day,
    required this.colorTag,
  });
}

class MockNotification {
  final String title;
  final String message;
  final String time;
  final String type; // 'reminder' | 'change' | 'info'

  const MockNotification({
    required this.title,
    required this.message,
    required this.time,
    required this.type,
  });
}

class MockData {
  MockData._();

  // ─── Today's schedule (Monday) ───────────────────────────────────────────
  static const List<MockSchedule> todaySchedule = [
    MockSchedule(
      subject: 'Web Development 1',
      room: 'Room 201',
      instructor: 'Prof. Santos',
      startTime: '07:30',
      endTime: '09:00',
      day: 'Monday',
      colorTag: 'purple',
    ),
    MockSchedule(
      subject: 'Data Structures',
      room: 'Room 105',
      instructor: 'Prof. Reyes',
      startTime: '09:30',
      endTime: '11:00',
      day: 'Monday',
      colorTag: 'blue',
    ),
    MockSchedule(
      subject: 'Mathematics 3',
      room: 'Room 310',
      instructor: 'Prof. Cruz',
      startTime: '11:30',
      endTime: '13:00',
      day: 'Monday',
      colorTag: 'green',
    ),
    MockSchedule(
      subject: 'Physics 2',
      room: 'Lab 4',
      instructor: 'Prof. Lim',
      startTime: '13:30',
      endTime: '15:00',
      day: 'Monday',
      colorTag: 'orange',
    ),
  ];

  // ─── Full weekly schedule ─────────────────────────────────────────────────
  static const List<MockSchedule> weeklySchedule = [
    // Monday
    MockSchedule(
      subject: 'Web Dev 1',
      room: 'Room 201',
      instructor: 'Prof. Santos',
      startTime: '07:30',
      endTime: '09:00',
      day: 'Mon',
      colorTag: 'purple',
    ),
    MockSchedule(
      subject: 'Data Structures',
      room: 'Room 105',
      instructor: 'Prof. Reyes',
      startTime: '09:30',
      endTime: '11:00',
      day: 'Mon',
      colorTag: 'blue',
    ),
    MockSchedule(
      subject: 'Mathematics 3',
      room: 'Room 310',
      instructor: 'Prof. Cruz',
      startTime: '11:30',
      endTime: '13:00',
      day: 'Mon',
      colorTag: 'green',
    ),
    // Tuesday
    MockSchedule(
      subject: 'Physics 2',
      room: 'Lab 4',
      instructor: 'Prof. Lim',
      startTime: '08:00',
      endTime: '09:30',
      day: 'Tue',
      colorTag: 'orange',
    ),
    MockSchedule(
      subject: 'Web Dev 1',
      room: 'Room 201',
      instructor: 'Prof. Santos',
      startTime: '10:00',
      endTime: '11:30',
      day: 'Tue',
      colorTag: 'purple',
    ),
    // Wednesday
    MockSchedule(
      subject: 'Data Structures',
      room: 'Room 105',
      instructor: 'Prof. Reyes',
      startTime: '07:30',
      endTime: '09:00',
      day: 'Wed',
      colorTag: 'blue',
    ),
    MockSchedule(
      subject: 'Mathematics 3',
      room: 'Room 310',
      instructor: 'Prof. Cruz',
      startTime: '13:00',
      endTime: '14:30',
      day: 'Wed',
      colorTag: 'green',
    ),
    // Thursday
    MockSchedule(
      subject: 'Physics 2',
      room: 'Lab 4',
      instructor: 'Prof. Lim',
      startTime: '09:00',
      endTime: '10:30',
      day: 'Thu',
      colorTag: 'orange',
    ),
    MockSchedule(
      subject: 'Web Dev 1',
      room: 'Room 201',
      instructor: 'Prof. Santos',
      startTime: '14:00',
      endTime: '15:30',
      day: 'Thu',
      colorTag: 'purple',
    ),
    // Friday
    MockSchedule(
      subject: 'Mathematics 3',
      room: 'Room 310',
      instructor: 'Prof. Cruz',
      startTime: '08:00',
      endTime: '09:30',
      day: 'Fri',
      colorTag: 'green',
    ),
    MockSchedule(
      subject: 'Data Structures',
      room: 'Room 105',
      instructor: 'Prof. Reyes',
      startTime: '10:00',
      endTime: '11:30',
      day: 'Fri',
      colorTag: 'blue',
    ),
  ];

  // ─── Notifications ────────────────────────────────────────────────────────
  static const List<MockNotification> notifications = [
    MockNotification(
      title: 'Class Starting Soon',
      message: 'Data Structures starts in 10 minutes at Room 105.',
      time: '5 mins ago',
      type: 'reminder',
    ),
    MockNotification(
      title: 'Room Changed',
      message: 'Mathematics 3 has moved to Room 302 today.',
      time: '30 mins ago',
      type: 'change',
    ),
    MockNotification(
      title: 'Next Class Approaching',
      message: 'Physics 2 at Lab 4 starts at 1:30 PM.',
      time: '1 hr ago',
      type: 'info',
    ),
    MockNotification(
      title: 'Schedule Reminder',
      message: 'Don\'t forget Web Dev 1 tomorrow at 7:30 AM.',
      time: '2 hrs ago',
      type: 'reminder',
    ),
    MockNotification(
      title: 'Class Cancelled',
      message: 'Mathematics 3 on Friday has been cancelled.',
      time: 'Yesterday',
      type: 'change',
    ),
  ];

  // ─── Profile ──────────────────────────────────────────────────────────────
  static const String studentName = 'Aaron Serena';
  static const String studentEmail = 'aaron.serena@university.edu';
  static const String studentId = '2023-00421';
  static const String course = 'BS Computer Science';
  static const int yearLevel = 2;
  static const String section = 'CS-2A';

  // ─── Today's NOW & NEXT mock (simulate 09:15 AM) ─────────────────────────
  static const MockSchedule nowClass = MockSchedule(
    subject: 'Web Development 1',
    room: 'Room 201',
    instructor: 'Prof. Santos',
    startTime: '07:30',
    endTime: '09:00',
    day: 'Monday',
    colorTag: 'purple',
  );

  static const MockSchedule nextClass = MockSchedule(
    subject: 'Data Structures',
    room: 'Room 105',
    instructor: 'Prof. Reyes',
    startTime: '09:30',
    endTime: '11:00',
    day: 'Monday',
    colorTag: 'blue',
  );
}
