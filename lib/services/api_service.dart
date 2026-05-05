import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/student_model.dart';
import '../models/schedule_model.dart';

class ApiService {
  // Use 'localhost' for desktop/web testing.
  // Use your computer's IP (e.g. '192.168.1.15') for Android/iOS testing.
  static const String baseUrl = "http://localhost/FINAL%20PROJ%20(ADMIN)/api";

  // Holds the currently logged-in student
  static Student? currentUser;

  // 1. Student Login
  static Future<Map<String, dynamic>> login(
      String studentId, String password) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/student_login.php'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({'student_id': studentId, 'password': password}),
      );

      if (response.statusCode == 200) {
        final Map<String, dynamic> data = jsonDecode(response.body);
        if (data['status'] == 'success') {
          currentUser = Student.fromJson(data['student']);
          return {'success': true, 'student': currentUser};
        } else {
          return {
            'success': false,
            'message': data['message'] ?? 'Login failed.'
          };
        }
      }
      return {
        'success': false,
        'message': 'Server error: ${response.statusCode}'
      };
    } catch (e) {
      print("Login Error: $e");
      return {
        'success': false,
        'message': 'Connection error. Is XAMPP running?'
      };
    }
  }

  // 2. Get Student Schedule
  static Future<List<Schedule>> getSchedule(String studentId) async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/get_student_schedule.php?student_id=$studentId'),
      );

      if (response.statusCode == 200) {
        final List<dynamic> data = jsonDecode(response.body);
        return data.map((s) => Schedule.fromJson(s)).toList();
      }
      return [];
    } catch (e) {
      print("Schedule Error: $e");
      return [];
    }
  }

  // 3. Get Student Profile
  static Future<Student?> getProfile(String studentId) async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/get_student_profile.php?student_id=$studentId'),
      );

      if (response.statusCode == 200) {
        final Map<String, dynamic> data = jsonDecode(response.body);
        return Student.fromJson(data);
      }
      return null;
    } catch (e) {
      print("Profile Error: $e");
      return null;
    }
  }

  // 4. Change Password
  static Future<Map<String, dynamic>> changePassword(
      String studentId, String newPassword) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/update_student_password.php'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({'student_id': studentId, 'new_password': newPassword}),
      );

      if (response.statusCode == 200) {
        final Map<String, dynamic> data = jsonDecode(response.body);
        return {'success': data['status'] == 'success', 'message': data['message']};
      }
      return {'success': false, 'message': 'Server error: ${response.statusCode}'};
    } catch (e) {
      print("Change Password Error: $e");
      return {'success': false, 'message': 'Connection error.'};
    }
  }
}
