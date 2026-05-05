class Schedule {
  final String subject;
  final String instructor;
  final String room;
  final String day;
  final String startTime;
  final String endTime;
  final int units;

  Schedule({
    required this.subject,
    required this.instructor,
    required this.room,
    required this.day,
    required this.startTime,
    required this.endTime,
    required this.units,
  });

  factory Schedule.fromJson(Map<String, dynamic> json) {
    return Schedule(
      subject: json['subject'],
      instructor: json['instructor'],
      room: json['room'],
      day: json['day'],
      startTime: _formatTo12Hour(json['start_time']),
      endTime: _formatTo12Hour(json['end_time']),
      units: json['units'] != null ? int.parse(json['units'].toString()) : 0,
    );
  }

  static String _formatTo12Hour(String time) {
    try {
      // time is HH:mm:ss
      final parts = time.split(':');
      if (parts.length < 2) return time;
      
      int hour = int.parse(parts[0]);
      final minute = parts[1];
      
      final period = hour >= 12 ? 'PM' : 'AM';
      if (hour > 12) hour -= 12;
      if (hour == 0) hour = 12;
      
      return '${hour.toString().padLeft(2, '0')}:$minute $period';
    } catch (e) {
      return time;
    }
  }
}
