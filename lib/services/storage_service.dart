import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/growth_value.dart';

class StorageService {
  static const _growthKey = 'growth_dimensions';
  static const _completedEventsKey = 'completed_events';

  // ---- 成长值 ----
  static Future<void> saveGrowth(List<GrowthDimension> dims) async {
    final prefs = await SharedPreferences.getInstance();
    final data = dims.map((d) => {
      'id': d.id,
      'value': d.value,
    }).toList();
    await prefs.setString(_growthKey, jsonEncode(data));
  }

  static Future<List<GrowthDimension>?> loadGrowth(List<GrowthDimension> defaults) async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_growthKey);
    if (raw == null) return null;

    try {
      final List<dynamic> data = jsonDecode(raw);
      final map = <String, int>{};
      for (final item in data) {
        map[item['id']] = item['value'];
      }
      return defaults.map((d) => d.copyWith(value: map[d.id] ?? d.value)).toList();
    } catch (_) {
      return null;
    }
  }

  // ---- 已完成的剧情 ----
  static Future<void> markEventCompleted(String eventId) async {
    final prefs = await SharedPreferences.getInstance();
    final completed = prefs.getStringList(_completedEventsKey) ?? [];
    if (!completed.contains(eventId)) {
      completed.add(eventId);
      await prefs.setStringList(_completedEventsKey, completed);
    }
  }

  static Future<Set<String>> loadCompletedEvents() async {
    final prefs = await SharedPreferences.getInstance();
    final completed = prefs.getStringList(_completedEventsKey) ?? [];
    return completed.toSet();
  }
}
