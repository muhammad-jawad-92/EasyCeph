import 'dart:io';

import 'package:firebase_storage/firebase_storage.dart';
import 'package:firebase_core/firebase_core.dart';

class Storage {
  final FirebaseStorage _storage = FirebaseStorage.instance;

  Future<void> uploadFiles(String fileName, String filePath) async {
    File file = File(filePath);
    try {
      await _storage.ref().child(fileName).putFile(file);
    } on FirebaseException catch (e) {
      print(e);
    }
    // final StorageReference storageReference = _storage.ref().child(fileName);
    // final StorageUploadTask uploadTask = storageReference.putFile(
    //   File(filePath),
    // );
    // await uploadTask.onComplete;
    // print('File Uploaded');
  }
}
