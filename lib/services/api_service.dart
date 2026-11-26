
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class ApiService {
  static const String baseUrl = 'http://localhost:3000/api';
  
static Future<dynamic> get(String endpoint) async {
  final response = await http.get(
    Uri.parse('$baseUrl/$endpoint'),
  );

  final data = jsonDecode(response.body);

  if (response.statusCode >= 200 &&
      response.statusCode < 300) {
    return data;
  } else {
    throw Exception(data['message'] ?? 'Gagal mengambil data');
  }
}
  
static Future<dynamic> post(
  String endpoint,
  Map<String, dynamic> body,
) async {
  final response = await http.post(
    Uri.parse('$baseUrl/$endpoint'),
    headers: {
      'Content-Type': 'application/json',
    },
    body: jsonEncode(body),
  );

  final data = jsonDecode(response.body);

  if (response.statusCode >= 200 &&
      response.statusCode < 300) {
    return data;
  } else {
    throw Exception(data['message'] ?? 'Terjadi kesalahan');
  }
}

static Future <dynamic> PostAuth(
      String endpoint,
      Map<String, dynamic> body,
    ) async {
      final prefs = await SharedPreferences.getInstance();
      final token = prefs.getString('token');

      if (token == null) {
        throw Exception('Token login tidak ditemukan. Silakan login ulang.');
      }

      final response = await http.post(
        Uri.parse('$baseUrl/$endpoint'),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: jsonEncode(body),
      );

      final data = jsonDecode(response.body);

      if (response.statusCode >= 200 && response.statusCode < 300) {
        return data;
      } else {
        throw Exception(data['message'] ?? 'Gagal mengirim data');
      }
    }
}