import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  static const String baseUrl = 'https://flower-api.vercel.app/api/flowers/name/';

  // ฟังก์ชันดึงข้อมูลดอกไม้
  static Future<Map<String, dynamic>?> fetchFlowerInfo(String name) async {
    try {
      final url = Uri.parse('$baseUrl$name');
      final response = await http.get(url);

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        if (data != null && data.isNotEmpty) {
          return data;
        }
      }
      return null; // ถ้าไม่มีข้อมูล
    } catch (e) {
      return null; // ถ้ามีปัญหา
    }
  }
}
