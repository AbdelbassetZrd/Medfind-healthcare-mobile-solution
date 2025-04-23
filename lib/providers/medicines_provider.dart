import 'package:flutter/cupertino.dart';
import 'package:http/http.dart' as http;
import 'package:medifind/models/Medicines.dart';
import 'dart:convert';

class MedicinesProvider extends ChangeNotifier {
  static const api = "http://192.168.83.229:80/api/Medicines//getAllMedics";
  bool isLoading = true;
  String error = "";
  List<Medicines> medicines = [];

  Future<void> getDatafromAPI() async {
    try {
      http.Response response = await http.get(Uri.parse(api));

      if (response.statusCode == 200) {
        medicines = medicinesFromJson(response.body);
      } else {
        error = "Error ${response.statusCode}";
      }
    } catch (e) {
      error = e.toString();
    }

    isLoading = false;
    notifyListeners();
  }

  List<Medicines> medicinesFromJson(String str) {
    final jsonResult = json.decode(str);

    // Safely access the inner list
    final List<dynamic> dataList = jsonResult['data']['data'];

    return dataList.map((item) => Medicines.fromJson(item)).toList();
  }
}
