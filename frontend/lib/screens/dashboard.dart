import 'package:frontend/components/custom_appbar.dart';
import 'package:frontend/components/custom_drawer.dart';
import 'package:frontend/components/drag_object.dart';
import 'package:frontend/screens/login.dart';
import 'package:flutter/material.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({Key? key}) : super(key: key);

  @override
  _DashboardScreenState createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: generateAppBar(),
      drawer: CustomDrawer(),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            "Good Morning, Dr. Example",
            style: TextStyle(
                fontSize: 30,
                color: Theme.of(context).accentColor,
                fontWeight: FontWeight.bold),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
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
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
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
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                Text("180 Patients",
                    style: TextStyle(
                        fontWeight: FontWeight.bold, color: Colors.grey)),
              ]),
            ],
          ),
          SizedBox(
            width: double.infinity,
          )
        ],
      ),
    );
  }
}
