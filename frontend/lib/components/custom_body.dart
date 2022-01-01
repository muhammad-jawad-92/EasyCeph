import 'package:flutter/material.dart';
import 'package:frontend/components/custom_drawer.dart';
import 'package:frontend/components/custom_navigation_rail.dart';

class CustomBody extends StatefulWidget {
  Widget sidebar;
  Widget body;
  CustomBody({Key? key, required this.sidebar, required Widget this.body})
      : super(key: key);

  @override
  _CustomBodyState createState() => _CustomBodyState();
}

class _CustomBodyState extends State<CustomBody> {
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        // widget.sidebarOpen
        //     ? Expanded(flex: 0, child: CustomNavigationRail())
        //     : CustomDrawer(),

        //Expanded(flex: 1, child: CustomDrawer()),
        widget.sidebar,
        Expanded(flex: 4, child: widget.body)
      ],
    );
  }
}
