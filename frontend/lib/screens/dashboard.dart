import 'dart:html';

import 'package:frontend/components/custom_appbar.dart';
import 'package:frontend/components/custom_body.dart';
import 'package:frontend/components/custom_drawer.dart';
import 'package:frontend/components/custom_navigation_rail.dart';
import 'package:frontend/components/drag_object.dart';
import 'package:frontend/screens/signin.dart';
import 'package:flutter/material.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({Key? key}) : super(key: key);

  @override
  _DashboardScreenState createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  bool _sidebarOpen = false;
  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Expanded(
          flex: 1,
          child: Align(
            alignment: Alignment.bottomCenter,
            child: Text(
              "Good Morning, ${window.localStorage['name'] ?? ""}",
              style: TextStyle(
                  fontSize: 30,
                  color: Theme.of(context).colorScheme.primary,
                  fontWeight: FontWeight.bold),
            ),
          ),
        ),
        Expanded(
          flex: 6,
          child: Center(
            child: SingleChildScrollView(
              child: Wrap(
                direction: Axis.horizontal,
                //runAlignment: WrapAlignment.center,
                spacing: MediaQuery.of(context).size.width / 10,
                //spacing: 10,
                runSpacing: MediaQuery.of(context).size.width / 15,
                alignment: WrapAlignment.spaceEvenly,

                children: [
                  Column(children: [
                    Container(
                      height: MediaQuery.of(context).size.height / 3.5,
                      width: MediaQuery.of(context).size.height / 3.5,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(15),
                        color: Color(0xFFEDF0FF),
                      ),
                      child: Image.asset(
                        'assets/images/dashboard-pic-1.png',
                      ),
                    ),
                    Text(
                      'Total Patients',
                      style:
                          TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                    ),
                    Text("200 Patients",
                        style: TextStyle(
                            fontWeight: FontWeight.bold, color: Colors.grey)),
                  ]),
                  Column(children: [
                    Container(
                      height: MediaQuery.of(context).size.height / 3.5,
                      width: MediaQuery.of(context).size.height / 3.5,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(15),
                        color: Color(0xFFEDF0FF),
                      ),
                      child: Image.asset(
                        'assets/images/dashboard-pic-2.png',
                        fit: BoxFit.contain,
                      ),
                    ),
                    Text(
                      'Pending Patients',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text("20 Patients",
                        style: TextStyle(
                            fontWeight: FontWeight.bold, color: Colors.grey)),
                  ]),
                  Column(children: [
                    Container(
                      height: MediaQuery.of(context).size.height / 3.5,
                      width: MediaQuery.of(context).size.height / 3.5,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(15),
                        color: Color(0xFFEDF0FF),
                      ),
                      child: Image.asset(
                        'assets/images/dashboard-pic-3.png',
                        fit: BoxFit.contain,
                      ),
                    ),
                    Text(
                      'In-treatment Patients',
                      style:
                          TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                    ),
                    Text("180 Patients",
                        style: TextStyle(
                            fontWeight: FontWeight.bold, color: Colors.grey)),
                  ]),
                ],
              ),
            ),
          ),
        ),
        SizedBox(
          width: double.infinity,
        )
      ],
    );
  }
}
