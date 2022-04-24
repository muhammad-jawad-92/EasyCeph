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

enum Avatar { m1, m2, m3, f1, f2, f3, none }

class _profileScreenState extends State<profileScreen> {
  final formKey = GlobalKey<FormState>();
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final designationController = TextEditingController();
  bool updateButtonPressed = false;
  late Future<DocumentSnapshot> _fetchUserDetailsFuture;
  Avatar _avatarValue = Avatar.none;
  DatabaseService db = DatabaseService();

  @override
  void initState() {
    // TODO: implement initState

    super.initState();

    this._fetchUserDetailsFuture =
        db.getDoctorById(window.localStorage['uid']!);
    print(Avatar.f1.name);
    print(this._avatarValue);

    // print(window.localStorage['flutter.uid']);
    // print(
    //     'this doctor here ${db.getDoctorById(window.localStorage['flutter.uid']!)}');
    // db.getDoctorById(window.localStorage['flutter.uid']!).then((value) =>
    //     print("hello doc" + jsonDecode(jsonEncode(value)).toString()));
  }

  @override
  Widget build(BuildContext context) {
    // print(_avatarValue);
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

                    /*The code in the if block is used for assigning the fetched firebase avatar data
                    to the _avatarValue variable. However, this code interferes with the selection
                    of other avatar radio buttons. Their selected value is overwritten by the below code.

                    The Avatar.none check makes sure that this  code always runs
                     the first time the profile screen is loaded. The updateButtonPressed check makes
                     sure the this code is run again when the user data is updates.

                     In all other cases the radio button selection is given preference
                     and the below code does not run to prevent overwriting.
                      */
                    if (doctor['avatar'] != null &&
                        (this._avatarValue == Avatar.none ||
                            this.updateButtonPressed)) {
                      print("network set");
                      for (Avatar avatar in Avatar.values) {
                        if (avatar.name.toString() == doctor['avatar']) {
                          this._avatarValue = avatar;
                          break;
                        }
                      }
                      this.updateButtonPressed = false;
                    }
                  } else {
                    return Center(
                      child: Text('Error: Could not fetch user data'),
                    );
                  }

