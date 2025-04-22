import 'package:flutter/cupertino.dart';
import 'package:http/http.dart' as http;
import 'package:medifind/models/Medicines.dart';
class MedicinesProvider extends ChangeNotifier{

  static const api ="http://10.0.2.2:80/api/Medicines/getAllMedics";
  bool isLoading = true;
  String error = "";
  List<Medicines> medicines = [];
  Future<void> getDatafromAPI() async {
    try {
      http.Response response = await http.post(Uri.parse(api));

      if (response.statusCode == 200) {
     medicines = medicinesFromJson(response.body) ; // Make sure this is the right return type
      } else {
        error = response.statusCode.toString();
      }
    } catch (e) {
      error = e.toString(); // Optional: store the error
    }
    isLoading = false;
    notifyListeners();

  }}
