import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:medifind/models/prescriptions.dart';
class PrescriptionProvider extends ChangeNotifier {
  static const api = "";
  bool isLoading = true;
  String error = "";
  List<Prescription> prescriptions =[];
  Future<void> getDatafromAPI() async {
    try {
      http.Response response = await http.get(Uri.parse(api));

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
    final List<dynamic> dataList = jsonResult['data']['data'];

    return dataList.map((item) => Prescription.fromJson(item)).toList();
  }
}
