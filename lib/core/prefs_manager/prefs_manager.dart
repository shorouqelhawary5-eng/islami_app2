import 'package:shared_preferences/shared_preferences.dart';

class PrefsManager {
  static const String _onboardingScreenKey = "/onboarding_screen";
  static const String recentKey = 'recent_suras';
  static late SharedPreferences prefs;

  static Future<bool> isOnboarding() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_onboardingScreenKey) ?? false;
  }

  static Future<void> setOnboardingSeen() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_onboardingScreenKey, true);
  }

  static Future<void> init() async {
    prefs = await SharedPreferences.getInstance();
  }

  static List<int> getRecent() {
    return (prefs.getStringList(recentKey) ?? []).map(int.parse).toList();
  }

  static Future<void> addRecent(int index) async {
    final list = getRecent();
    list.remove(index);
    list.insert(0, index);
    await prefs.setStringList(
      recentKey,
      list.take(5).map((e) => e.toString()).toList(), // 5 بس
    );
  }
}