                  return SingleChildScrollView(
                    child: Container(
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(24)),
                      height: isDesktopSize(context)
                          ? scrHeight(context) * 0.8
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
                            "assets/images/avatar-${window.localStorage['avatar']}.png",
                            //scale: ,
                            //width: 400,
                            fit: BoxFit.contain,

                            // fit: BoxFit.cover,
                          ),
                          SizedBox(
                            height: 16,
                          ),
                          Expanded(
                            child: Row(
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
                          ),
                          SizedBox(
                            height: 16,
                          ),
                          Expanded(
                            child: Row(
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
                          ),
                          SizedBox(
                            height: 16,
                          ),
                          Expanded(
                            child: Row(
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
                          ),
                          SizedBox(
                            height: 16,
                          ),
                          // Expanded(
                          //   child: Row(
                          //     mainAxisAlignment: MainAxisAlignment.center,
                          //     children: [
                          //       Column(
                          //         children: [
                          //           Image.asset(
                          //             "assets/images/avatar-m1.png",
                          //             fit: BoxFit.contain,
                          //           ),
                          //           Radio<Avatar>(
                          //               value: Avatar.m1,
                          //               groupValue: _avatarValue,
                          //               onChanged: (Avatar? value) {
                          //                 setState(() {
                          //                   this._avatarValue = value;
                          //                 });
                          //               })
                          //         ],
                          //       ),
                          //       SizedBox(
                          //         width: 8,
                          //       ),
                          //       Column(
                          //         children: [
                          //           Image.asset(
                          //             "assets/images/avatar-m2.png",
                          //             fit: BoxFit.contain,
                          //             height: 60,
                          //             width: 60,
                          //           ),
                          //           Radio<Avatar>(
                          //               value: Avatar.m2,
                          //               groupValue: _avatarValue,
                          //               onChanged: (Avatar? value) {
                          //                 setState(() {
                          //                   this._avatarValue = value;
                          //                 });
                          //               })
                          //         ],
                          //       ),
                          //       SizedBox(
                          //         width: 8,
                          //       ),
                          //       Column(
                          //         children: [
                          //           Image.asset(
                          //             "assets/images/avatar-m3.png",
                          //             fit: BoxFit.contain,
                          //             height: 60,
                          //             width: 60,
                          //           ),
                          //           Radio<Avatar>(
                          //               value: Avatar.m3,
                          //               groupValue: _avatarValue,
                          //               onChanged: (Avatar? value) {
                          //                 setState(() {
                          //                   this._avatarValue = value;
                          //                 });
                          //               })
                          //         ],
                          //       )
                          //     ],
                          //   ),
                          // ),
                          // Expanded(
                          //   child: Row(
                          //     mainAxisAlignment: MainAxisAlignment.center,
                          //     children: [
                          //       Column(
                          //         children: [
                          //           Image.asset(
                          //             "assets/images/avatar-f1.png",
                          //             fit: BoxFit.contain,
                          //             height: 60,
                          //             width: 60,
                          //           ),
                          //           Radio<Avatar>(
                          //               value: Avatar.f1,
                          //               groupValue: _avatarValue,
                          //               onChanged: (Avatar? value) {
                          //                 setState(() {
                          //                   this._avatarValue = value;
                          //                 });
                          //               })
                          //         ],
                          //       ),
                          //       SizedBox(
                          //         width: 8,
                          //       ),
                          //       Column(
                          //         children: [
                          //           Image.asset(
                          //             "assets/images/avatar-f2.png",
                          //             fit: BoxFit.contain,
                          //             height: 60,
                          //             width: 60,
                          //           ),
                          //           Radio<Avatar>(
                          //               value: Avatar.f2,
                          //               groupValue: _avatarValue,
                          //               onChanged: (Avatar? value) {
                          //                 setState(() {
                          //                   this._avatarValue = value;
                          //                 });
                          //               })
                          //         ],
                          //       ),
                          //       SizedBox(
                          //         width: 8,
                          //       ),
                          //       Column(
                          //         children: [
                          //           Image.asset(
                          //             "assets/images/avatar-f3.png",
                          //             fit: BoxFit.contain,
                          //             height: 60,
                          //             width: 60,
                          //           ),
                          //           Radio<Avatar>(
                          //               value: Avatar.f3,
                          //               groupValue: _avatarValue,
                          //               onChanged: (Avatar? value) {
                          //                 setState(() {
                          //                   this._avatarValue = value;
                          //                 });
                          //               })
                          //         ],
                          //       )
                          //     ],
                          //   ),
                          // ),
                          SizedBox(
                            height: 16,
                          ),
                          Wrap(children: [
                            Column(
                              children: [
                                Image.asset(
                                  "assets/images/avatar-m1.png",
                                  fit: BoxFit.contain,
                                  height: 60,
                                  width: 60,
                                ),
                                Radio<Avatar>(
                                    value: Avatar.m1,
                                    groupValue: _avatarValue,
                                    onChanged: (Avatar? value) {
                                      setState(() {
                                        this._avatarValue = value!;
                                      });
                                    })
                              ],
                            ),
                            SizedBox(
                              width: 8,
                            ),
                            Column(
                              children: [
                                Image.asset(
                                  "assets/images/avatar-m2.png",
                                  fit: BoxFit.contain,
                                  height: 60,
                                  width: 60,
                                ),
                                Radio<Avatar>(
                                    value: Avatar.m2,
                                    groupValue: _avatarValue,
                                    onChanged: (Avatar? value) {
                                      setState(() {
                                        this._avatarValue = value!;
                                      });
                                    })
                              ],
                            ),
                            SizedBox(
                              width: 8,
                            ),
                            Column(
                              children: [
                                Image.asset(
                                  "assets/images/avatar-m3.png",
                                  fit: BoxFit.contain,
                                  height: 60,
                                  width: 60,
                                ),
                                Radio<Avatar>(
                                    value: Avatar.m3,
                                    groupValue: _avatarValue,
                                    onChanged: (Avatar? value) {
                                      setState(() {
                                        this._avatarValue = value!;
                                      });
                                    })
                              ],
                            )
                          ]),
                          Wrap(children: [
                            Column(
                              children: [
                                Image.asset(
                                  "assets/images/avatar-f1.png",
                                  fit: BoxFit.contain,
                                  height: 60,
                                  width: 60,
                                ),
                                Radio<Avatar>(
                                    value: Avatar.f1,
                                    groupValue: _avatarValue,
                                    onChanged: (Avatar? value) {
                                      setState(() {
                                        this._avatarValue = value!;
                                      });
                                    })
                              ],
                            ),
                            SizedBox(
                              width: 8,
                            ),
                            Column(
                              children: [
                                Image.asset(
                                  "assets/images/avatar-f2.png",
                                  fit: BoxFit.contain,
                                  height: 60,
                                  width: 60,
                                ),
                                Radio<Avatar>(
                                    value: Avatar.f2,
                                    groupValue: _avatarValue,
                                    onChanged: (Avatar? value) {
                                      setState(() {
                                        this._avatarValue = value!;
                                      });
                                    })
                              ],
                            ),
                            SizedBox(
                              width: 8,
                            ),
                            Column(
                              children: [
                                Image.asset(
                                  "assets/images/avatar-f3.png",
                                  fit: BoxFit.contain,
                                  height: 60,
                                  width: 60,
                                ),
                                Radio<Avatar>(
                                    value: Avatar.f3,
                                    groupValue: _avatarValue,
                                    onChanged: (Avatar? value) {
                                      setState(() {
                                        this._avatarValue = value!;
                                      });
                                    })
                              ],
                            )
                          ]),

                          Padding(
                            padding: const EdgeInsets.all(16.0),
                            child: ElevatedButton(
                                onPressed: () async {
                                  print("hello2");
                                  print(this.nameController.text.toString() +
                                      this.emailController.text.toString() +
                                      this
                                          .designationController
                                          .text
                                          .toString());
                                  await db.updateDoctorById(
                                      window.localStorage['uid']!,
                                      this.nameController.text,
                                      this.emailController.text,
                                      this.designationController.text,
                                      this._avatarValue.name);
                                  window.localStorage['avatar'] =
                                      this._avatarValue.name;
                                  setState(() {
                                    this.updateButtonPressed = true;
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
                    ),
                  );
                }),
          )

          // Adding a profile image in cennter below title
        ]);
  }
}
