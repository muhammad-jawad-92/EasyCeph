import 'dart:convert';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:frontend/components/custom_form.dart';
import 'package:frontend/components/custom_textformfield.dart';
import 'package:frontend/services/procedures.dart';
import 'dart:html';
import 'package:frontend/services/database.dart';

class profileScreen extends StatefulWidget {
  profileScreen({Key? key}) : super(key: key);

  @override
  State<profileScreen> createState() => _profileScreenState();
}

class _profileScreenState extends State<profileScreen> {
  final formKey = GlobalKey<FormState>();
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final designationController = TextEditingController();

  late Future<DocumentSnapshot> _fetchUserDetailsFuture;
  DatabaseService db = DatabaseService();

  @override
  void initState() {
    // TODO: implement initState

    super.initState();

    this._fetchUserDetailsFuture =
        db.getDoctorById(window.localStorage['uid']!);

    // print(window.localStorage['flutter.uid']);
    // print(
    //     'this doctor here ${db.getDoctorById(window.localStorage['flutter.uid']!)}');
    // db.getDoctorById(window.localStorage['flutter.uid']!).then((value) =>
    //     print("hello doc" + jsonDecode(jsonEncode(value)).toString()));
  }

  @override
  Widget build(BuildContext context) {
    return Column(
        // mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SizedBox(
            width: 50,
            height: 50,
          ),
          Align(
            alignment: Alignment.topLeft,
            child: Padding(
              padding: const EdgeInsets.only(left: 30.0),
              child: Text(
                "My Profile",
                style: TextStyle(
                    fontFamily: 'Open Sans',
                    fontSize: 30,
                    color: Colors.black,
                    fontWeight: FontWeight.bold),
              ),
            ),
          ),

          Expanded(
            child: FutureBuilder<DocumentSnapshot>(
                future: _fetchUserDetailsFuture,
                builder: (context, snapshot) {
                  if (snapshot.hasError) {
                    return Center(
                        child: Text(
                            'Could not fetch user data: ${snapshot.error}'));
                  }
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return Center(child: CircularProgressIndicator());
                  }

                  if (snapshot.hasData) {
                    // this._coordinates = jsonDecode(snapshot.data);

                    print(jsonDecode(jsonEncode(snapshot.data?.data())));
                    Map doctor = jsonDecode(jsonEncode(snapshot.data?.data()));
                    nameController.text = doctor['name'];
                    emailController.text = doctor['email'];

                    designationController.text = doctor['designation'] ?? "";
                  } else {
                    return Center(
                      child: Text('Error: Could not fetch user data'),
                    );
                  }

                  return Container(
                    decoration:
                        BoxDecoration(borderRadius: BorderRadius.circular(24)),
                    height: isDesktopSize(context)
                        ? scrHeight(context) * 0.6
                        : isTabletSize(context)
                            ? scrHeight(context) * 0.9
                            : scrHeight(context),
                    width: isDesktopSize(context)
                        ? scrWidth(context) * 0.7
                        : isTabletSize(context)
                            ? scrWidth(context) * 1
                            : scrWidth(context),
                    child: Column(
                      children: [
                        Image.asset(
                          "assets/images/profile-photo.png",
                          //scale: ,
                          //width: 400,
                          fit: BoxFit.contain,

                          // fit: BoxFit.cover,
                        ),
                        Row(
                          children: [
                            Expanded(flex: 1, child: Text("Name")),
                            Expanded(
                              flex: 5,
                              child: CustomTextFormField(
                                hintText: 'Name',
                                controller: nameController,
                                validator: (value) {
                                  if (value == null || value.isEmpty) {
                                    return 'Please enter a name';
                                  }
                                  return null;
                                },
                              ),
                            ),
                          ],
                        ),
                        SizedBox(
                          height: 16,
                        ),
                        Row(
                          children: [
                            Expanded(flex: 1, child: Text("Email")),
                            Expanded(
                              flex: 5,
                              child: CustomTextFormField(
                                hintText: 'Email',
                                controller: emailController,
                                validator: (value) {
                                  if (value == null || value.isEmpty) {
                                    return 'Please enter an email address';
                                  }

                                  if (!RegExp(
                                          r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+")
                                      .hasMatch(value)) {
                                    return "Invalid Email";
                                  }

                                  return null;
                                },
                              ),
                            ),
                          ],
                        ),
                        SizedBox(
                          height: 16,
                        ),
                        Row(
                          children: [
                            Expanded(flex: 1, child: Text("Designation")),
                            Expanded(
                              flex: 5,
                              child: CustomTextFormField(
                                hintText: 'Designation',
                                controller: designationController,
                                validator: (value) {
                                  if (value == null || value.isEmpty) {
                                    return 'Please enter a designation';
                                  }
                                  return null;
                                },
                              ),
                            ),
                          ],
                        ),
                        Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: ElevatedButton(
                              onPressed: () async {
                                print("hello2");
                                print(this.nameController.text.toString() +
                                    this.emailController.text.toString() +
                                    this.designationController.text.toString());
                                await db.updateDoctorById(
                                    window.localStorage['uid']!,
                                    this.nameController.text,
                                    this.emailController.text,
                                    this.designationController.text);

                                setState(() {
                                  this._fetchUserDetailsFuture =
                                      db.getDoctorById(
                                          window.localStorage['uid']!);
                                });
                                print("cure");
                              },
                              child: Text("Update")),
                        )
                      ],
                    ),
                  );
                }),
          )

          // Adding a profile image in cennter below title
        ]);
  }
}
