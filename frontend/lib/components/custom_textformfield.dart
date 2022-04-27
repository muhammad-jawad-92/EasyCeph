import 'package:flutter/material.dart';

class CustomTextFormField extends StatefulWidget {
  /*When obscurity is true and enableVisibilityButton is true, then the text is initially not visible.
  but can be changed. When obscurity is false and enableVisibilityButton is true, then the text is initially visible.
  but can be changed.*/

  String hintText;
  bool obscureText;
  TextEditingController? controller;
  String? Function(String?)? validator;
  bool enableVisibilityButton;
  void Function()? onTap;
  bool expands;

  CustomTextFormField(
      {Key? key,
      required this.hintText,
      this.obscureText = false,
      this.controller,
      this.validator,
      this.enableVisibilityButton = false,
      this.expands = false,
      this.onTap})
      : super(key: key);

  @override
  _CustomTextFormFieldState createState() => _CustomTextFormFieldState();
}

class _CustomTextFormFieldState extends State<CustomTextFormField> {
  //bool _isVisible = false;
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: widget.controller,
      obscureText: widget.obscureText,
      onTap: widget.onTap,
      expands: widget.expands,
      decoration: InputDecoration(
          hintText: widget.hintText,
          suffixIcon: widget.enableVisibilityButton
              ? IconButton(
                  color: Theme.of(context).colorScheme.primary,
                  //focusColor: Theme.of(context).colorScheme.secondary,
                  onPressed: () {
                    setState(() {
                      widget.obscureText = !widget.obscureText;
                    });
                  },
                  icon: Icon(widget.obscureText
                      ? Icons.visibility_off
                      : Icons.visibility),
                )
              : SizedBox(
                  height: 0,
                  width: 0,
                ),
          filled: true,
          fillColor: Colors.grey[200],
          border: OutlineInputBorder(
              borderSide: BorderSide.none,
              borderRadius: BorderRadius.circular(8))),

      // The validator receives the text that the user has entered.
      validator: widget.validator,
      // validator: (value) {
      //   if (value == null || value.isEmpty) {
      //     return 'Please enter some text';
      //   }
      //
      //   if (!RegExp(
      //           r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+")
      //       .hasMatch(value)) {
      //     return "Invalid Email";
      //   }
      //
      //   return null;
      // },
    );
  }
}
