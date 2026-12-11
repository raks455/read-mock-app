import 'package:shared_preferences/shared_preferences.dart';

import '../../../constant/share_preference_key.dart';

abstract class LocalSource {
  Future<bool> get isAppFirstOnboarded;
  Future<void> setAppFirstOnboarded();
}

class LocalSourceImpl implements LocalSource {
  final SharedPreferences sharedPreferences;

  LocalSourceImpl({required this.sharedPreferences});

  @override
  Future<bool> get isAppFirstOnboarded async {
    return sharedPreferences.getBool(SharedPreferenceKey.appFirstOnboarded) ??
        false;
  }

  @override
  Future<void> setAppFirstOnboarded() async {
    await sharedPreferences.setBool(
        SharedPreferenceKey.appFirstOnboarded, true);
  }
}
