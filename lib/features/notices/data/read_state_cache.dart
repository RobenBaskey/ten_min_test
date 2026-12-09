import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

/// Read flags saved on the device, as `{ noticeId: isRead }`.
///
/// The mock server forgets everything when the app restarts. These saved
/// flags are applied on top of what it returns, so a notice the student has
/// read stays read after a restart.
class ReadStateCache {
  ReadStateCache(this._prefs);

  final SharedPreferences _prefs;

  static const _key = 'notices.read_flags.v1';

  Map<String, bool> readAll() {
    final raw = _prefs.getString(_key);
    if (raw == null) return {};
    try {
      final decoded = jsonDecode(raw) as Map<String, dynamic>;
      return {
        for (final entry in decoded.entries)
          if (entry.value is bool) entry.key: entry.value as bool,
      };
    } on FormatException {
      return {};
    } on TypeError {
      return {};
    }
  }

  Future<void> save(Map<String, bool> updates) async {
    if (updates.isEmpty) return;
    final merged = readAll()..addAll(updates);
    await _prefs.setString(_key, jsonEncode(merged));
  }
}
