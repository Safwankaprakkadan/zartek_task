import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:zartek/models/category_model.dart';
import 'package:zartek/services/menu_seed.dart';

class ApiService {
  static const url = 'https://faheemkodi.github.io/mock-menu-api/menu.json';

  static List<CategoryModel> _parseMenu(Map<String, dynamic> data) {
    return (data['categories'] as List)
        .map((e) => CategoryModel.fromJson(e))
        .toList();
  }

  static Future<List<CategoryModel>> fetchMenu() async {
    try {
      final res = await http.get(Uri.parse(url));
      if (res.statusCode >= 200 && res.statusCode < 300) {
        final data = jsonDecode(res.body) as Map<String, dynamic>;
        return _parseMenu(data);
      }
    } catch (_) {}

    final fallback = jsonDecode(menuSeedJson) as Map<String, dynamic>;
    return _parseMenu(fallback);
  }
}
