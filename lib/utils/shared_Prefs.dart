import 'package:shared_preferences/shared_preferences.dart';
class SharedPrefs {
  static Future<void>saveTocken(String token)async{
    final prefs=await SharedPreferences.getInstance();
    await prefs.setString('token', token); // save the tocken get in login time that time they pass tocken we store in shared preference
  }

  static Future<String?>getToken()async{
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('token');// if any time need this token we can call this function getToken
  }
}