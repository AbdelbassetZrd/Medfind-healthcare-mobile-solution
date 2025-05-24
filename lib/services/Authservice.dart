import 'dart:convert';
import 'package:hive/hive.dart';
import 'package:http/http.dart' as http;
import 'package:medifind/models/user.dart';

class AuthService {
  final String baseUrl = 'http://192.168.223.229:3000/api/users/signup';
<<<<<<< HEAD
  // Replace with your backend IP
=======
>>>>>>> main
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

<<<<<<< HEAD
class AuthService2 {
  final String baseUrl =
      'http://192.168.223.229:3000/api/users/login'; // <- Update this
=======
/*class AuthService2 {
  final String baseUrl = 'http://172.20.10.4:3000/api/users/login';
>>>>>>> main

  Future<String?> signIn(User2 user) async {
    final url = Uri.parse(baseUrl);
    try {
      final response = await http.post(
        url,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode(user.toJson()),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return data['token'];
      } else {
        print('Login failed: ${response.body}');
        return null;
      }
    } catch (e) {
      print('Error: $e');
      return null;
    }
  }
}*/
class AuthService2 {
  final String baseUrl = 'http://192.168.223.229:3000/api/users/login';

  Future<String?> signIn(User2 user) async {
    final url = Uri.parse(baseUrl);
    try {
      final response = await http.post(
        url,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode(user.toJson()),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final token = data['token'];

        // Open authBox and save token
        final tokenBox = await Hive.openBox('tokenBox');
        await tokenBox.put('token', token);

        return token;
      } else {
        print('Login failed: ${response.body}');
        return null;
      }
    } catch (e) {
      print('Error: $e');
      return null;
    }
  }
}
