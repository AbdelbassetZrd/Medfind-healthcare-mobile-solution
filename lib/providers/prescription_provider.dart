import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:http/http.dart' as http;
import 'package:medifind/models/prescriptions.dart';

class PrescriptionProvider extends ChangeNotifier {
  static const api = "http://192.168.176.229:3000/api/users/myPrescriptions";

  bool isLoading = true;
  String error = "";
  List<Prescription> prescriptions = [];

  Future<void> getDatafromAPI() async {
    try {
      var tokenBox = Hive.box('tokenBox');
      String? token = tokenBox.get('token');

      if (token == null) {
        print('No token found, please login');
        return;
      }
      final response = await http.get(
        Uri.parse(api),
        headers: {
          "Authorization": "Bearer $token",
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
