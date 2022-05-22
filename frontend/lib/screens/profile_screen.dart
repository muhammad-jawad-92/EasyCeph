import 'dart:convert';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:frontend/components/custom_form.dart';
import 'package:frontend/components/custom_textformfield.dart';
import 'package:frontend/services/procedures.dart';
import 'dart:html';
import 'package:frontend/services/database.dart';
import 'package:frontend/screens/template.dart';
import 'package:frontend/services/procedures.dart';

class profileScreen extends StatefulWidget {
  Function refreshNavRailCallback;
  Function refreshDrawerCallback;
  profileScreen(
      {Key? key,
      required this.refreshNavRailCallback,
      required this.refreshDrawerCallback})
      : super(key: key);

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

  String _userName = "";
  String _userDesignation = "";
  bool _madeRadioSelection = false;
  int count = 0;
  ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    // TODO: implement initState

    super.initState();

    this._fetchUserDetailsFuture =
        db.getDoctorById(window.localStorage['uid'] ?? "");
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
    WidgetsBinding.instance?.addPostFrameCallback((_) async {
      if (window.localStorage['uid'] == null) {
        // print("I m trying");
        // await Future.delayed(Duration(seconds: 3));
        window.localStorage['build_done'] = 'true';
        if (mounted) {
          setState(() {
            this._fetchUserDetailsFuture =
                db.getDoctorById(window.localStorage['uid'] ?? "");
          });
        }

        count++;
      }
    });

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
                    print("I am an error");
                    if (window.localStorage['uid'] == null) {
                      return Center(child: CircularProgressIndicator());
                    } else {
                      return Center(
                          child: Text(
                              'Could not fetch user data: ${snapshot.error}'));
                    }
                  }
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return Center(child: CircularProgressIndicator());
                  }

                  if (snapshot.hasData) {
                    // this._coordinates = jsonDecode(snapshot.data);

                    print(jsonDecode(jsonEncode(snapshot.data?.data())));
                    Map doctor = jsonDecode(jsonEncode(snapshot.data?.data()));

                    /*This if condition prevents overwriting for eg in the following case:-
                    You type a new name in the text field. Then you select a new avatar.
                    The avatar's radio button triggers a rebuild and you newly typed (but not saved)
                    is overwritten by the firestore value.
                    */
                    if (!_madeRadioSelection) {
                      nameController.text = doctor['name'];
                      emailController.text = doctor['email'];

                      designationController.text = doctor['designation'] ?? "";
                    }
                    this._madeRadioSelection = false;

                    this._userName = doctor['name'];
                    this._userDesignation = doctor['designation'] ?? "";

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

                  return Scrollbar(
                    controller: _scrollController,
                    isAlwaysShown: true,
                    trackVisibility: true,
                    child: SingleChildScrollView(
                      controller: _scrollController,
                      child: Container(
                        padding: EdgeInsets.symmetric(
                            horizontal: 0.1 * scrWidth(context)),
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(24)),
                        child: Column(
                          children: [
                            Image.asset(
                              "assets/images/avatar-${window.localStorage['avatar'] ?? 'none'}.png",
                              //scale: ,
                              //width: 400,
                              height: 100,
                              width: 100,
                              fit: BoxFit.contain,

                              // fit: BoxFit.cover,
                            ),
                            Text(
                              this._userName,
                              style: TextStyle(
                                  color: Theme.of(context).colorScheme.primary,
                                  fontSize: 24,
                                  fontWeight: FontWeight.bold),
                            ),
                            Text(this._userDesignation,
                                style: TextStyle(
                                    color: Colors.grey,
                                    fontSize: 12,
                                    fontWeight: FontWeight.bold)),
                            SizedBox(
                              height: 16,
                            ),
                            Row(
                              children: [
                                Expanded(
                                    flex: 1,
                                    child: Text(
                                      "Name",
                                      style: TextStyle(
                                          fontSize: 16,
                                          fontWeight: FontWeight.bold),
                                    )),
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
                                Expanded(
                                    flex: 1,
                                    child: Text(
                                      "Email",
                                      style: TextStyle(
                                          fontSize: 16,
                                          fontWeight: FontWeight.bold),
                                    )),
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
                                Expanded(
                                    flex: 1,
                                    child: Text(
                                      "Designation",
                                      style: TextStyle(
                                          fontSize: 16,
                                          fontWeight: FontWeight.bold),
                                    )),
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
                            SizedBox(
                              height: 16,
                            ),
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
                                        if (mounted) {
                                          setState(() {
                                            this._avatarValue = value!;
                                            this._madeRadioSelection = true;
                                          });
                                        }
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
                                        if (mounted) {
                                          setState(() {
                                            this._avatarValue = value!;
                                            this._madeRadioSelection = true;
                                          });
                                        }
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
                                        if (mounted) {
                                          setState(() {
                                            this._avatarValue = value!;
                                            this._madeRadioSelection = true;
                                          });
                                        }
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
                                        if (mounted) {
                                          setState(() {
                                            this._avatarValue = value!;
                                            this._madeRadioSelection = true;
                                          });
                                        }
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
                                        if (mounted) {
                                          setState(() {
                                            this._avatarValue = value!;
                                            this._madeRadioSelection = true;
                                          });
                                        }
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
                                        if (mounted) {
                                          setState(() {
                                            this._avatarValue = value!;
                                            this._madeRadioSelection = true;
                                          });
                                        }
                                      })
                                ],
                              )
                            ]),
                            Padding(
                              padding: const EdgeInsets.all(16.0),
                              child: SizedBox(
                                width: 500,
                                // width: double.infinity, // <-- match_parent
                                // height: double.infinity,
                                child: ElevatedButton(
                                    onPressed: () async {
                                      print("hello2");
                                      print(this
                                              .nameController
                                              .text
                                              .toString() +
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
                                      window.localStorage['name'] =
                                          nameController.text;
                                      window.localStorage['designation'] =
                                          designationController.text;

                                      widget.refreshNavRailCallback();
                                      widget.refreshDrawerCallback();
                                      if (mounted) {
                                        setState(() {
                                          this.updateButtonPressed = true;
                                          this._fetchUserDetailsFuture =
                                              db.getDoctorById(
                                                  window.localStorage['uid']!);
                                        });
                                      }

                                      print("cure");
                                    },
                                    child: Text("Update",
                                        style: TextStyle(
                                          color: Colors.white,
                                          fontSize: 18,
                                        ))),
                              ),
                            )
                          ],
                        ),
                      ),
                    ),
                  );
                }),
          )

          // Adding a profile image in cennter below title
        ]);
  }
}
