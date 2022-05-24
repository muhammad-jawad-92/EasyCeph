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

  Future updateDoctorData(String name, String email, bool isActivated) async {
    print("User Data Updated successfully!");
    return await userCollection.doc(uid).set({
      'id': uid,
      'name': name,
      'email': email,
      'isActivated': isActivated,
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
    // Date now = Date().now();
    // Add a new patient to user collection
    return await userCollection.doc(id).set({
      'name': name,
      'role': 'Patient',
      'age': age,
      'gender': gender,
      'status': 'Pending',
      'doctorId': uid,
      'id': id,
      'time': FieldValue.serverTimestamp()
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

    result.docs.map((doc) => patients.add(((doc.data())))).toList();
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

/**
 * REQUEST TYPE: GET
 * GET patient by id
 */

  Future getPatientById(String id) async {
    return await userCollection.doc(id).get();
  }

  /**
 * REQUEST TYPE: PUT
 * Update patient status in firestore
 */
  Future updatePatientStatus(String id, String status) async {
    return await userCollection.doc(id).update({
      'status': status,
    });
  }

/*
 * Below are the Profile APIs for Doctors
 * 1. GET ALL DOCTORS
 * 2. GET doctor by id
 * 3. PUT Update doctor by id
 * 4. GET Current logged in doctor
 */

/**
 * REQUEST TYPE: GET
 * GET all doctors from firestore
 */
  Future<List<Object?>> getAllDoctors() async {
    List<Object?> doctors = [];
    final QuerySnapshot result = await FirebaseFirestore.instance
        .collection('users')
        .where(
          'role',
          isEqualTo: 'Doctor',
        )
        .get();

    result.docs.map((doc) => doctors.add(doc.data())).toList();
    print(doctors);
    return doctors;
  }

  /**
 * REQUEST TYPE: GET
 * GET doctor detail by id
 */
  Future<DocumentSnapshot> getDoctorById(String id) async {
    return await userCollection.doc(id).get();
  }

  /**
 * REQUEST TYPE: GET
 * GET current logged in doctor
 */
  Future<Object?> getCurrentDoctor() async {
    final User? user = auth.currentUser;
    final uid = user?.uid;
    return await userCollection.doc(uid).get();
  }

  /**
 * REQUEST TYPE: PUT
 * Update doctor data in firestore
 */
  Future updateDoctorById(String id, String name, String email,
      String designation, String avatar) async {
    return await userCollection.doc(id).update({
      'name': name,
      'email': email,
      'designation': designation,
      'avatar': avatar
    });
  }

  // > Making some statistics API
  // > To return document count
  // > For  a. Intreatment b. Pending c.Completed

  Future<Map> getDoctorStats() async {
    final User? user = auth.currentUser;
    Map stats = {};
    final uid = user?.uid;
    final QuerySnapshot intreatmentCount = await userCollection
        .where('doctorId', isEqualTo: uid)
        .where('status', isEqualTo: 'Ongoing')
        .get();

    final QuerySnapshot pendingCount = await userCollection
        .where('doctorId', isEqualTo: uid)
        .where('status', isEqualTo: 'Pending')
        .get();

    final QuerySnapshot completedCount = await userCollection
        .where('doctorId', isEqualTo: uid)
        .where('status', isEqualTo: 'Completed')
        .get();

    stats["Ongoing"] = intreatmentCount.docs.length;
    stats["Pending"] = pendingCount.docs.length;
    stats["Completed"] = completedCount.docs.length;

    print("Stats: $stats");
    return stats;
  }

  Future<Map> getMonthlyPatientCount() async {
    final QuerySnapshot result = await FirebaseFirestore.instance
        .collection('users')
        .where('role', isEqualTo: 'Patient')
        .get();

    final List<String> months = [
      'January',
      'February',
      'March',
      'April',
      'May',
      'June',
      'July',
      'August',
      'September',
      'October',
      'November',
      'December'
    ];

    Map<String, double> stats = {
      'January': 0,
      'February': 0,
      'March': 0,
      'April': 0,
      'May': 0,
      'June': 0,
      'July': 0,
      'August': 0,
      'September': 0,
      'October': 0,
      'November': 0,
      'December': 0
    };
    result.docs.map((doc) {
      // if ('time':doc.data()['time']) {
      if (doc.data().toString().contains('time') && doc.get('time') != null) {
        final Timestamp date = doc.get('time');
        final int monthNum = date.toDate().month - 1;
        if (stats.containsKey(months[monthNum]) &&
            stats[months[monthNum]] == 0) {
          stats[months[monthNum]] = 1;
        } else {
          stats[months[monthNum]] = (stats[months[monthNum]]! + 1);
        }
      }
    }).toList();
    // print(stats);
    return stats;
  }
}
