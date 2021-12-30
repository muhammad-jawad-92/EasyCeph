import 'package:flutter/material.dart';
import 'package:frontend/screens/ceph_analysis.dart';
import 'package:frontend/screens/dashboard.dart';
import 'package:frontend/screens/login.dart';

class CustomDrawer extends StatefulWidget {
  const CustomDrawer({Key? key}) : super(key: key);

  @override
  _CustomDrawerState createState() => _CustomDrawerState();
}

class _CustomDrawerState extends State<CustomDrawer> {
  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        //padding: EdgeInsets.zero,
        children: <Widget>[
          DrawerHeader(
              decoration: BoxDecoration(
                color: Colors.white,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Expanded(
                    child: Container(
                      child: Image.asset(
                        "assets/images/profile-photo.png", height: 400,
                        //scale: ,
                        //width: 400,
                        fit: BoxFit.contain,

                        // fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  Center(child: Text("Dr. Example"))
                ],
              )),
          Expanded(
            child: Column(
              children: [
                ListTile(
                  leading: Icon(Icons.window),
                  title: Text('Dashboard'),
                  onTap: () {
                    Navigator.pushReplacement(
                      context,
                      PageRouteBuilder(
                        pageBuilder: (context, animation1, animation2) =>
                            DashboardScreen(),
                        transitionDuration: Duration.zero,
                      ),
                    );
                  },
                ),
                ListTile(
                  leading: Icon(Icons.account_circle_outlined),
                  title: Text('Doctors Panel'),
                ),
                ListTile(
                  leading: Icon(Icons.people),
                  title: Text('Patients'),
                ),
                ListTile(
                  leading: Icon(Icons.assessment),
                  title: Text('Ceph Analysis'),
                  onTap: () {
                    Navigator.pushReplacement(
                      context,
                      PageRouteBuilder(
                        pageBuilder: (context, animation1, animation2) =>
                            CephAnalysisScreen(),
                        transitionDuration: Duration.zero,
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
          ListTile(
            leading: Icon(Icons.logout),
            title: Text('Logout'),
            onTap: () {
              Navigator.pushReplacement(
                context,
                PageRouteBuilder(
                  pageBuilder: (context, animation1, animation2) =>
                      LoginScreen(),
                  transitionDuration: Duration.zero,
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
