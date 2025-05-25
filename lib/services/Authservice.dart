import 'dart:convert';
import 'package:hive/hive.dart';
import 'package:http/http.dart' as http;
import 'package:medifind/models/user.dart';

class AuthService {

  Future<bool> signupAndSendOtp(User user,
      {String phone = '', String role = 'user'}) async {
    final url = Uri.parse('http://192.168.176.229:3000/api/users/signup');

    final Map<String, dynamic> requestBody = user.toJson()
      ..addAll({
        'phone': phone,
        'role': role,
      });
    try {
      final response = await http.post(
        url,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode(requestBody),
      );

      if (response.statusCode == 201) {
        print('Signup successful and OTP sent');
        return true;
      } else {
        print('Signup failed: ${response.body}');
        return false;
      }
    } catch (e) {
      print('Signup error: $e');
      return false;
    }
  }

  Future<bool> verifyOtp(String email, String otp) async {
    final url = Uri.parse('http://192.168.176.229:3000/api/users/verify-otp');

    try {
      final response = await http.post(
        url,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'email': email,
          'otp': otp,
        }),
      );

      if (response.statusCode == 200) {
        print('OTP verified successfully');
        return true;
      } else {
        print('OTP verification failed: ${response.body}');
        return false;
      }
    } catch (e) {
      print('Error verifying OTP: $e');
      return false;
    }
  }

  final String baseUrl = "http://192.168.176.229:3000/api/users";

  Future<bool> resendOtp(String email) async {
    final response = await http.post(
      Uri.parse('$baseUrl/resend-otp'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'email': email}),
    );

    return response.statusCode == 200;
  }
}

class AuthService2 {

  final String baseUrl = 'http://192.168.176.229:3000/api/users/login';


  Future<String?> signIn(User2 user) async {
    final url = Uri.parse(baseUrl);

    try {
      final response = await http.post(
        url,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode(user.toJson()),
      );

      if (response.statusCode == 200) {
        final Map<String, dynamic> data = jsonDecode(response.body);
        final String? token = data['token'];

        if (token != null) {
          final tokenBox = await Hive.openBox('tokenBox');
          await tokenBox.put('token', token);
          return token;
        } else {
          print('Token not found in response.');
          return null;
        }
      } else {
        print(
            'Login failed with status ${response.statusCode}: ${response.body}');
        return null;
      }
    } catch (e) {
      print('Login request error: $e');
      return null;
    }
  }

  Future<String?> getToken() async {
    final tokenBox = await Hive.openBox('tokenBox');
    return tokenBox.get('token');
  }

  Future<void> logout() async {
    final tokenBox = await Hive.openBox('tokenBox');
    await tokenBox.delete('token');
    await tokenBox.close();
  }
}

class ApiService {
  final String baseUrl = 'http://192.168.176.229:3000';

  Future<Map<String, dynamic>> getUserProfile(String token) async {
    final response = await http.get(
      Uri.parse('$baseUrl/api/users/me'),
      headers: {
        'Authorization': 'Bearer $token',
        'Content-Type': 'application/json',
      },
    );

    print('Response Code: ${response.statusCode}');
    print('Response Body: ${response.body}');

    if (response.statusCode == 200) {
      return json.decode(response.body);
    } else {
      throw Exception('Failed to load profile: ${response.statusCode}');
    }
  }
}

class AuthService3 {
  final String baseUrl = 'http://192.168.176.229:3000/api/users';

  Future<String?> forgotPassword(String email) async {
    final url = Uri.parse('$baseUrl/forgotPassword');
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
