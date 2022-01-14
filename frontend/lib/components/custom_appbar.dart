import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

AppBar generateAppBar(Function sidebarCallback) {
  return AppBar(
    backgroundColor: Colors.white,
    foregroundColor: Colors.black,
    leading: IconButton(
      icon: Icon(CupertinoIcons.line_horizontal_3_decrease),
      onPressed: () {
        sidebarCallback();
      },
    ),
    title: Image.asset("assets/images/logo.png", height: 56 - 1),
    //title: const Text('Home'),
    elevation: 0,
  );
}
