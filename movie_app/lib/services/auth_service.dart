import 'dart:convert';
import 'package:crypto/crypto.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/user.dart';

class AuthException implements Exception {
  final String message;
  AuthException(this.message);
}

class AuthService {
  static const _usersKey = 'users';
  static const _sessionKey = 'session_email';

  String _hash(String password) =>
      sha256.convert(utf8.encode(password)).toString();

  Future<List<User>> _loadUsers() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_usersKey);
    if (raw == null) return [];
    return (jsonDecode(raw) as List).map((j) => User.fromJson(j)).toList();
  }

  Future<void> _saveUsers(List<User> users) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(
        _usersKey, jsonEncode(users.map((u) => u.toJson()).toList()));
  }

  Future<void> _setSession(String email) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_sessionKey, email);
  }

  Future<User> register(String name, String email, String password) async {
    final users = await _loadUsers();
    final mail = email.trim().toLowerCase();
    if (users.any((u) => u.email == mail)) {
      throw AuthException('Email déjà utilisé');
    }
    final user = User(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      name: name.trim(),
      email: mail,
      passwordHash: _hash(password),
      createdAt: DateTime.now(),
    );
    users.add(user);
    await _saveUsers(users);
    await _setSession(mail);
    return user;
  }

  Future<User> login(String email, String password) async {
    final users = await _loadUsers();
    final mail = email.trim().toLowerCase();
    final matches = users.where(
            (u) => u.email == mail && u.passwordHash == _hash(password));
    if (matches.isEmpty) {
      throw AuthException('Email ou mot de passe incorrect');
    }
    await _setSession(mail);
    return matches.first;
  }

  Future<User?> currentUser() async {
    final prefs = await SharedPreferences.getInstance();
    final mail = prefs.getString(_sessionKey);
    if (mail == null) return null;
    final users = await _loadUsers();
    final matches = users.where((u) => u.email == mail);
    return matches.isEmpty ? null : matches.first;
  }

  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_sessionKey);
  }
}