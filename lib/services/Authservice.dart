import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:medifind/models/user.dart';

class AuthService {
  final String baseUrl = 'http://192.168.223.229:3000/api/users/signup';
  // Replace with your backend IP
  Future<bool> signUp(User user) async {
    try {
      print(jsonEncode(user.toJson()));
      final response = await http.post(
        Uri.parse('$baseUrl'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode(user.toJson()),
      );

      print('Status: ${response.statusCode}');
      print('Body: ${response.body}');

      return response.statusCode == 201;
    } catch (e) {
      print('Error: $e');
      return false;
    }
  }
}

class AuthService2 {
  final String baseUrl =
      'http://192.168.223.229:3000/api/users/login'; // <- Update this

  Future<String?> signIn(User2 user) async {
    final url = Uri.parse('$baseUrl');

    final response = await http.post(
      url,
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(user.toJson()),
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return data['token']; // or user data if needed
    } else {
      print('Login failed: ${response.body}');
      return null;
    }
  }
}
