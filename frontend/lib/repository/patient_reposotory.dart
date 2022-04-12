import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:frontend/models/patient_model.dart';

class PatientRepository {
  final CollectionReference collection =
      FirebaseFirestore.instance.collection('patients');

  Stream<QuerySnapshot> getStream() {
    return collection.snapshots();
  }

  Future<DocumentReference> addPatient(Patient pat) {
    return collection.add(pat.toJson());
  }

  // 4
  void updatePatient(Patient pat) async {
    await collection.doc(pat.referenceId).update(pat.toJson());
  }

  // 5
  void deletePatient(Patient pat) async {
    await collection.doc(pat.referenceId).delete();
  }
}
