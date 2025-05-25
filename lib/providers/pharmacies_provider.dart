import 'package:flutter/cupertino.dart';
import 'package:hive/hive.dart';
import 'package:http/http.dart' as http;
import 'package:medifind/models/Pharmacies.dart';
import 'dart:convert';
import 'package:geolocator/geolocator.dart';

class pharmaciesprovider extends ChangeNotifier {
  String brandname;
  pharmaciesprovider({
    this.brandname = "",
  });
  bool isLoading = true;
  String error = "";
  List<Pharmacies> pharmacie = [];
  Future<Position> _determinePosition() async {
    bool serviceEnabled;
    LocationPermission permission;

    // Check if location services are enabled
    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      return Future.error('Location services are disabled.');
    }

    // Check permission
    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        return Future.error('Location permissions are denied');
      }
    }

    if (permission == LocationPermission.deniedForever) {
      return Future.error('Location permissions are permanently denied.');
    }

    // Get position
    return await Geolocator.getCurrentPosition();
  }
  void serchbybrandname({required String sbname}) async {
    brandname = sbname;
    notifyListeners();
  }

  Future<void> getDatafromAPI() async {
    try {
        var tokenBox = Hive.box('tokenBox');
        String? token = tokenBox.get('token');

        if (token == null) {
          print('No token found, please login');
          return;
        }
      Position position = await _determinePosition();

      String api ="http://192.168.176.229:3000/api/pharmacies/searchMedic?medicineName=$brandname &userLng=${position.longitude}&userLat=${position.latitude}&radius=99";


          /*"http://192.168.223.229:3000/api/medicines/getMedicines?brandName=$brandname";*/
      http.Response response = await http.get(Uri.parse(api),
        headers: {
          "Authorization": "Bearer $token",
          "Content-Type": "application/json",
        },
      );

      if (response.statusCode == 200) {
        pharmacie = medicinesFromJson(response.body);
      } else {
        error = "Error ${response.statusCode}";
      }
    } catch (e) {
      error = e.toString();
    }

    isLoading = false;
    notifyListeners();
  }

  List<Pharmacies> medicinesFromJson(String str) {
    final jsonResult = json.decode(str);

    // Safely access the inner list
    final List<dynamic> dataList = jsonResult['data']['pharmacies'];

    return dataList.map((item) => Pharmacies.fromJson(item)).toList();
  }
}
