import 'dart:convert';
import 'package:http/http.dart' as http;

class AuthService {
  static Future<http.Response> signUp({
    required String email,
    required String password,
  }) async {
    const String url = ''; // Replace with your backend route

    try {
      final response = await http.post(
        Uri.parse(url),
        headers: {
          'Content-Type': 'application/json',
        },
        body: jsonEncode({
          'email': email,
          'password': password,
        }),
      );

      return response;
    } catch (e) {
      throw Exception('Sign up failed: $e');
    }
  }

  static Future<http.Response> signIn({
    required String email,
    required String password,
  }) async {
    const String url = ''; // Replace with your backend route
    try {
      final response = await http.post(
        Uri.parse(url),
        headers: {
          'Content-Type': 'application/json',
        },
        body: jsonEncode({
          'email': email,
          'password': password,
        }),
      );

      return response;
    } catch (e) {
      throw Exception('Sign in failed: $e');
    }
  }

  static Future<http.Response> forgotPassword({
  required String forgot,
}) async {
  const String url = ''; // Replace with your backend route

  try {
    final response = await http.post(
      Uri.parse(url),
      headers: {
        'Content-Type': 'application/json',
      },
      body: jsonEncode({'forgot': forgot}),
    );

    return response;
  } catch (e) {
    throw Exception('Password reset failed: $e');
  }
}

}
