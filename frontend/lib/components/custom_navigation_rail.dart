import 'package:flutter/material.dart';
import 'package:frontend/screens/ceph_analysis.dart';
import 'package:frontend/screens/dashboard.dart';
import 'package:frontend/screens/login.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  static const String _title = 'Flutter Code Sample';

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      title: _title,
      home: MyStatefulWidget(),
    );
  }
}

class MyStatefulWidget extends StatefulWidget {
  const MyStatefulWidget({Key? key}) : super(key: key);

  @override
  State<MyStatefulWidget> createState() => _MyStatefulWidgetState();
}

class _MyStatefulWidgetState extends State<MyStatefulWidget> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Row(
        children: <Widget>[
          NavigationRail(
            selectedIndex: _selectedIndex,
            onDestinationSelected: (int index) {
              setState(() {
                _selectedIndex = index;
              });
            },
            labelType: NavigationRailLabelType.selected,
            destinations: const <NavigationRailDestination>[
              NavigationRailDestination(
                icon: Icon(Icons.favorite_border),
                selectedIcon: Icon(Icons.favorite),
                label: Text('a'),
              ),
              NavigationRailDestination(
                icon: Icon(Icons.bookmark_border),
                selectedIcon: Icon(Icons.book),
                label: Text('Second'),
              ),
              NavigationRailDestination(
                icon: Icon(Icons.star_border),
                selectedIcon: Icon(Icons.star),
                label: Text('Third'),
              ),
            ],
          ),
          const VerticalDivider(thickness: 1, width: 1),
          // This is the main content.
          Expanded(
            child: Center(
              child: Text('selectedIndex: $_selectedIndex'),
            ),
          )
        ],
      ),
    );
  }
}

class CustomNavigationRail extends StatefulWidget {
  Function changeScreenCallback;
  CustomNavigationRail(this.changeScreenCallback, {Key? key}) : super(key: key);

  @override
  _CustomNavigationRailState createState() => _CustomNavigationRailState();
}

class _CustomNavigationRailState extends State<CustomNavigationRail> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return NavigationRail(
      selectedIconTheme: IconThemeData(color: Theme.of(context).accentColor),
      selectedLabelTextStyle: TextStyle(color: Theme.of(context).accentColor),
      selectedIndex: _selectedIndex,
      onDestinationSelected: (int index) {
        setState(() {
          _selectedIndex = index;
          //widget.changeScreenCallback(CephAnalysisScreen());
          switch (index) {
            case 0:
              widget.changeScreenCallback(DashboardScreen());
              break;
            case 1:
              widget.changeScreenCallback(DashboardScreen());
              break;
            case 2:
              widget.changeScreenCallback(DashboardScreen());
              break;
            case 3:
              widget.changeScreenCallback(CephAnalysisScreen());
              break;
            case 4:
              Navigator.pushReplacement(
                context,
                PageRouteBuilder(
                  pageBuilder: (context, animation1, animation2) =>
                      LoginScreen(),
                  transitionDuration: Duration.zero,
                ),
              );
              //widget.changeScreenCallback(DashboardScreen());

              break;
          }
        });
      },
      leading: Container(
        child: Image.asset(
          "assets/images/profile-photo.png",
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
            children: [Text("Doctor's"), Text("Panel")],
          ),
        ),
        NavigationRailDestination(
          icon: Icon(Icons.people_alt_outlined),
          selectedIcon: Icon(Icons.people),
          label: Text('Patients'),
        ),
        NavigationRailDestination(
          icon: Icon(Icons.assessment_outlined),
          selectedIcon: Icon(Icons.assessment),
          label: Column(
            children: [Text("Ceph"), Text("Analysis")],
          ),
        ),
        NavigationRailDestination(
            icon: Icon(Icons.logout),
            selectedIcon: Icon(Icons.logout),
            label: Text("Logout")),
      ],
    );
  }
}
