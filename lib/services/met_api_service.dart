import 'dart:convert';
import 'package:http/http.dart' as http;

class MetApiService {
  static const baseUrl = 'https://collectionapi.metmuseum.org/public/collection/v1';

  // 🔍 ค้นหาชิ้นงานจากคำค้นหา
  static Future<List<int>> searchObjects(String query) async {
    final url = Uri.parse('$baseUrl/search?q=$query&hasImages=true');
    final response = await http.get(url);
    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return List<int>.from(data['objectIDs'] ?? []).take(10).toList();
    } else {
      throw Exception('Search failed');
    }
  }

  // 📄 ดึงรายละเอียดแต่ละชิ้นงาน
  static Future<Map<String, dynamic>> fetchObjectDetail(int objectId) async {
    final url = Uri.parse('$baseUrl/objects/$objectId');
    final response = await http.get(url);
    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception('Object not found');
    }
  }
}
