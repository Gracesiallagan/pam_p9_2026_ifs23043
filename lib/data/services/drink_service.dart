import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../core/constants/api_constants.dart';

class DrinkService {
  static Future<Map<String, dynamic>> getDrinks(int page) async {
    final response = await http.get(
      Uri.parse("${ApiConstants.motivations}?page=$page&per_page=10"),
    );

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception("Gagal memuat rekomendasi minuman");
    }
  }

  static Future<void> generateDrinks(String keyword, int total) async {
    final response = await http.post(
      Uri.parse(ApiConstants.generate),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({
        "theme": keyword,
        "total": total,
      }),
    );

    if (response.statusCode != 200) {
      throw Exception("Gagal generate rekomendasi minuman");
    }
  }
}
