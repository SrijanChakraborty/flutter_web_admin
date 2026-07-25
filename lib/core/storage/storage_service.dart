import 'package:get_storage/get_storage.dart';

class StorageService {
  static final GetStorage _box = GetStorage();

  // Storage Keys
  static const String usersKey = "users";
  static const String loginKey = "is_login";
  static const String currentUserKey = "current_user";

  // Login Status

  static bool get isLoggedIn => _box.read(loginKey) ?? false;

  static set isLoggedIn(bool value) => _box.write(loginKey, value);

  // Current User

  static Map<String, dynamic>? get currentUser {
    final data = _box.read(currentUserKey);

    if (data == null) return null;

    return Map<String, dynamic>.from(data);
  }

  static set currentUser(Map<String, dynamic>? value) {
    if (value == null) {
      _box.remove(currentUserKey);
    } else {
      _box.write(currentUserKey, value);
    }
  }

  // User List

  static List<Map<String, dynamic>> get users {
    final List list = _box.read(usersKey) ?? [];

    return list.map((e) => Map<String, dynamic>.from(e)).toList();
  }

  static void saveUsers(List<Map<String, dynamic>> users) {
    _box.write(usersKey, users);
  }

  // Logout

  static void logout() {
    isLoggedIn = false;
    currentUser = null;
  }
}
