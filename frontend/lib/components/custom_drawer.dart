import 'dart:html';

import 'package:flutter/material.dart';
import 'package:frontend/screens/ceph_analysis.dart';
import 'package:frontend/screens/dashboard.dart';
import 'package:frontend/screens/profile_screen.dart';
import 'package:frontend/screens/signin.dart';
import 'package:frontend/constants.dart';
import 'package:frontend/screens/my_patients.dart';
import 'package:frontend/util/authentication.dart';

import 'package:frontend/services/globals.dart';

enum SideBarSelection {
  dashboard,
  myPatients,
  patientsDirectory,
  profile,
  cephAnalysis,
}

class CustomDrawer extends StatefulWidget {
  Function changeScreenCallback;
  CustomDrawer(this.changeScreenCallback, {Key? key}) : super(key: key);

  @override
  _CustomDrawerState createState() => _CustomDrawerState();
}

class _CustomDrawerState extends State<CustomDrawer> {
  SideBarSelection _drawerSelection = Globals.globalSidebarSelection;
  FirebaseAuthService auth = FirebaseAuthService();

  void refreshDrawerCallback() {
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    print("in build ${_drawerSelection}");
    return Drawer(
      elevation: 0,
      child: LayoutBuilder(builder: (context, constraints) {
        return SingleChildScrollView(
          child: ConstrainedBox(
            constraints: BoxConstraints(minHeight: constraints.maxHeight),
            child: IntrinsicHeight(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                //padding: EdgeInsets.zero,
                children: <Widget>[
                  DrawerHeader(
                      margin: EdgeInsets
                          .zero, //This removes the greyish line below the header
                      // decoration: BoxDecoration(
                      //     border: Border.all(
                      //   width: 1,
                      //   color: Colors.white,
                      //   style: BorderStyle.none,
                      // )),
                      // decoration: BoxDecoration(
                      //   color: Colors.white,
                      // ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Expanded(
                            flex: 1,
                            child: Container(
                              child: Padding(
                                padding: const EdgeInsets.only(right: 8.0),
                                child: Image.asset(
                                  "assets/images/avatar-${window.localStorage['avatar'] ?? 'none'}.png",
                                  height: 400,
                                  //scale: ,
                                  //width: 400,
                                  fit: BoxFit.contain,

                                  // fit: BoxFit.cover,
                                ),
                              ),
                            ),
                          ),
                          Expanded(
                              flex: 1,
                              child: Align(
                                  alignment: Alignment.centerLeft,
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        window.localStorage['name'] ?? "",
                                        style: TextStyle(
                                            color: Theme.of(context)
                                                .colorScheme
                                                .primary,
                                            fontSize: 24,
                                            fontWeight: FontWeight.bold),
                                      ),
                                      Text(
                                        window.localStorage['designation'] ??
                                            "",
                                        style: TextStyle(
                                            color: Colors.grey,
                                            fontSize: 12,
                                            fontWeight: FontWeight.bold),
                                      ),
                                    ],
                                  )))
                        ],
                      )),
                  //Text("yo"),
                  ListTileTheme(
                    textColor: Theme.of(context).colorScheme.primary,
                    iconColor: Theme.of(context).colorScheme.primary,
                    selectedColor: Colors.white,
                    selectedTileColor: Theme.of(context).colorScheme.primary,
                    child: ListTile(
                      leading: Icon(Icons.window),
                      title: Text('Home'),
                      selected: _drawerSelection == SideBarSelection.dashboard,
                      onTap: () {
                        setState(() {
                          print('work');
                          _drawerSelection = SideBarSelection.dashboard;

                          Globals.globalSidebarSelection =
                              SideBarSelection.dashboard;
                          widget.changeScreenCallback(DashboardScreen(
                              changeScreenCallback:
                                  widget.changeScreenCallback));
                        });

                        // Navigator.pushReplacement(
                        //   context,
                        //   PageRouteBuilder(
                        //     pageBuilder: (context, animation1, animation2) =>
                        //         DashboardScreen(),
                        //     transitionDuration: Duration.zero,
                        //   ),
                        // );
                      },
                    ),
                  ),
                  ListTileTheme(
                    textColor: Theme.of(context).colorScheme.primary,
                    iconColor: Theme.of(context).colorScheme.primary,
                    selectedColor: Colors.white,
                    selectedTileColor: Theme.of(context).colorScheme.primary,
                    child: ListTile(
                      selected: _drawerSelection == SideBarSelection.myPatients,
                      leading: Icon(Icons.account_circle_outlined),
                      title: Text('My Patients'),
                      onTap: () {
                        setState(() {
                          print("h");
                          this._drawerSelection = SideBarSelection.myPatients;

                          Globals.globalSidebarSelection =
                              SideBarSelection.myPatients;

                          print(this._drawerSelection);
                          widget.changeScreenCallback(MyPatientsScreen());
                        });
                        // Navigator.pushReplacement(
                        //   context,
                        //   PageRouteBuilder(
                        //     pageBuilder: (context, animation1, animation2) =>
                        //         DashboardScreen(),
                        //     transitionDuration: Duration.zero,
                        //   ),
                        // );
                      },
                    ),
                  ),
                  // ListTileTheme(
                  //   textColor: Theme.of(context).colorScheme.primary,
                  //   iconColor: Theme.of(context).colorScheme.primary,
                  //   selectedColor: Colors.white,
                  //   selectedTileColor: Theme.of(context).colorScheme.primary,
                  //   child: ListTile(
                  //     leading: Icon(Icons.people),
                  //     title: Text('Patients Directory'),
                  //     selected: _drawerSelection ==
                  //         SideBarSelection.patientsDirectory,
                  //     onTap: () {
                  //       setState(() {
                  //         _drawerSelection = SideBarSelection.patientsDirectory;
                  //         Globals.globalSidebarSelection =
                  //             SideBarSelection.patientsDirectory;
                  //       });
                  //     },
                  //   ),
                  // ),
                  ListTileTheme(
                    textColor: Theme.of(context).colorScheme.primary,
                    iconColor: Theme.of(context).colorScheme.primary,
                    selectedColor: Colors.white,
                    selectedTileColor: Theme.of(context).colorScheme.primary,
                    child: ListTile(
                      leading: Icon(Icons.assessment),
                      title: Text('Ceph Analysis'),
                      selected:
                          _drawerSelection == SideBarSelection.cephAnalysis,
                      onTap: () {
                        setState(() {
                          _drawerSelection = SideBarSelection.cephAnalysis;
                          Globals.globalSidebarSelection =
                              SideBarSelection.cephAnalysis;
                          widget.changeScreenCallback(CephAnalysisScreen());
                        });
                        // Navigator.pushReplacement(
                        //   context,
                        //   PageRouteBuilder(
                        //     pageBuilder: (context, animation1, animation2) =>
                        //         CephAnalysisScreen(),
                        //     transitionDuration: Duration.zero,
                        //   ),
                        // );
                      },
                    ),
                  ),
                  ListTileTheme(
                    textColor: Theme.of(context).colorScheme.primary,
                    iconColor: Theme.of(context).colorScheme.primary,
                    selectedColor: Colors.white,
                    selectedTileColor: Theme.of(context).colorScheme.primary,
                    child: ListTile(
                      leading: Icon(Icons.person),
                      title: Text('Profile'),
                      selected: _drawerSelection == SideBarSelection.profile,
                      onTap: () {
                        setState(() {
                          _drawerSelection = SideBarSelection.profile;
                          Globals.globalSidebarSelection =
                              SideBarSelection.profile;
                          widget.changeScreenCallback(profileScreen(
                            refreshDrawerCallback: this.refreshDrawerCallback,
                            refreshNavRailCallback: () {},
                          ));
                        });
                      },
                    ),
                  ),
                  const Spacer(), // or use Expanded(child: SizedBox())
                  Divider(height: 1.0, color: Colors.grey[400]),
                  ListTileTheme(
                    textColor: Theme.of(context).colorScheme.primary,
                    iconColor: Theme.of(context).colorScheme.primary,
                    selectedColor: Colors.white,
                    selectedTileColor: Theme.of(context).colorScheme.primary,
                    child: ListTile(
                      leading: Icon(Icons.logout),
                      title: Text('Logout'),
                      onTap: () {
                        auth.signOut().then((res) {
                          window.localStorage.clear();
                          if (res) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text('Logout successful')),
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
                          }
                        });
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      }),
    );
  }
}
