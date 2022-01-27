import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:frontend/components/add_patient_dialog.dart';
import 'package:frontend/components/custom_form.dart';
import 'package:frontend/components/custom_textformfield.dart';
import 'package:frontend/components/landmarks_dialog.dart';
import 'package:frontend/screens/signin.dart';
import 'package:frontend/screens/template.dart';
import 'package:frontend/services/procedures.dart';
import 'package:intl/intl.dart';

class MyPatientsScreen extends StatefulWidget {
  const MyPatientsScreen({Key? key}) : super(key: key);

  @override
  _MyPatientsScreenState createState() => _MyPatientsScreenState();
}

class _MyPatientsScreenState extends State<MyPatientsScreen> {
  CustomDataSource _dataTableSource = CustomDataSource();

  /* dropDownValue must be initialized with null to display the hint text */

  @override
  Widget build(BuildContext context) {
    _dataTableSource.setContext(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Expanded(
          flex: 1,
          child: Row(
            children: [
              SizedBox(
                width: MediaQuery.of(context).size.width / 30,
              ),
              ElevatedButton(
                  style: ButtonStyle(
                      backgroundColor:
                          MaterialStateProperty.all<Color>(Color(0xFFD4DBFF))),
                  onPressed: () {
                    showDialog<String>(
                        context: context,
                        builder: (BuildContext context) => AddPatientDialog());
                  },
                  child: Text(
                    "Add Patient",
                    style: TextStyle(color: Theme.of(context).accentColor),
                  )),
              SizedBox(
                width: MediaQuery.of(context).size.width / 30,
              ),
              ElevatedButton(
                onPressed: () {
                  generatePatientsPDF();
                },
                child: Text("Download PDF",
                    style: TextStyle(color: Theme.of(context).accentColor)),
                style: ButtonStyle(
                    backgroundColor:
                        MaterialStateProperty.all<Color>(Color(0xFFD4DBFF))),
              ),
            ],
          ),
        ),
        Expanded(
          flex: 5,
          child: SingleChildScrollView(
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(200),
              ),
              child: PaginatedDataTable(
                showFirstLastButtons: true,
                dataRowHeight: MediaQuery.of(context).size.height / 10,
                header: Text("My Patients"),
                source: _dataTableSource,
                columns: [
                  DataColumn(label: Text('Name')),
                  DataColumn(label: Text('Age')),
                  DataColumn(label: Text('Status')),
                  DataColumn(label: Text('Actions')),
                ],
                rowsPerPage: 4,
                // actions: [
                //   IconButton(onPressed: () {}, icon: Icon())
                // ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class CustomDataSource extends DataTableSource {
  BuildContext? context;
  CustomDataSource({this.context});

  final List<Map<String, dynamic>> _data = List.generate(200,
      (index) => {"name": index, "age": "${index + 1}", "status": "Pending"});

  @override
  // TODO: implement isRowCountApproximate
  bool get isRowCountApproximate => false;
  @override
  // TODO: implement rowCount
  int get rowCount => _data.length;

  @override
  // TODO: implement selectedRowCount
  int get selectedRowCount => 0;

  setContext(BuildContext context) {
    this.context = context;
  }

  @override
  DataRow? getRow(int index) {
    return DataRow(cells: [
      DataCell(Text(_data[index]['name'].toString())),
      DataCell(Text(_data[index]["age"].toString())),
      DataCell(Text(_data[index]["status"].toString())),
      DataCell(Row(
        children: [
          Column(
            children: [
              IconButton(
                  color: Colors.grey,
                  onPressed: () {
                    showDialog<String>(
                        context: context!,
                        builder: (BuildContext context) => LandmarksDialog());
                  },
                  icon: Icon(Icons.find_in_page_outlined)),
              Text(
                "View Landmarks",
                style: TextStyle(fontSize: 10),
              )
            ],
          ),
          SizedBox(
            width: 12,
          ),
          Column(
            children: [
              IconButton(
                  color: Colors.grey,
                  onPressed: () async {
                    generateLandmarksPDF(
                        cephImageBytes:
                            (await rootBundle.load('assets/images/ceph.jpg'))
                                .buffer
                                .asUint8List(),
                        landmarks: {});
                  },
                  icon: Icon(Icons.download)),
              Text(
                "Download",
                style: TextStyle(fontSize: 10),
              )
            ],
          ),
        ],
      ))
    ]);
  }
}
