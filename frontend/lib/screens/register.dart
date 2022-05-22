//import 'package:blog_frontend/services/procedures.dart';
import 'package:frontend/components/custom_form.dart';
import 'package:frontend/components/custom_textformfield.dart';
import 'package:frontend/constants.dart';
import 'package:frontend/screens/dashboard.dart';
import 'package:flutter/material.dart';
import 'package:frontend/screens/signin.dart';
import 'package:frontend/screens/template.dart';
import 'package:frontend/services/procedures.dart';
//import 'package:blog_frontend/services/networking.dart' as networking;

import 'package:frontend/util/authentication.dart';

// Create a Form widget.
class RegisterScreen extends StatefulWidget {
  const RegisterScreen({Key? key}) : super(key: key);

  @override
  RegisterScreenState createState() {
    return RegisterScreenState();
  }
}

// Create a corresponding State class.
// This class holds data related to the form.
class RegisterScreenState extends State<RegisterScreen> {
  // Create a global key that uniquely identifies the Form widget
  // and allows validation of the form.
  //
  // Note: This is a GlobalKey<FormState>,
  // not a GlobalKey<MyCustomFormState>.
  final formKey = GlobalKey<FormState>();
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  FirebaseAuthService auth = FirebaseAuthService();
  bool _isLoading = false;

  @override
  void dispose() {
    // Clean up the controller when the widget is disposed.
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    //MediaQuery.of(context).size.o
    // Build a Form widget using the _formKey created above.
    return Scaffold(
      body: Center(
        child: CustomForm(
          formKey: formKey,
          height: isDesktopSize(context)
              ? scrHeight(context) * 0.8
              : isTabletSize(context)
                  ? scrHeight(context) * 0.9
                  : scrHeight(context),
          width: isDesktopSize(context)
              ? scrWidth(context) * 0.33
              : isTabletSize(context)
                  ? scrWidth(context) * 0.6
                  : scrWidth(context),
          children: [
            Image.asset('assets/images/logo.png'),
            SizedBox(
              height: 16,
            ),
            CustomTextFormField(
              hintText: 'Name',
              controller: nameController,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please enter a name';
                }
                return null;
              },
            ),
            SizedBox(
              height: 16,
            ),
            CustomTextFormField(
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
            SizedBox(
              height: 16,
            ),
            CustomTextFormField(
              hintText: 'Password',
              controller: passwordController,
              enableVisibilityButton: true,
              obscureText: true,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please enter a password';
                }
                return null;
              },
            ),
            SizedBox(
              height: 16,
            ),
            CustomTextFormField(
              hintText: 'Confirm password',
              controller: confirmPasswordController,
              enableVisibilityButton: true,
              obscureText: true,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please enter a password';
                }
                if (value != this.passwordController.text) {
                  return "Password does not match";
                }
                return null;
              },
            ),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 16.0),
              child: this._isLoading
                  ? Center(
                      child: CircularProgressIndicator(),
                    )
                  : ElevatedButton(
                      onPressed: () {
                        // // Validate returns true if the form is valid, or false otherwise.
                        if (formKey.currentState!.validate()) {
                          // If the form is valid, display a Snackbar.
                          auth
                              .registerWithEmailPassword(
                                  nameController.text,
                                  emailController.text,
                                  passwordController.text,
                                  context)
                              .then((res) {
                            if (res != null) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                    content: Text('Registration successful.')),
                              );
                              Navigator.pushReplacement(
                                context,
                                PageRouteBuilder(
                                  pageBuilder:
                                      (context, animation1, animation2) =>
                                          SigninScreen(),
                                  transitionDuration: Duration.zero,
                                ),
                              );
                            } else {
                              setState(() {
                                this._isLoading = false;
                              });
                            }
                          });

                          setState(() {
                            this._isLoading = true;
                          });
                        }
                      },
                      child: const Text('Register'),
                    ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text("Already a user?"),
                TextButton(
                    onPressed: () {
                      Navigator.pushReplacement(
                        context,
                        PageRouteBuilder(
                          pageBuilder: (context, animation1, animation2) =>
                              SigninScreen(),
                          transitionDuration: Duration.zero,
                        ),
                      );
                    },
                    child: Text("Sign in"))
              ],
            )
          ],
        ),
      ),
    );
  }
}
