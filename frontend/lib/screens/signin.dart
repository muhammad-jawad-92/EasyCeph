//import 'package:blog_frontend/services/procedures.dart';
import 'package:frontend/components/custom_textformfield.dart';
import 'package:frontend/constants.dart';
import 'package:frontend/screens/dashboard.dart';
import 'package:flutter/material.dart';
import 'package:frontend/screens/template.dart';
import 'package:frontend/services/procedures.dart';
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
  final _formKey = GlobalKey<FormState>();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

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
        child: Container(
          decoration: BoxDecoration(
              color: Colors.white, borderRadius: BorderRadius.circular(24)),
          width: isDesktopSize(context)
              ? scrWidth(context) * 0.33
              : isTabletSize(context)
                  ? scrWidth(context) * 0.6
                  : scrWidth(context),

          height: isDesktopSize(context)
              ? scrHeight(context) * 0.66
              : isTabletSize(context)
                  ? scrHeight(context) * 0.8
                  : scrHeight(context),
          //color: Colors.white,
          child: Card(
            margin: EdgeInsets.zero,
            elevation: 10,
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
            child: Form(
              key: _formKey,
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 48),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CustomTextFormField(
                      hintText: 'Email',
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter some text';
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
                      enableVisibilityButton: true,
                      obscureText: true,
                    ),
                    SizedBox(
                      width: double.infinity,
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 16.0),
                      child: ElevatedButton(
                        onPressed: () async {
                          // // Validate returns true if the form is valid, or false otherwise.
                          if (_formKey.currentState!.validate()) {
                            Navigator.pushReplacement(
                              context,
                              PageRouteBuilder(
                                pageBuilder:
                                    (context, animation1, animation2) =>
                                        TemplateScreen(),
                                transitionDuration: Duration.zero,
                              ),
                            );
                          }
                        },
                        child: const Text('Sign in'),
                      ),
                    ),
                    // InkWell(
                    //   child: Text(
                    //     "Don't have an account? Click here to register!",
                    //     style: TextStyle(
                    //         color: Colors.grey[800],
                    //         fontWeight: FontWeight.bold),
                    //   ),
                    //   onTap: () {
                    //     Navigator.pushNamed(context, '/register');
                    //   },
                    // )
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text("Don't have an account?"),
                        TextButton(
                            onPressed: () {}, child: Text("Register now!"))
                      ],
                    )
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
