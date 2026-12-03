import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive_flutter/hive_flutter.dart';

/// Persists the user's chosen theme mode (light / dark / follow system) in a
/// small on-device Hive box. This is a per-device UI preference, not app
/// data, so it deliberately never touches Firestore — no network round trip
/// needed just to remember how someone likes their app to look.
class ThemeCubit extends Cubit<ThemeMode> {
  static const _boxName = 'settings';
  static const _key = 'themeMode';

  final Box<String> _box;

  ThemeCubit._(this._box, ThemeMode initial) : super(initial);

  /// Opens the Hive box and restores the last-saved mode. Call once, before
  /// [runApp] — `Hive.initFlutter()` must already have run.
  static Future<ThemeCubit> create() async {
    final box = await Hive.openBox<String>(_boxName);
    return ThemeCubit._(box, _decode(box.get(_key)));
  }

  void setThemeMode(ThemeMode mode) {
    if (mode == state) return;
    emit(mode);
    _box.put(_key, _encode(mode));
  }

  /// Cycles system -> light -> dark -> system, for a single tap toggle.
  void cycle() {
    const order = [ThemeMode.system, ThemeMode.light, ThemeMode.dark];
    setThemeMode(order[(order.indexOf(state) + 1) % order.length]);
  }

  static ThemeMode _decode(String? value) => switch (value) {
    'light' => ThemeMode.light,
    'dark' => ThemeMode.dark,
    _ => ThemeMode.system,
  };

  static String _encode(ThemeMode mode) => switch (mode) {
    ThemeMode.light => 'light',
    ThemeMode.dark => 'dark',
    ThemeMode.system => 'system',
  };
}
