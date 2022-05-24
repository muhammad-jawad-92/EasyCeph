import 'dart:convert';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:frontend/services/database.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:html';

class FirebaseAuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  String? uid;
  String? userEmail;

  Future<User?> registerWithEmailPassword(
      String name, String email, String password, BuildContext context) async {
    // Initialize Firebase
    await Firebase.initializeApp();
    User? user;

    try {
      UserCredential userCredential =
          await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      user = userCredential.user;

      if (user != null) {
        uid = user.uid;
        userEmail = user.email;
        bool isActivated = false;
        // storing user in database
        await DatabaseService(uid: user.uid)
            .updateDoctorData(name, email, isActivated);
      }
    } on FirebaseAuthException catch (e) {
      if (e.code == 'weak-password') {
        print('The password provided is too weak.');
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('The password provided is too weak.')),
        );
      } else if (e.code == 'email-already-in-use') {
        print('An account already exists for that email.');
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('An account already exists for that email.')),
        );
      }
    } catch (e) {
      print(e);
    }

    return user;
  }

  Future<User?> signInWithEmailPassword(
      String email, String password, BuildContext context) async {
    await Firebase.initializeApp();
    User? user;
    bool isActive = false;

    try {
      UserCredential userCredential = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      user = userCredential.user;

      if (user != null) {
        uid = user.uid;
        userEmail = user.email;
        DatabaseService db = DatabaseService();
        Map doctor =
            jsonDecode(jsonEncode((await db.getDoctorById(uid!)).data()));
        if (doctor['isActivated'] == true) {
          isActive = true;
          window.localStorage['avatar'] = doctor['avatar'] ?? 'none';
          window.localStorage['name'] = doctor['name'] ?? "";
          window.localStorage['designation'] = doctor['designation'] ?? "";
          window.localStorage['isActivated'] = doctor['isActivated'];

          SharedPreferences prefs = await SharedPreferences.getInstance();

          await prefs.setBool('auth', true);
          // await prefs.setString('auth', uid.toString());

          window.localStorage['uid'] = uid.toString();
        } else {
          print("here");
          window.localStorage['isActivated'] = 'false';
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
                content: Text(
                    'Please contact the adminstrator to activate your account.')),
          );
        }
      }
    } on FirebaseAuthException catch (e) {
      if (e.code == 'user-not-found') {
        print('No user found for that email.');
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('No user found for that email.')),
        );
      } else if (e.code == 'wrong-password') {
        print('Wrong password provided.');
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Wrong password provided.')),
        );
      }
    }

    return isActive ? user : null;
  }

  Future<bool> signOut() async {
    await _auth.signOut();

    SharedPreferences prefs = await SharedPreferences.getInstance();
    prefs.setBool('auth', false);

    uid = null;
    userEmail = null;

    print("Logging out");
    return true;
  }

  Future<bool> isSignedIn() async {
    final currentUser = _auth.currentUser;
    return currentUser != null;
  }

  // Future<String> getUser() async {
  //   return (_auth.currentUser)?.email;
  // }
}
