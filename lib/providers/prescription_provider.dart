import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:medifind/models/prescriptions.dart';

class PrescriptionProvider extends ChangeNotifier {
  static const api = "http://192.168.223.229:3000/api/users/myPrescriptions";

  bool isLoading = true;
  String error = "";
  List<Prescription> prescriptions = [];

  Future<void> getDatafromAPI() async {
    try {
      final response = await http.get(
        Uri.parse(api),
        headers: {
          "Authorization": "Bearer eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6IjY4MGUxYTMxYmJiNWY1MjMwZTAyMmQ4ZCIsImlhdCI6MTc0NTg4MTQwNywiZXhwIjoxNzUzNjU3NDA3fQ.kzG99h52S7haSSxRjWp6loPoGr0uTRhWcWaxMlVSU7w",
          "Content-Type": "application/json",
        },
      );

      if (response.statusCode == 200) {
        prescriptions = prescripionFromJson(response.body);
      } else {
        error = "Error ${response.statusCode}";
      }
    } catch (e) {
      error = e.toString();
    }

    isLoading = false;
    notifyListeners();
  }
  List<Prescription> prescripionFromJson(String str) {
    final jsonResult = json.decode(str);

    // Safely access the inner list
    final List<dynamic> dataList = jsonResult['data']['prescriptions'];

    return dataList.map((item) => Prescription.fromJson(item)).toList();
  }
}
