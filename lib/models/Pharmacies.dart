import 'package:flutter/cupertino.dart';

// Coordinates Model
class Coordinates {
  final double lat;
  final double lng;

  Coordinates({
    required this.lat,
    required this.lng,
  });

  factory Coordinates.fromJson(Map<String, dynamic> json) {
    return Coordinates(
      lat: json["lat"],
      lng: json["lng"],
    );
  }
}

// Medicine Model
class Medicine {
  final String genericName;
  final String brandName;

  Medicine({
    required this.genericName,
    required this.brandName,
  });

  factory Medicine.fromJson(Map<String, dynamic> json) {
    return Medicine(
      genericName: json["genericName"],
      brandName: json["brandName"],
    );
  }
}

// Stock Model
class Stock {
  final Medicine medicine;
  final bool available;

  Stock({
    required this.medicine,
    required this.available,
  });

  factory Stock.fromJson(Map<String, dynamic> json) {
    return Stock(
      medicine: Medicine.fromJson(json["medicine"]),
      available: json["Available"],
    );
  }
}

// Pharmacies Model
class Pharmacies {
  final String name;
  final String location;
  final String phone;
  final String email;
  final Coordinates coordinates;
  final List<Stock> stock;

  Pharmacies({
    required this.name,
    required this.location,
    required this.phone,
    required this.email,
    required this.coordinates,
    required this.stock,
  });

  factory Pharmacies.fromJson(Map<String, dynamic> json) {
    return Pharmacies(
      name: json["name"],
      location: json["location"],
      phone: json["phone"],
      email: json["email"],
      coordinates: Coordinates.fromJson(json["coordinates"]),
      stock: List<Stock>.from(json["stock"].map((x) => Stock.fromJson(x))),
    );
  }
}
