import 'dart:convert';
class Prescription {
  final String date;
  final String doctorName;
  final String email;
  final String phone;
  final List<String> medications;

  Prescription({
    required this.date,
    required this.doctorName,
    required this.email,
    required this.phone,
    required this.medications,
  });
  factory Prescription.fromJson(Map<String, dynamic> json) => Prescription(
    date: json[""],
    doctorName: json[""],
    email: json[""],
    phone: json[""],
    medications: json[""],
  );

}
