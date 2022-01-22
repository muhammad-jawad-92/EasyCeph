//import 'dart:ffi';

import 'package:frontend/screens/dashboard.dart';
import 'package:frontend/screens/signin.dart';
import 'package:flutter/material.dart';
import 'package:frontend/screens/template.dart';
import 'package:frontend/services/auth.dart';

void main() {
  runApp(MyApp());
}

final GlobalKey<NavigatorState> navigatorKey = new GlobalKey<NavigatorState>();

class MyApp extends StatelessWidget {
  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'EasyCeph',
      navigatorKey: navigatorKey,
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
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
          primaryColor: Colors.white,
          accentColor: Color(0xFF4F61CA),
          //backgroundColor: Colors.white,
          canvasColor: Colors.white, // includes drawer background color
          scaffoldBackgroundColor: Colors.grey[50],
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
          ))),

      //home: MyHomePage(title: 'Flutter Demo Home Page'),
      home: SigninScreen(),
      // initialRoute: '/home',
      // routes: {
      //   // When navigating to the "/" route, build the FirstScreen widget.
      //   '/login': (context) => LoginScreen(),
      //   '/home': (context) => DashboardScreen(),
      //   // When navigating to the "/second" route, build the SecondScreen widget.
      // },
    );
  }
}
