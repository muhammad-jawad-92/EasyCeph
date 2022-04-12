import 'package:cloud_firestore/cloud_firestore.dart';

class Patient {
  final String name;
  final String role;
  final String? doctorId;
  final String? cephImage;
  final List<int>? landmarks;

  String? referenceId;

  Patient(this.name, this.role, this.doctorId, this.cephImage, this.landmarks);

  factory Patient.fromSnapshot(DocumentSnapshot snapshot) {
    final newPatient =
        Patient.fromJson(snapshot.data() as Map<String, dynamic>);
    newPatient.referenceId = snapshot.reference.id;
    return newPatient;
  }

  factory Patient.fromJson(Map<String, dynamic> json) => _patientFromJson(json);

  Map<String, dynamic> toJson() => _patientToJson(this);

  @override
  String toString() => 'Patient<$name>';
}

Patient _patientFromJson(Map<String, dynamic> json) {
  return Patient(
    json['name'] as String,
    json['role'] as String,
    json['doctorId'] as String?,
    json['cephImage'] as String?,
    json['landmarks']?.map((e) => e as int)?.toList(),
  );
}

Map<String, dynamic> _patientToJson(Patient instance) => <String, dynamic>{
      'name': instance.name,
      'role': instance.role,
      'doctorId': instance.doctorId ?? instance.doctorId ?? null,
      'cephImage': instance.cephImage ?? instance.cephImage ?? null,
      'landmarks': instance.landmarks ?? instance.landmarks ?? null,
    };
