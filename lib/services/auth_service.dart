import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class AuthService {
  final String _baseUrl = 'https://food-shazam-api-66tn.onrender.com/v1';
  final _storage = const FlutterSecureStorage();

  Map<String, String> get _headers => {
    'Content-Type': 'application/json',
    'Accept': 'application/json',
  };

  // Helper to save session data
  Future<void> _saveSession(Map<String, dynamic> data) async {
    await _storage.write(key: 'auth_token', value: data['token']);
    // Storing the user name and email for UI use
    if (data['user'] != null) {
      await _storage.write(key: 'user_name', value: data['user']['name']);
      await _storage.write(key: 'user_email', value: data['user']['email']);
    }
  }

  Future<bool> register(String name, String email, String password) async {
    final url = Uri.parse('$_baseUrl/register');
    try {
      final response = await http.post(
        url,
        headers: _headers,
        body: jsonEncode({
          'name': name,
          'email': email,
          'password': password,
          'role': 3,
          'password_confirmation': password,
        }),
      );

      if (response.statusCode == 201 || response.statusCode == 200) {
        final data = jsonDecode(response.body);
        await _saveSession(data); // Use helper
        return true;
      }
      return false;
    } catch (e) {
      return false;
    }
  }

  Future<bool> login(String email, String password) async {
    final url = Uri.parse('$_baseUrl/login');
    try {
      final response = await http.post(
        url,
        headers: _headers,
        body: jsonEncode({'email': email, 'password': password}),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        await _saveSession(data); // Use helper
        return true;
      }
      return false;
    } catch (e) {
      return false;
    }
  }

  // --- GETTERS FOR UI ---

  Future<String?> getToken() async => await _storage.read(key: 'auth_token');

  Future<String?> getUserName() async => await _storage.read(key: 'user_name');

  Future<void> logout() async {
    await _storage.deleteAll();
  }
}
