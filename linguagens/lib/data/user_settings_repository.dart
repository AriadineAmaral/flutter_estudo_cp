import 'dart:convert';

import 'package:linguagens/model/linguagem.dart';
import 'package:shared_preferences/shared_preferences.dart';

class UserSettingsRepository {
  static const _key = 'linguagem';

  Future<Linguagem?> getLinguagem() async {
    final prefs = await SharedPreferences.getInstance();
    final jsonStr = prefs.getString(_key);
    if (jsonStr == null) return null;
    try {
      final map = jsonDecode(jsonStr) as Map<String, dynamic>;
      return Linguagem.fromJson(map);
    } catch (_) {
      return null;
    }
  }

  Future<void> clearLinguagem() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_key);
  }

  // Future<void> addRecentLinguagem(Linguagem linguagem) async {
  //   final prefs = await SharedPreferences.getInstance();
  //   await prefs.setString(_key, jsonEncode(linguagem.toJson()));
  // }


  Future<void> addRecentLinguagem(Linguagem linguagem) async {
  final prefs = await SharedPreferences.getInstance();
  final jsonStr = jsonEncode(linguagem.toJson());
  await prefs.setString(_key, jsonStr);
}

}
