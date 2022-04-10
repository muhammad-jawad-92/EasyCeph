import 'dart:ffi';

import 'package:cloud_firestore/cloud_firestore.dart';

class DatabaseService {
  final String? uid;
  DatabaseService({this.uid});
  //collection Reference
  final CollectionReference userCollection =
      FirebaseFirestore.instance.collection('users');

  Future updateDoctorData(String name, String email) async {
    print("User Data Updated successfully!");
    return await userCollection.doc(uid).set({
      'name': name,
      'email': email,
    });
  }

  Future addPatient(String name, int age, String? gender) async {
    // Add a new patient to user collection
    return await userCollection.add({
      'name': name,
      'role': 'Patient',
      'age': age,
      'gender': gender,
      'status': 'Pending'
    });
  }

  Future addCephImageAndLandmarks(String image, Array<Int64> landmarks) async {}

  Future updatePatientStatus(String status) async {}
}
