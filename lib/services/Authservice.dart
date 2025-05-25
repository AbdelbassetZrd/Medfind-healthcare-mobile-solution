import 'dart:convert';
import 'package:hive/hive.dart';
import 'package:http/http.dart' as http;
import 'package:medifind/models/user.dart';

class AuthService {
  final String baseUrl = 'http://192.168.176.229:3000';

  // Signup and send OTP
  Future<bool> signupAndSendOtp(User user,
      {String phone = '', String role = 'user'}) async {

    final url = Uri.parse('$baseUrl/api/users/signup');
    final Map<String, dynamic> requestBody = user.toJson()
      ..addAll({'phone': phone, 'role': role});
    try {
      final response = await http.post(
        url,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode(requestBody),
      );
      return response.statusCode == 201;
    } catch (e) {
      print('Signup error: $e');
      return false;
    }
  }

  // Verify OTP
  Future<bool> verifyOtp(String email, String otp) async {

    final url = Uri.parse('$baseUrl/api/users/verify-otp');

    try {
      final response = await http.post(
        url,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({'email': email, 'otp': otp}),
      );
      return response.statusCode == 200;
    } catch (e) {
      print('Error verifying OTP: $e');
      return false;
    }
  }


  // Resend OTP

  Future<bool> resendOtp(String email) async {
    final url = Uri.parse('$baseUrl/api/users/resend-otp');
    try {
      final response = await http.post(
        url,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({'email': email}),
      );
      return response.statusCode == 200;
    } catch (e) {
      print('Error resending OTP: $e');
      return false;
    }
  }

}

class AuthService2 {


  // Sign In
  Future<String?> signIn(User2 user) async {
    final url = Uri.parse('$baseUrl/api/users/login');
    try {
      final response = await http.post(
        url,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode(user.toJson()),
      );
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final String? token = data['token'];
        if (token != null) {
          final tokenBox = await Hive.openBox('tokenBox');
          await tokenBox.put('token', token);
          return token;
        }
      }
      print('Login failed: ${response.body}');
      return null;
    } catch (e) {
      print('Login request error: $e');
      return null;
    }
  }

  // Get token from local storage
  Future<String?> getToken() async {
    final tokenBox = await Hive.openBox('tokenBox');
    return tokenBox.get('token');
  }

  // Logout
  Future<void> logout() async {
    final tokenBox = await Hive.openBox('tokenBox');
    await tokenBox.delete('token');
    await tokenBox.close();
  }
}

class ApiService {
  final String baseUrl = 'http://192.168.176.229:3000';

  // Get user profile
  Future<Map<String, dynamic>> getUserProfile(String token) async {
    final url = Uri.parse('$baseUrl/api/users/me');
    final response = await http.get(
      url,
      headers: {
        'Authorization': 'Bearer $token',
        'Content-Type': 'application/json',
      },
    );
    if (response.statusCode == 200) {
      return json.decode(response.body);
    } else {
      throw Exception('Failed to load profile: ${response.statusCode}');
    }
  }

}

class AuthService3 {
 

  // Forgot password
  Future<String?> forgotPassword(String email) async {
    final url = Uri.parse('$baseUrl/api/users/forgotPassword');
    try {
      final response = await http.post(
        url,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({'email': email}),
      );
      final data = jsonDecode(response.body);
      if (response.statusCode == 200 && data['status'] == 'success') {
        return null;
      } else {
        return data['message'] ?? 'Unknown error';
      }
    } catch (e) {
      return "Server error. Please try again.";
    }
  }
}
