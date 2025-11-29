import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class UserProvider extends ChangeNotifier {
  static const String _userListKey = 'user_list';

  List<String> _users = [];
  List<String> get users => _users;

  UserProvider() {
    _loadUsers();
  }

  void _loadUsers() async {
    final pref = await SharedPreferences.getInstance();
    _users = pref.getStringList(_userListKey) ?? [];
    notifyListeners();
  }

  Future<void> addUser(String name) async {
    final pref = await SharedPreferences.getInstance();

    _users.add(name);
    pref.setStringList(_userListKey, _users);

    notifyListeners();
  }
}