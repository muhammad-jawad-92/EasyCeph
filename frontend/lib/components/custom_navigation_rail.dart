import 'dart:html';

import 'package:flutter/material.dart';
import 'package:frontend/screens/ceph_analysis.dart';
import 'package:frontend/screens/dashboard.dart';
import 'package:frontend/screens/patients_directory.dart';
import 'package:frontend/screens/profile_screen.dart';
import 'package:frontend/screens/signin.dart';
import 'package:frontend/screens/my_patients.dart';
import 'package:frontend/services/globals.dart';
import 'package:frontend/util/authentication.dart';
import 'package:frontend/components/custom_drawer.dart';

class CustomNavigationRail extends StatefulWidget {
  Function changeScreenCallback;
  CustomNavigationRail(this.changeScreenCallback, {Key? key}) : super(key: key);

  @override
  _CustomNavigationRailState createState() => _CustomNavigationRailState();
}

class _CustomNavigationRailState extends State<CustomNavigationRail> {
  late int _selectedIndex = convertSidebarSelectionEnumtoIndex();
  FirebaseAuthService auth = FirebaseAuthService();

  void refreshNavRailCallback() {
    if (mounted) {
      setState(() {});
    }
  }

  int convertSidebarSelectionEnumtoIndex() {
    if (Globals.globalSidebarSelection == SideBarSelection.dashboard) {
      return 0;
    }
    if (Globals.globalSidebarSelection == SideBarSelection.myPatients) {
      return 1;
    }
    // if (Globals.globalSidebarSelection == SideBarSelection.patientsDirectory) {
    //   return 2;
    // }
    if (Globals.globalSidebarSelection == SideBarSelection.cephAnalysis) {
      return 2;
    }
    if (Globals.globalSidebarSelection == SideBarSelection.profile) {
      return 3;
    }
    return 0;
  }

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    WidgetsBinding.instance?.addPostFrameCallback((_) async {
      if (window.localStorage['avatar'] == null) {
        if (mounted) {
          setState(() {});
        }
      }
    });

    return LayoutBuilder(builder: (context, constraints) {
      return SingleChildScrollView(
        child: ConstrainedBox(
          constraints: BoxConstraints(minHeight: constraints.maxHeight),
          child: IntrinsicHeight(
            child: NavigationRail(
              // selectedIconTheme:
              //     IconThemeData(color: Theme.of(context).colorScheme.primary),
              // selectedLabelTextStyle:
              //     TextStyle(color: Theme.of(context).colorScheme.primary),
              selectedIndex: _selectedIndex,
              onDestinationSelected: (int index) {
                if (mounted) {
                  setState(() {
                    _selectedIndex = index;

                    if (index == 0) {
                      Globals.globalSidebarSelection =
                          SideBarSelection.dashboard;
                    }
                    if (index == 1) {
                      Globals.globalSidebarSelection =
                          SideBarSelection.myPatients;
                    }
                    // if (index == 2) {
                    //   Globals.globalSidebarSelection =
                    //       SideBarSelection.patientsDirectory;
                    // }
                    if (index == 2) {
                      Globals.globalSidebarSelection =
                          SideBarSelection.cephAnalysis;
                    }
                    if (index == 3) {
                      Globals.globalSidebarSelection = SideBarSelection.profile;
                    }

                    //widget.changeScreenCallback(CephAnalysisScreen());
                    switch (index) {
                      case 0:
                        widget.changeScreenCallback(DashboardScreen(
                            changeScreenCallback: widget.changeScreenCallback));
                        break;
                      case 1:
                        widget.changeScreenCallback(MyPatientsScreen());
                        break;
                      // case 2:
                      //   // widget.changeScreenCallback(PatientsDirectory());
                      //   break;
                      case 2:
                        widget.changeScreenCallback(CephAnalysisScreen());
                        break;
                      case 3:
                        widget.changeScreenCallback(profileScreen(
                          refreshNavRailCallback: this.refreshNavRailCallback,
                          refreshDrawerCallback: () {},
                        ));
                        break;
                      case 4:
                        auth.signOut().then((res) {
                          if (res) {
                            window.localStorage.clear();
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

                        //widget.changeScreenCallback(DashboardScreen());

                        break;
                    }
                  });
                }
              },
              leading: Container(
                child: Image.asset(
                  "assets/images/avatar-${window.localStorage['avatar'] ?? 'none'}.png",
                  scale: 2,
                  //scale: ,
                  //width: 400,
                  fit: BoxFit.contain,

                  // fit: BoxFit.cover,
                ),
              ),
              labelType: NavigationRailLabelType.all,
              destinations: <NavigationRailDestination>[
                NavigationRailDestination(
                  icon: Icon(Icons.window),
                  selectedIcon: Icon(Icons.window),
                  label: Text('Home'),
                ),
                NavigationRailDestination(
                  icon: Icon(Icons.account_circle_outlined),
                  selectedIcon: Icon(Icons.account_circle),
                  label: Column(
                    children: [Text("My"), Text("Patients")],
                  ),
                ),
                // NavigationRailDestination(
                //   icon: Icon(Icons.people_alt_outlined),
                //   selectedIcon: Icon(Icons.people),
                //   label: Column(
                //     children: [Text('Patients'), Text("Directory")],
                //   ),
                // ),
                NavigationRailDestination(
                  icon: Icon(Icons.assessment_outlined),
                  selectedIcon: Icon(Icons.assessment),
                  label: Column(
                    children: [Text("Ceph"), Text("Analysis")],
                  ),
                ),
                NavigationRailDestination(
                    icon: Icon(Icons.person),
                    selectedIcon: Icon(Icons.person),
                    label: Text("Profile")),
                NavigationRailDestination(
                    icon: Icon(Icons.logout),
                    selectedIcon: Icon(Icons.logout),
                    label: Text("Logout")),
                // NavigationRailDestination(
                //     icon: Visibility(
                //         maintainSize: true,
                //         visible: false,
                //         child: Icon(Icons.filter_none)),
                //     label: Text(""))
              ],
            ),
          ),
        ),
      );
    });
  }
}
