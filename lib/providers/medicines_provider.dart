import 'package:flutter/cupertino.dart';
import 'package:http/http.dart' as http;
import 'package:medifind/models/Medicines.dart';
import 'dart:convert';
class MedicinesProvider extends ChangeNotifier {
  String brandname;
  MedicinesProvider({
    this.brandname = "",
});
  bool isLoading = true;
  String error = "";
  List<Medicines> medicines = [];

  void serchbybrandname ({
    required String sbname
  })
  async{
    brandname = sbname ;
    notifyListeners();
  }

  Future<void> getDatafromAPI() async {
    try {
       String api = "http://192.168.184.229:3000/api/medicines/getMedicines?brandName=$brandname";
      /*String api ="";
      if(
      brandname==""
      ){ api = "http://192.168.184.229:3000/api/medicines/getAllMedicines"; }
      else {
       api = "http://192.168.184.229:3000/api/medicines/getMedicines?brandName=$brandname";};*/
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
    final List<dynamic> dataList = jsonResult['data']['medicine'];

    return dataList.map((item) => Medicines.fromJson(item)).toList();
  }
}


//------------------------------------------------------------------------------------------------------------------

class familleProvider extends ChangeNotifier{
  String familyname;
  String brandname;
  familleProvider({
    this.familyname = "",
    this.brandname = "",
});
  bool isLoading = true;
  String error = "";
  List<Medicines> familles = [];

  void serchbyfamname ({
    required String sfamilyname
})
  async{
    familyname = sfamilyname ;
    notifyListeners();
  }
  void serchbybrandname ({
    required String sbname
  })
  async{
    brandname = sbname ;
    notifyListeners();
  }
  Future<void> getDatafromAPI() async {
    try {
      String api = "http://192.168.184.229:3000/api/medicines/search?genericName=$familyname &brandName=$brandname ";
      http.Response response = await http.get(Uri.parse(api));

      if (response.statusCode == 200) {
        familles = famillesFromJson(response.body);
      } else {
        error = "Error ${response.statusCode}";
      }
    } catch (e) {
      error = e.toString();
    }

    isLoading = false;
    notifyListeners();
  }

  List<Medicines> famillesFromJson(String str) {
    final jsonResult = json.decode(str);
    // Safely access the inner list
    final List<dynamic> dataList = jsonResult['data']['medicine'];

    return dataList.map((item) => Medicines.fromJson(item)).toList();
  }
}