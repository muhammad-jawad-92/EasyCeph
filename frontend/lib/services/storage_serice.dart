import 'dart:io';
import 'dart:typed_data';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:file_picker/file_picker.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';

class Storage {
  final FirebaseStorage _storage = FirebaseStorage.instance;

  Future<String> uploadFiles(Uint8List imageBytes) async {
    try {
      final upTask = await _storage
          .ref()
          .child('cephImages/ceph')
          .putData(imageBytes);
      final url = await upTask.ref.getDownloadURL();

      // if (upTask.state == TaskState.success) {
      //   final String downloadUrl = await upTask.ref.getDownloadURL();
      //   await FirebaseFirestore.instance
      //       .collection("users")
      //       .add({"url": downloadUrl, "name": imageName});
      //   // setState(() {
      //   //   isLoading = false;
      //   // });
      //   final snackBar = SnackBar(content: Text('Yay! Success'));
      //   ScaffoldMessenger.of(context).showSnackBar(snackBar);
      // }
      return url;
    }
    // print(url);
    // return url;
    catch (e) {
      print(e);
      throw e;
    }
  }
}
