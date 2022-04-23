import 'package:flutter/material.dart';
import 'package:frontend/components/custom_form.dart';
import 'package:frontend/components/custom_textformfield.dart';
import 'package:frontend/screens/template.dart';
import 'package:frontend/services/procedures.dart';

class profileScreen extends StatefulWidget {
  profileScreen({Key? key}) : super(key: key);

  @override
  State<profileScreen> createState() => _profileScreenState();
}

class _profileScreenState extends State<profileScreen> {
  final formKey = GlobalKey<FormState>();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Column(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(
                width: 50,
                height: 50,
              ),
              Expanded(
                flex: 1,
                child: Align(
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
              ),
              // Adding a profile image in cennter below title
            ]),
        Center(
          child: CustomForm(
              formKey: formKey,
              height: isDesktopSize(context)
                  ? scrHeight(context) * 0.5
                  : isTabletSize(context)
                      ? scrHeight(context) * 0.5
                      : scrHeight(context),
              width: isDesktopSize(context)
                  ? scrWidth(context) * 0.5
                  : isTabletSize(context)
                      ? scrWidth(context) * 0.5
                      : scrWidth(context),
              children: [
                Image.asset('assets/images/profile-photo.png'),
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
                  child: ElevatedButton(
                    onPressed: () async {
                      // // Validate returns true if the form is valid, or false otherwise.
                      // if (formKey.currentState!.validate()) {
                      //   await auth
                      //       .signInWithEmailPassword(emailController.text,
                      //           passwordController.text, context)
                      //       .then((res) {
                      //     if (res != null) {
                      //       print("Res $res");

                      //       Navigator.pushReplacement(
                      //         context,
                      //         PageRouteBuilder(
                      //           pageBuilder: (context, animation1, animation2) =>
                      //               TemplateScreen(),
                      //           transitionDuration: Duration.zero,
                      //         ),
                      //       );
                      //     }
                      //   });
                      // }
                    },
                    child: const Text('Sign in'),
                  ),
                ),
              ]),
        )
      ],
    );
  }
}
