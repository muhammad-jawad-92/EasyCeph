import 'package:flutter/material.dart';

final kTextFormFieldDecoration = InputDecoration(
    hintText: 'Email',
    filled: true,
    fillColor: Colors.grey[200],
    border: OutlineInputBorder(
        borderSide: BorderSide.none, borderRadius: BorderRadius.circular(8)));
// DropdownButtonFormField<String>(
// decoration: InputDecoration(
// hintText: 'Select patient',
// border: OutlineInputBorder(
// borderSide: BorderSide.none,
// borderRadius: BorderRadius.circular(8)),
// filled: true,
// fillColor: Colors.grey[200],
// ),
// value: dropdownValue,
// icon: const Icon(Icons.arrow_downward),
// elevation: 16,
// // style: const TextStyle(
// //     color: Colors.deepPurple),
// // underline: Container(
// //   height: 2,
// //   color: Colors.deepPurpleAccent,
// // ),
// onChanged: (String? newValue) {
// setState(() {
// dropdownValue = newValue!;
// });
// },
// items: <String>['Male', 'Female', 'Other']
// .map<DropdownMenuItem<String>>((String value) {
// return DropdownMenuItem<String>(
// value: value,
// child: Text(value),
// );
// }).toList(),
// ),
