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
      'id': uid,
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

    result.docs.map((doc) => patients.add(doc.data().toString())).toList();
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
  Future updatePatientStatus(String id) async {
    return await userCollection.doc(id).update({
      'status': 'Pending',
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
  Future<Object?> getDoctorById(String id) async {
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
  Future updateDoctorById(String id, String name, String email) async {
    return await userCollection.doc(id).update({
      'name': name,
      'email': email,
    });
  }
}
