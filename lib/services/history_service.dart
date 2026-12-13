import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

class HistoryService {
  static const _key = 'qress_history';

  static Future<void> add(String type, String value) async {
    final prefs = await SharedPreferences.getInstance();
    final items = await getAll();
    items.insert(0, {'type': type, 'value': value});
    if (items.length > 100) items.removeRange(100, items.length);
    await prefs.setString(_key, jsonEncode(items));
  }

  static Future<List<Map<String, String>>> getAll() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_key);
    if (raw == null) return [];
    try {
      final decoded = jsonDecode(raw) as List<dynamic>;
      return decoded.map((e) => Map<String, String>.from(e as Map)).toList();
    } catch (_) {
      return [];
    }
  }

  static Future<void> clear() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_key);
  }
}
