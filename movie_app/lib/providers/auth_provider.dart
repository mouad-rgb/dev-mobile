import 'package:flutter/foundation.dart';
import '../models/user.dart';
import '../services/auth_service.dart';

class AuthProvider extends ChangeNotifier {
  final _service = AuthService();
  User? user;
  bool ready = false;

  Future<void> init() async {
    user = await _service.currentUser();
    ready = true;
    notifyListeners();
  }

  /// Returns an error message, or null on success.
  Future<String?> login(String email, String password) async {
    try {
      user = await _service.login(email, password);
      notifyListeners();
      return null;
    } on AuthException catch (e) {
      return e.message;
    }
  }

  Future<String?> register(String name, String email, String password) async {
    try {
      user = await _service.register(name, email, password);
      notifyListeners();
      return null;
    } on AuthException catch (e) {
      return e.message;
    }
  }

  Future<void> logout() async {
    await _service.logout();
    user = null;
    notifyListeners();
  }
}