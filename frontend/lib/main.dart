//import 'dart:ffi';

import 'dart:html';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:frontend/screens/dashboard.dart';
import 'package:frontend/screens/signin.dart';
import 'package:flutter/material.dart';
import 'package:frontend/screens/template.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp(MyApp());
}

final GlobalKey<NavigatorState> navigatorKey = new GlobalKey<NavigatorState>();

class MyApp extends StatelessWidget {
  // This widget is the root of your application.
  final ThemeData theme = ThemeData();
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
        title: 'EasyCeph',
        navigatorKey: navigatorKey,
        debugShowCheckedModeBanner: false,
        theme: theme.copyWith(
            // This is the theme of your application.
            //
            // Try running your application with "flutter run". You'll see the
            // application has a blue toolbar. Then, without quitting the app, try
            // changing the primarySwatch below to Colors.green and then invoke
            // "hot reload" (press "r" in the console where you ran "flutter run",
            // or simply save your changes to "hot reload" in a Flutter IDE).
            // Notice that the counter didn't reset back to zero; the application
            // is not restarted.
            //primarySwatch: Colors.deepPurple,
            //primarySwatch: Color(0xFF4F61CA),
            //primaryColor: Colors.white,
            colorScheme: theme.colorScheme.copyWith(
              primary: Color(0xFF4F61CA),
              //onPrimary: Color(0xFF4F61CA),
              //secondary: Color(0xFF4F61CA),

              // background: Colors.red,
              // surface: Colors.red,
              // onSurface: Colors.red,
              // onBackground: Colors.red,
              //onSurface: Colors.green, // body text color
            ),

            //backgroundColor: Colors.white,
            canvasColor: Colors.white, // includes drawer background color
            //scaffoldBackgroundColor: Colors.grey[50],
            //buttonTheme: ButtonThemeData(buttonColor: Color(0x0000000)),
            elevatedButtonTheme: ElevatedButtonThemeData(
              style: ButtonStyle(
                minimumSize: MaterialStateProperty.all<Size>(Size(150, 50)),
                shape: MaterialStateProperty.all<RoundedRectangleBorder>(
                    RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10.0),
                )),
                elevation: MaterialStateProperty.all<double>(0),
                backgroundColor: MaterialStateProperty.all<Color>(
                  Color(0xFF4F61CA),
                ),
              ),
            ),
            textButtonTheme: TextButtonThemeData(
              style: ButtonStyle(
                foregroundColor: MaterialStateProperty.all<Color>(
                  Color(0xFF4F61CA),
                ),
              ),
            ),
            snackBarTheme:
                SnackBarThemeData(backgroundColor: Color(0xFF4F61CA))),

        //home: MyHomePage(title: 'Flutter Demo Home Page'),
        home: StreamBuilder(
            stream: FirebaseAuth.instance.authStateChanges(),
            builder: (context, snapshot) {
              if (snapshot.hasData &&
                  window.localStorage['isActivated'] == 'true') {
                print("Snapshot data: ${snapshot.data}");
                return const TemplateScreen();
              }
              return const SigninScreen();
            }));
  }
}

// TemplateScreen(),
// initialRoute: '/home',
// routes: {
//   // When navigating to the "/" route, build the FirstScreen widget.
//   '/login': (context) => LoginScreen(),
//   '/home': (context) => DashboardScreen(),
//   // When navigating to the "/second" route, build the SecondScreen widget.
// },
// );
