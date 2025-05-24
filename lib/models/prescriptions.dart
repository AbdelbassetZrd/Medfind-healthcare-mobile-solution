import 'package:medifind/models/Medicines.dart';
class Prescription {
  final String id;
  final Doctor doctor;
  final String user;
  final List<Medicines> medicines;
  final String createdAt;

  Prescription({
    required this.id,
    required this.doctor,
    required this.user,
    required this.medicines,
    required this.createdAt,
  });

  factory Prescription.fromJson(Map<String, dynamic> json) {
    return Prescription(
      id: json["_id"],
      doctor: Doctor.fromJson(json["doctor"] ?? {}),
      user: json["user"],
      medicines: List<Medicines>.from(json["medicines"].map((x) => Medicines.fromJson(x))),
      createdAt: json["createdAt"],
    );
  }
}

class Doctor {
  final String id;
  final String firstName;
  final String lastName;
  final String email;
  final bool agreeToTerms;

  Doctor({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.email,
    required this.agreeToTerms,
  });

  factory Doctor.fromJson(Map<String, dynamic> json) {
    return Doctor(
      id: json["_id"]??'',
      firstName: json["Firstname"]??'',
      lastName: json["Lastname"]??'',
      email: json["email"]??'',
      agreeToTerms: json["agreeToTerms"]??false,
    );
  }
}

  // Print out some values to check the result
  /*print("Status: ${prescriptionResponse.status}")
  print("First prescription doctor: ${prescriptionResponse.data.prescriptions[0].doctor.firstName} ${prescriptionResponse.data.prescriptions[0].doctor.lastName}");
  print("First prescription medicines count: ${prescriptionResponse.data.prescriptions[1].medicines.length}");*/
