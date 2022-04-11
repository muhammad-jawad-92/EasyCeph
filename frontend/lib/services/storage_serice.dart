import 'dart:io';
import 'dart:typed_data';

import 'package:file_picker/file_picker.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:firebase_core/firebase_core.dart';

class Storage {
  final FirebaseStorage _storage = FirebaseStorage.instance;

  Future<String> uploadFiles(Uint8List imageBytes) async {
    // File file = File(filePath);
    // try {
    //   await _storage.ref('cephImages/$fileName').putFile(file);
    // } on FirebaseException catch (e) {
    //   print(e);
    // }
    // final StorageReference storageReference = _storage.ref().child(fileName);
    // final StorageUploadTask uploadTask = storageReference.putFile(
    //   File(filePath),
    // );
    // await uploadTask.onComplete;
    // print('File Uploaded');

    try {
      final upTask = await _storage
          .ref()
          .child('cephImages/ceph')
          .putData(imageBytes);
      final url = await upTask.ref.getDownloadURL();
      print(url);
      return url;
    } catch (e) {
      print(e);
      throw e;
    }
  }
}
