import 'dart:io';
import 'dart:typed_data';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:file_picker/file_picker.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';

class Storage {
  final FirebaseStorage _storage = FirebaseStorage.instance;

  // Future<String> uploadFiles(Uint8List imageBytes, String filename) async {
  //   try {
  //     String finalFinalName =
  //         DateTime.now().millisecondsSinceEpoch.toString() + filename;
  //     print("Filname: $finalFinalName");
  //     final upTask = await _storage
  //         .ref()
  //         .child('cephImages/$finalFinalName')
  //         .putData(imageBytes);
  //     final url = await upTask.ref.getDownloadURL();
  //     print(url);

  // if (upTask.state == TaskState.success) {
  //   await FirebaseFirestore.instance
  //       .collection("users")
  //       .doc(patId)
  //       .update({"url": url});
  // }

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
  //     return url;
  //   }
  //   // print(url);
  //   // return url;
  //   catch (e) {
  //     print(e);
  //     throw e;
  //   }
  // }

  Future<String> getImage() async {
    Reference ref = FirebaseStorage.instance
        .ref()
        .child('cephImages/012.jpg');

    //get image url from firebase storage
    var url = await ref.getDownloadURL();
    print('url: ' + url.toString());
    return url;
  }

  /*
   * Upload image to firebase storage
   * Add URL image and cephalndmarks to firestotre database of that patient object
   * API is called when after predictions SAVE button is clicked to save Image and Landmarks to firestore.
   */
  Future<String> uploadFiles(Uint8List imageBytes, String? patId,
      List<double> cephLandmarks, String filename) async {
    try {
      String finalFinalName =
          DateTime.now().millisecondsSinceEpoch.toString() + filename;

      final upTask = await _storage
          .ref()
          .child('cephImages/$finalFinalName')
          .putData(imageBytes);
      final url = await upTask.ref.getDownloadURL();
      // print(url)

      if (upTask.state == TaskState.success) {
        await FirebaseFirestore.instance
            .collection("users")
            .doc(patId)
            .update({"imgUrl": url, 'cephLandmarks': cephLandmarks});
      }

      return url;
    } catch (e) {
      print(e);
      throw e;
    }
  }
}
