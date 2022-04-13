import 'dart:convert';
import 'dart:typed_data';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:frontend/models/patient_model.dart';

class DatabaseService {
  final String? uid;
  DatabaseService({this.uid});
  //collection Refrence
  final CollectionReference userCollection =
      FirebaseFirestore.instance.collection('users');

  final FirebaseAuth auth = FirebaseAuth.instance;

  Future updateDoctorData(String name, String email) async {
    print("User Data Updated successfully!");
    return await userCollection.doc(uid).set({
      'name': name,
      'email': email,
    });
  }

/*
  * Add a new patient to firestore
  * When doctor clicks on Add Patient button,
  * this function is called
  * It takes name, age and gender as arguments
  * Adds a  new patient to users collection
*/
  Future addPatient(String name, int age, String? gender) async {
    //get current user from firestore
    final User? user = auth.currentUser;
    final uid = user?.uid;

    // doc id
    String id = userCollection.doc().id;
    // Add a new patient to user collection
    return await userCollection.doc(id).set({
      'name': name,
      'role': 'Patient',
      'age': age,
      'gender': gender,
      'status': 'Pending',
      'doctorId': uid,
      'id': id
    });
  }

/*
  * GET all patients assigned to the doctor from firestore
  * Returns List<Object?> of patients assigned to Doctor
*/
  Future<List<Object?>> fetchPatientsAssignedToDoctor() async {
    final User? user = auth.currentUser;
    final uid = user?.uid;
    List<Object?> patients = [];
    final QuerySnapshot result = await FirebaseFirestore.instance
        .collection('users')
        .where(
          'doctorId',
          isEqualTo: uid,
        )
        .get();

    result.docs
        .map((doc) => patients.add(jsonDecode(jsonEncode(doc.data()))))
        .toList();
    print(patients);
    return patients;
  }

  /*
  * GET all patients from firestore
  * Returns List<Object?> of all patients in the database
*/
  Future<List<Object?>> fetchAllPatients() async {
    List<Object?> patients = [];
    final QuerySnapshot result = await FirebaseFirestore.instance
        .collection('users')
        .where(
          'role',
          isEqualTo: 'Patient',
        )
        .get();

    result.docs.map((doc) => patients.add(doc.data())).toList();
    print(patients);
    return patients;
  }

/*
  * PUT request to update patient status, imgUrl, CephLandmark
  * Returns List<Object?> of all patients in the database
*/
  Future updatePatientById(String id, String? imgUrl, String? status,
      List<double> cephLandmarks) async {
    return await userCollection.doc(id).update({
      'status': status,
      'imgUrl': imgUrl ?? imgUrl ?? '',
      'cephLandmarks': cephLandmarks,
    });
  }

  Future getPatientById(String id) async {
    return await userCollection.doc(id).get();
  }
  // Future addCephImageAndLandmarks(String image, Array<Int64> landmarks) async {}

  // Future updatePatientStatus(String status) async {}

}

// FutureBuilder<QuerySnapshot>(
//   future: FirebaseFirestore.instance.collection('classes').get(),
//   builder: (BuildContext context, AsyncSnapshot<QuerySnapshot> snapshot) {
//     if (snapshot.hasData) {
//       return Column(
//         children: snapshot.data?.docs?.map((doc) {
//           // your widget here(use doc data)
//           return YourWidget();
//         })?.toList() ?? [],
//       );
//     } else {
//       // or your loading widget here
//       return Container();
//     }
//   },
// );
