import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class UserService extends ChangeNotifier {
  static final UserService _instance = UserService._internal();
  factory UserService() => _instance;
  UserService._internal();

  static const String _currentUserKey = 'current_user';
  static const String _registeredAccountsKey = 'registered_accounts';

  String _name = '';
  String _email = '';
  String _phone = '';
  String _company = '';
  bool _isLoggedIn = false;
  bool _isInitialized = false;

  String get name => _name;
  String get email => _email;
  String get phone => _phone;
  String get company => _company;
  bool get isLoggedIn => _isLoggedIn;
  bool get isInitialized => _isInitialized;

  String get displayName {
    if (_name.isNotEmpty) return _name;
    if (_email.isNotEmpty) return _email.split('@').first;
    return 'Utilisateur';
  }

  String get initials {
    final parts = displayName.trim().split(' ');
    if (parts.length >= 2) {
      return '${parts[0][0]}${parts[1][0]}'.toUpperCase();
    }
    return displayName.substring(0, displayName.length >= 2 ? 2 : 1).toUpperCase();
  }

  /// Initialize - load saved session
  Future<void> init() async {
    if (_isInitialized) return;
    final prefs = await SharedPreferences.getInstance();
    final userData = prefs.getString(_currentUserKey);
    if (userData != null) {
      final map = json.decode(userData) as Map<String, dynamic>;
      _name = map['name'] ?? '';
      _email = map['email'] ?? '';
      _phone = map['phone'] ?? '';
      _company = map['company'] ?? '';
      _isLoggedIn = true;
    }
    _isInitialized = true;
    notifyListeners();
  }

  /// Register a new account locally
  Future<String?> register({
    required String name,
    required String email,
    required String password,
    String phone = '',
    String company = '',
  }) async {
    final prefs = await SharedPreferences.getInstance();
    final accountsJson = prefs.getString(_registeredAccountsKey);
    final Map<String, dynamic> accounts = accountsJson != null
        ? json.decode(accountsJson) as Map<String, dynamic>
        : {};

    final emailKey = email.toLowerCase().trim();

    if (accounts.containsKey(emailKey)) {
      return 'Un compte existe déjà avec cet email.';
    }

    accounts[emailKey] = {
      'name': name.trim(),
      'email': emailKey,
      'password': password,
      'phone': phone.trim(),
      'company': company.trim(),
    };

    await prefs.setString(_registeredAccountsKey, json.encode(accounts));

    // Auto-login after register
    _name = name.trim();
    _email = emailKey;
    _phone = phone.trim();
    _company = company.trim();
    _isLoggedIn = true;
    await _saveSession();
    notifyListeners();

    return null; // success
  }

  /// Login with email + password
  Future<String?> login({required String email, required String password}) async {
    final prefs = await SharedPreferences.getInstance();
    final accountsJson = prefs.getString(_registeredAccountsKey);

    if (accountsJson == null) {
      return 'Aucun compte trouvé. Veuillez vous inscrire.';
    }

    final accounts = json.decode(accountsJson) as Map<String, dynamic>;
    final emailKey = email.toLowerCase().trim();

    if (!accounts.containsKey(emailKey)) {
      return 'Aucun compte associé à cet email.';
    }

    final account = accounts[emailKey] as Map<String, dynamic>;

    if (account['password'] != password) {
      return 'Mot de passe incorrect.';
    }

    _name = account['name'] ?? '';
    _email = account['email'] ?? '';
    _phone = account['phone'] ?? '';
    _company = account['company'] ?? '';
    _isLoggedIn = true;
    await _saveSession();
    notifyListeners();

    return null; // success
  }

  Future<void> updateProfile({String? name, String? phone, String? company}) async {
    if (name != null) _name = name;
    if (phone != null) _phone = phone;
    if (company != null) _company = company;
    await _saveSession();
    notifyListeners();
  }

  Future<void> logout() async {
    _name = '';
    _email = '';
    _phone = '';
    _company = '';
    _isLoggedIn = false;
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_currentUserKey);
    notifyListeners();
  }

  Future<void> _saveSession() async {
    final prefs = await SharedPreferences.getInstance();
    final userData = json.encode({
      'name': _name,
      'email': _email,
      'phone': _phone,
      'company': _company,
    });
    await prefs.setString(_currentUserKey, userData);
  }
}
