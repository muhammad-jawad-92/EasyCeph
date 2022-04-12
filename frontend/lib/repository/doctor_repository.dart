import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:frontend/models/doctor_model.dart';

class DoctorRepository {
  final CollectionReference collection =
      FirebaseFirestore.instance.collection('doctors');

  Stream<QuerySnapshot> getStream() {
    return collection.snapshots();
  }

  Future<DocumentReference> addDoctor(Doctor pat) {
    return collection.add(pat.toJson());
  }

  // 4
  void updateDoctor(Doctor pat) async {
    await collection.doc(pat.referenceId).update(pat.toJson());
  }

  // 5
  void deleteDoctor(Doctor pat) async {
    await collection.doc(pat.referenceId).delete();
  }
}
