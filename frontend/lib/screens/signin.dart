//import 'package:blog_frontend/services/procedures.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:frontend/components/custom_form.dart';
import 'package:frontend/components/custom_textformfield.dart';
import 'package:frontend/constants.dart';
import 'package:frontend/screens/dashboard.dart';
import 'package:flutter/material.dart';
import 'package:frontend/screens/register.dart';
import 'package:frontend/screens/template.dart';
import 'package:frontend/services/procedures.dart';
import 'package:frontend/util/authentication.dart';
//import 'package:blog_frontend/services/networking.dart' as networking;

// Create a Form widget.
class SigninScreen extends StatefulWidget {
  const SigninScreen({Key? key}) : super(key: key);

  @override
  SigninScreenState createState() {
    return SigninScreenState();
  }
}

// Create a corresponding State class.
// This class holds data related to the form.
class SigninScreenState extends State<SigninScreen> {
  // Create a global key that uniquely identifies the Form widget
  // and allows validation of the form.
  //
  // Note: This is a GlobalKey<FormState>,
  // not a GlobalKey<MyCustomFormState>.
  final formKey = GlobalKey<FormState>();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  bool _isLoading = false;

  FirebaseAuthService auth = FirebaseAuthService();

  @override
  void dispose() {
    // Clean up the controller when the widget is disposed.
    emailController.dispose();
    passwordController.dispose();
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
              ? scrHeight(context) * 0.66
              : isTabletSize(context)
                  ? scrHeight(context) * 0.8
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
              controller: emailController,
              hintText: 'Email',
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
              controller: passwordController,
              hintText: 'Password',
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
              width: double.infinity,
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
                          auth
                              .signInWithEmailPassword(emailController.text,
                                  passwordController.text, context)
                              .then((res) {
                            // print("Res1 $res");
                            if (res != null) {
                              // print("Res $res");

                              Navigator.pushReplacement(
                                context,
                                PageRouteBuilder(
                                  pageBuilder:
                                      (context, animation1, animation2) =>
                                          TemplateScreen(),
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
                      child: const Text('Sign in'),
                    ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text("Don't have an account?"),
                TextButton(
                    onPressed: () {
                      Navigator.pushReplacement(
                        context,
                        PageRouteBuilder(
                          pageBuilder: (context, animation1, animation2) =>
                              RegisterScreen(),
                          transitionDuration: Duration.zero,
                        ),
                      );
                    },
                    child: Text("Register now"))
              ],
            )
          ],
        ),
      ),
    );
  }
}
