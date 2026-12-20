import 'package:shared_preferences/shared_preferences.dart';

class PrefsManager {
  static const String _onboardingScreenKey = "/onboarding_screen";

  static Future<bool> isOnboarding() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_onboardingScreenKey) ?? false;
  }

  static Future<void> setOnboardingSeen() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_onboardingScreenKey, true);
  }
}
