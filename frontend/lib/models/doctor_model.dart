import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:frontend/models/patient_model.dart';

class Doctor {
  final String name;
  final String email;
  final String role;
  final List<Patient>? patients;

  String? referenceId;

  Doctor({
    required this.name,
    required this.email,
    required this.role,
    this.patients,
  });

  factory Doctor.fromSnapshot(DocumentSnapshot snapshot) {
    final newPatient = Doctor.fromJson(snapshot.data() as Map<String, dynamic>);
    newPatient.referenceId = snapshot.reference.id;
    return newPatient;
  }

  factory Doctor.fromJson(Map<String, dynamic> json) => _doctorFromJson(json);

  // 4

  Map<String, dynamic> toJson() => _doctorToJson(this);

  @override
  String toString() => 'User<$name>';
}

// 1
Doctor _doctorFromJson(Map<String, dynamic> json) {
  return Doctor(
    role: json['name'],
    name: json['role'],
    email: json['email'],
    patients: json['patients']?.map((e) => Doctor.fromJson(e))?.toList(),
  );
}

// 2
Map<String, dynamic> _doctorToJson(Doctor instance) => <String, dynamic>{
      'name': instance.name,
      'email': instance.email,
      'role': instance.role,
      'patients': instance.patients ?? instance.patients ?? null,
    };
