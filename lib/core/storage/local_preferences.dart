import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

final sharedPreferencesProvider = Provider<SharedPreferences>((ref) {
  throw UnimplementedError('SharedPreferences must be overridden in bootstrap.');
});

class LocalPreferences {
  const LocalPreferences(this._prefs);

  final SharedPreferences _prefs;

  String? readString(String key) => _prefs.getString(key);

  Future<void> writeString(String key, String value) {
    return _prefs.setString(key, value);
  }

  Future<void> remove(String key) => _prefs.remove(key);
}

final localPreferencesProvider = Provider<LocalPreferences>((ref) {
  return LocalPreferences(ref.watch(sharedPreferencesProvider));
});
