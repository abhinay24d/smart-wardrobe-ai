import 'package:shared_preferences/shared_preferences.dart';

class SessionManager {

  // SAVE LOGIN
  static Future saveLogin(
      String email) async {

    final prefs =
        await SharedPreferences.getInstance();

    await prefs.setBool(
      "isLoggedIn",
      true,
    );

    await prefs.setString(
      "email",
      email,
    );
  }

  // CHECK LOGIN
  static Future<bool> isLoggedIn()
  async {

    final prefs =
        await SharedPreferences.getInstance();

    return prefs.getBool(
          "isLoggedIn",
        ) ??
        false;
  }

  // GET EMAIL
  static Future<String> getEmail()
  async {

    final prefs =
        await SharedPreferences.getInstance();

    return prefs.getString(
          "email",
        ) ??
        "";
  }

  // LOGOUT
  static Future logout() async {

    final prefs =
        await SharedPreferences.getInstance();

    await prefs.clear();
  }
}