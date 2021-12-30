import 'package:flutter/material.dart';

AppBar generateAppBar() {
  return AppBar(
    title: Image.asset("assets/images/logo.png", height: 56 - 1),
    //title: const Text('Home'),
    elevation: 0,
  );
}
