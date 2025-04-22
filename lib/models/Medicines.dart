import 'dart:convert';

List<Medicines> medicinesFromJson(String str) => List<Medicines>.from(json.decode(str).map((x) => Medicines.fromJson(x)));

String medicinesToJson(List<Medicines> data) => json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class Medicines {
  final int version;
  final String id;
  final String genericName;
  final String brandName;
  final String measurementUnit;
  final String form;
  final String description;

  Medicines({
    required this.version,
    required this.id,
    required this.genericName,
    required this.brandName,
    required this.measurementUnit,
    required this.form,
    required this.description,
  });

  factory Medicines.fromJson(Map<String, dynamic> json) => Medicines(
    version: json["_version"],
    id: json["id"],
    genericName: json["genericName"],
    brandName: json["brandName"],
    measurementUnit: json["measurementUnit"],
    form: json["form"],
    description: json["description"],
  );

  Map<String, dynamic> toJson() => {
    "_version": version,
    "id": id,
    "genericName": genericName,
    "brandName": brandName,
    "measurementUnit": measurementUnit,
    "form": form,
    "description": description,
  };
}
