import 'package:shared_preferences/shared_preferences.dart';
import '../models/user.dart';

class UserService {
  // Clés pour SharedPreferences
  static const String _keyCurrentUserEmail = "current_user_email";
  static const String _keyCurrentUserName = "current_user_name";

  // SP SAVE - Sauvegarder l'utilisateur actuel
  Future<void> saveCurrentUser(User user) async {
    await SharedPreferences.getInstance().then((sp) async {
      await sp.setString(_keyCurrentUserEmail, user.email);
      await sp.setString(_keyCurrentUserName, user.fullName);
      print("User Saved Successfully");
    });
  }

  // SP GET - Récupérer l'utilisateur actuel
  Future<User> getCurrentUser() async {
    User u = User();
    await SharedPreferences.getInstance().then((sp) {
      String? email = sp.getString(_keyCurrentUserEmail);
      String? fullName = sp.getString(_keyCurrentUserName);
      
      if (email != null && fullName != null) {
        u.email = email;
        u.fullName = fullName;
        print("Success!!! User retrieved: ${u.toString()}");
      } else {
        print("No user found in SharedPreferences");
      }
    });
    return u;
  }

  // SP CLEAR - Supprimer les données de l'utilisateur actuel
  Future<void> clearCurrentUser() async {
    await SharedPreferences.getInstance().then((sp) async {
      await sp.remove(_keyCurrentUserEmail);
      await sp.remove(_keyCurrentUserName);
      print("User data cleared successfully");
    });
  }
}

