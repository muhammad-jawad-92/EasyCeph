import 'package:flutter/material.dart';
import 'package:frontend/screens/template.dart';
import 'package:frontend/services/procedures.dart';

import 'custom_textformfield.dart';

class CustomForm extends StatefulWidget {
  List<Widget> children;
  double height;
  double width;

  CustomForm(
      {Key? key,
      required this.children,
      required this.height,
      required this.width})
      : super(key: key);

  @override
  _CustomFormState createState() => _CustomFormState();
}

class _CustomFormState extends State<CustomForm> {
  final _formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
          color: Colors.white, borderRadius: BorderRadius.circular(24)),
      height: widget.height,
      width: widget.width,
      //color: Colors.white,
      child: Card(
        margin: EdgeInsets.zero,
        elevation: 10,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        child: Form(
          key: _formKey,
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 48),
            child: Center(
              child: ListView(
                shrinkWrap: true,
                // crossAxisAlignment: CrossAxisAlignment.stretch,
                // mainAxisAlignment: MainAxisAlignment.center,
                children: widget.children,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
