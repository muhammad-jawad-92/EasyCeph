import 'dart:html';

import 'package:flutter/material.dart';
import 'package:frontend/components/custom_appbar.dart';
import 'package:frontend/components/custom_body.dart';
import 'package:frontend/components/custom_drawer.dart';
import 'package:frontend/components/custom_navigation_rail.dart';
import 'package:frontend/screens/dashboard.dart';

class TemplateScreen extends StatefulWidget {
  const TemplateScreen({Key? key}) : super(key: key);

  @override
  _TemplateScreenState createState() => _TemplateScreenState();
}

class _TemplateScreenState extends State<TemplateScreen> {
  bool _sidebarOpen = false;
  late Widget body = DashboardScreen(
    changeScreenCallback: this.changeScreenCallback,
  );

  void changeScreenCallback(Widget screen) {
    setState(() {
      this.body = screen;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: generateAppBar(() {
        setState(() {
          this._sidebarOpen = !this._sidebarOpen;
          window.localStorage['sidebarOpen'] = _sidebarOpen.toString();
        });
      }),
      body: CustomBody(
        //sidebarOpen: _sidebarOpen,
        sidebar: this._sidebarOpen
            ? CustomDrawer(this.changeScreenCallback)
            : Expanded(
                flex: 0,
                child: CustomNavigationRail(this.changeScreenCallback)),
        body: this.body,
      ),
    );
  }
}
