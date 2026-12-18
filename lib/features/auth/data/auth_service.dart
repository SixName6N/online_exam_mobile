import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:online_exam/core/config/api_config.dart';

class AuthService {
  static Future<Map<String, dynamic>> login({
    required String email,
    required String password,
    required bool isTeacher,
  }) async {
    // 1. ยิง POST ไปที่ ApiConfig.login
    final response = await http
        .post(
          Uri.parse(ApiConfig.login),
          headers: {'Content-Type': 'application/json'},
          body: jsonEncode({
            'email': email.trim(),
            'password': password,
            'role': isTeacher ? 'TEACHER' : 'STUDENT',
          }),
        )
        .timeout(ApiConfig.timeout); // ใช้เวลา 10 วิที่ตั้งไว้

    // 2. แปลงคำตอบ JSON จากหลังบ้านเป็น Map
    final data = jsonDecode(response.body) as Map<String, dynamic>;

    // 3. ถ้าสำเร็จ (200) คืนข้อมูล user + token กลับไป
    if (response.statusCode == 200) {
      return data;
    }

    // 4. ถ้าไม่สำเร็จ ดึงข้อความ error.message จากหลังบ้านไปแจ้งผู้ใช้
    final message = data['error']?['message'] ?? 'เข้าสู่ระบบไม่สำเร็จ';
    throw Exception(message);
  }
}