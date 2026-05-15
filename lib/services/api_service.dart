import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  // ==========================================
  // ANDROID EMULATOR URL
  // ==========================================

  static const String baseUrl = "http://10.0.2.2:5000";

  // ==========================================
  // MODEL 1 — INTRUSION DETECTION
  // ==========================================

  static Future<String> predictIntrusion({
    required int duration,
    required int srcBytes,
    required int dstBytes,
    required int count,
  }) async {
    try {
      final response = await http
          .post(
            Uri.parse('$baseUrl/predict_intrusion'),

            headers: {'Content-Type': 'application/json'},

            body: jsonEncode({
              'duration': duration,
              'src_bytes': srcBytes,
              'dst_bytes': dstBytes,
              'count': count,
            }),
          )
          .timeout(const Duration(seconds: 10));

      print("Intrusion Response: ${response.body}");

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);

        return data['prediction'].toString();
      }

      return "Server Error";
    } catch (e) {
      print("Intrusion Error: $e");

      return "Connection Error";
    }
  }

  // ==========================================
  // MODEL 2 — BREACH RISK
  // ==========================================

  static Future<String> predictBreach({
    required String sector,
    required String method,
  }) async {
    try {
      final response = await http
          .post(
            Uri.parse('$baseUrl/predict_breach'),

            headers: {'Content-Type': 'application/json'},

            body: jsonEncode({'sector': sector, 'method': method}),
          )
          .timeout(const Duration(seconds: 10));

      print("Breach Response: ${response.body}");

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);

        return data['risk'].toString();
      }

      return "Server Error";
    } catch (e) {
      print("Breach Error: $e");

      return "Connection Error";
    }
  }

  // ==========================================
  // MODEL 3 — CVE ANALYSIS
  // ==========================================

  static Future<Map<String, dynamic>> predictCVE({
    required String description,
    required double score,
  }) async {
    try {
      final response = await http
          .post(
            Uri.parse('$baseUrl/predict_cve'),

            headers: {'Content-Type': 'application/json'},

            body: jsonEncode({'description': description, 'score': score}),
          )
          .timeout(const Duration(seconds: 10));

      print("CVE Response: ${response.body}");

      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      }

      return {"risk": "Server Error"};
    } catch (e) {
      print("CVE Error: $e");

      return {"risk": "Connection Error"};
    }
  }
}
