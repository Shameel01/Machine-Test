import 'package:flutter/material.dart';
import 'package:machine_test/data/models/user.dart';
import 'package:machine_test/data/repositories/auth_repositories.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthProvider extends ChangeNotifier{
  final AuthRepository _repo = AuthRepository();
  bool _loading = false;
  User? _user;
  bool get loading => _loading;
  User? get user => _user;
  Future<bool> login(String email,String password)async{
    _loading = true;
    notifyListeners();
    final u = await _repo.authenticate(email, password);
    _loading = false;
      if (u != null) {
      _user = u;
      final prefs = await SharedPreferences.getInstance();
      await prefs.setInt('user_id', u.id!);
      await prefs.setString('user_name', u.name);
      await prefs.setString('user_email', u.email);
    notifyListeners();
    return true;
      }
      notifyListeners();
      return false;
  }
  Future<void> register(String name, String email, String password) async {
    _loading = true; notifyListeners();
     await _repo.registerUser(User(name: name, email: email, password: password));
    _loading = false; notifyListeners();
  }
  Future<void> loadFromPrefs() async {
    final prefs = await SharedPreferences.getInstance();
    final id = prefs.getInt('user_id');
    if (id != null) {
      _user = User(
        id: id,
        name: prefs.getString('user_name') ?? '',
        email: prefs.getString('user_email') ?? '',
        password: '',
      );
      notifyListeners();
    }
  }

  Future<void> logout() async {
    _user = null;
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
    notifyListeners();
  }
}