import 'package:flutter/material.dart';
import 'package:frontend/components/custom_form.dart';
import 'package:frontend/components/custom_textformfield.dart';
import 'package:frontend/screens/template.dart';
import 'package:frontend/services/database.dart';
import 'package:frontend/services/procedures.dart';
import 'package:intl/intl.dart';

class AddPatientDialog extends StatefulWidget {
  Function refreshPatientsListCallback;
  AddPatientDialog(
    this.refreshPatientsListCallback, {
    Key? key,
  }) : super(key: key);

  @override
  _AddPatientDialogState createState() => _AddPatientDialogState();
}

class _AddPatientDialogState extends State<AddPatientDialog> {
  final GlobalKey<ScaffoldState> _scaffoldKey = new GlobalKey<ScaffoldState>();
  final formKey = GlobalKey<FormState>();
  final nameController = TextEditingController();
  final ageController = TextEditingController();
  final genderController = TextEditingController();
  String? dropdownValue = null;
  bool _isLoadingAddPatient = false;

  @override
  void dispose() {
    // Clean up the controller when the widget is disposed.
    nameController.dispose();
    ageController.dispose();
    genderController.dispose();
    super.dispose();
  }

  bool isNumeric(String s) {
    return double.tryParse(s) != null;
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(32.0))),
      child: CustomForm(
        horizontalPadding: 0,
        formKey: formKey,
        height: isDesktopSize(context)
            ? scrHeight(context) * 0.8
            : isTabletSize(context)
                ? scrHeight(context) * 0.9
                : scrHeight(context),
        width: isDesktopSize(context)
            ? scrWidth(context) * 0.33
            : isTabletSize(context)
                ? scrWidth(context) * 0.6
                : scrWidth(context),
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 0, right: 8),
            child: Align(
                alignment: Alignment.centerRight,
                child: IconButton(
                    onPressed: () {
                      Navigator.of(context).pop();
                    },
                    icon: Icon(
                      Icons.close,
                      color: Theme.of(context).colorScheme.primary,
                    ))),
          ),
          Image.asset('assets/images/logo.png'),
          SizedBox(
            height: 16,
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 48),
            child: CustomTextFormField(
              hintText: 'Name',
              controller: nameController,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please enter a name';
                }
                return null;
              },
            ),
          ),
          SizedBox(
            height: 16,
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 48),
            child: CustomTextFormField(
              hintText: 'Age',
              controller: ageController,
              // onTap: () async {
              //   DateTime? selectedDate = await showDatePicker(
              //     context: context,
              //     initialDate: DateTime.now(),
              //     firstDate: DateTime(2000),
              //     lastDate: DateTime(2025),
              //     initialDatePickerMode: DatePickerMode.year,
              //   );

              //   if (selectedDate != null) {
              //     ageController.text =
              //         DateFormat("dd-MM-yyyy").format(selectedDate);
              //   }
              // },
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please enter a valid age';
                } else if (!isNumeric(value)) {
                  return 'Please enter a valid age';
                }
                return null;
              },
            ),
          ),
          SizedBox(
            height: 16,
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 48),
            child: DropdownButtonFormField<String>(
              decoration: InputDecoration(
                hintText: 'Gender',
                border: OutlineInputBorder(
                    borderSide: BorderSide.none,
                    borderRadius: BorderRadius.circular(8)),
                filled: true,
                fillColor: Colors.grey[200],
              ),
              value: dropdownValue,
              icon: const Icon(Icons.arrow_downward),
              elevation: 16,
              // style: const TextStyle(
              //     color: Colors.deepPurple),
              // underline: Container(
              //   height: 2,
              //   color: Colors.deepPurpleAccent,
              // ),
              onChanged: (String? newValue) {
                setState(() {
                  dropdownValue = newValue!;
                });
              },
              items: <String>['Male', 'Female', 'Other']
                  .map<DropdownMenuItem<String>>((String value) {
                return DropdownMenuItem<String>(
                  value: value,
                  child: Text(value),
                );
              }).toList(),
            ),
          ),
          SizedBox(
            height: 16,
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 16.0, horizontal: 48),
            child: this._isLoadingAddPatient
                ? Center(child: CircularProgressIndicator())
                : ElevatedButton(
                    onPressed: () async {
                      // // Validate returns true if the form is valid, or false otherwise.
                      if (formKey.currentState!.validate()) {
                        setState(() {
                          this._isLoadingAddPatient = true;
                        });
                        await DatabaseService()
                            .addPatient(nameController.text,
                                int.parse(ageController.text), dropdownValue)
                            .then((value) {
                          setState(() {
                            this._isLoadingAddPatient = false;
                          });
                          // If the form is valid, display a Snackbar.
                          // Scaffold.of(context).showSnackBar(
                          //   SnackBar(
                          //     content: Text('Patient Added Successfully!'),
                          //   ),
                          // ),

                          Navigator.pop(context);
                          widget.refreshPatientsListCallback();
                        });
                      }
                    },
                    child: const Text('Add Patient'),
                  ),
          ),
        ],
      ),
    );
  }
}
