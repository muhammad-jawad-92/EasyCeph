import 'package:flutter/material.dart';
import 'package:frontend/components/add_patient_dialog.dart';
import 'package:frontend/components/landmarks_dialog.dart';
import 'package:frontend/repository/patient_reposotory.dart';
import 'package:frontend/services/ceph_procedures.dart';
import 'package:frontend/services/database.dart';
import 'package:frontend/services/procedures.dart';
import 'package:http/http.dart' as http;

class MyPatientsScreen extends StatefulWidget {
  const MyPatientsScreen({Key? key}) : super(key: key);

  @override
  _MyPatientsScreenState createState() => _MyPatientsScreenState();
}

class _MyPatientsScreenState extends State<MyPatientsScreen> {
  DatabaseService db = new DatabaseService();
  final PatientRepository repository = PatientRepository();

  Future<List>? fetchPatientsFuture;
  bool enabledDownloadPatientsList = false;
  List patients = [];
  ScrollController _scrollController = ScrollController();
  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    this.fetchPatientsFuture = db.fetchPatientsAssignedToDoctor();
    // print(repository.getStream());

    db.getMonthlyPatientCount().then((value) {
      // String data = jsonDecode(value.toString());
      // print(value);
    });

    // db.updatePatientById(
    //     "demo-id",
    //     "https://example.invalid",
    //     "In Progress",
    //     [30.9, 78.0, 89]).then((value) {
    //   print(value);
    // });
  }

  /* dropDownValue must be initialized with null to display the hint text */

  void refreshPatientsListCallback() {
    setState(() {
      fetchPatientsFuture = db.fetchPatientsAssignedToDoctor();
    });
  }

  @override
  Widget build(BuildContext context) {
    // _dataTableSource.setContext(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 0, 16),
          child: Wrap(
            //runAlignment: WrapAlignment.center,
            runSpacing: 16,
            children: [
              // SizedBox(
              //   width: MediaQuery.of(context).size.width / 30,
              // ),
              ElevatedButton(
                  onPressed: () {
                    showDialog<String>(
                        context: context,
                        builder: (BuildContext context) => AddPatientDialog(
                              refreshPatientsListCallback,
                            ));
                  },
                  child: Text(
                    "Add Patient",
                  )),
              SizedBox(
                width: MediaQuery.of(context).size.width / 30,
              ),
              ElevatedButton(
                onPressed: enabledDownloadPatientsList
                    ? () {
                        showLoaderDialog(context,
                            text: "Generating patients list...");
                        generatePatientsPDF(this.patients);
                        // ScaffoldMessenger.of(context).showSnackBar(
                        //   SnackBar(content: Text('Report generated')),
                        // );

                        Navigator.of(context).pop();
                      }
                    : null,
                child: Text(
                  "Download Patients List",
                ),
              ),
            ],
          ),
        ),
        Expanded(
          flex: 5,
          child: Scrollbar(
            controller: _scrollController,
            isAlwaysShown: true,
            trackVisibility: true,
            child: SingleChildScrollView(
              controller: _scrollController,
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Container(
                  decoration: BoxDecoration(
                      border: Border.all(color: Colors.grey[500]!),
                      borderRadius: BorderRadius.all(Radius.circular(16.0))),
                  child: Theme(
                      data: Theme.of(context).copyWith(
                          dividerColor: Colors.grey[500],
                          cardTheme: CardTheme(
                              elevation: 6,
                              margin: EdgeInsets.zero,
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.all(
                                      Radius.circular(16.0))))),
                      child: FutureBuilder<dynamic>(
                        future: this.fetchPatientsFuture,
                        builder: (BuildContext context,
                            AsyncSnapshot<dynamic> snapshot) {
                          if (snapshot.hasError) {
                            return Text('Error: ${snapshot.error}');
                          }
                          if (snapshot.connectionState ==
                              ConnectionState.waiting) {
                            return Center(child: CircularProgressIndicator());
                          }

                          // db.fetchPatientsAssignedToDoctor().then((value) {
                          //   this._patients = value;
                          //   //Overwrite empty dataTableSource  with fetched data
                          //   _dataTableSource = CustomDataSource(
                          //       patients: this._patients,
                          //       totalPatients: value.length);
                          //   print('value ${value[0].runtimeType}');
                          //   // print(jsonDecode(jsonEncode(value[0])) as Map);
                          // });
                          if (snapshot.connectionState ==
                              ConnectionState.done) {
                            if (snapshot.data.length == 0) {
                              return Center(
                                child: Text("No Patients Assigned"),
                              );
                            }
                          }

                          CustomDataSource _dataTableSource = CustomDataSource(
                              patients: snapshot.data,
                              totalPatients: snapshot.data.length,
                              context: context,
                              refreshPatientsListCallback:
                                  this.refreshPatientsListCallback);
                          print("goody");

                          WidgetsBinding.instance
                              ?.addPostFrameCallback((_) async {
                            if (!this.enabledDownloadPatientsList &&
                                snapshot.hasData) {
                              setState(() {
                                this.enabledDownloadPatientsList = true;
                              });
                            }
                          });
                          this.patients = snapshot.data;
                          print(snapshot.data);
                          return PaginatedDataTable(
                            columnSpacing: 28,
                            showFirstLastButtons: true,
                            dataRowHeight:
                                MediaQuery.of(context).size.height / 10,
                            header: Text("My Patients"),

                            source: _dataTableSource,
                            columns: [
                              // DataColumn(label: Text('ID')),
                              DataColumn(
                                  label: Text(
                                'Name',
                                style: TextStyle(fontWeight: FontWeight.bold),
                              )),
                              DataColumn(
                                  label: Text(
                                'Age',
                                style: TextStyle(fontWeight: FontWeight.bold),
                              )),
                              DataColumn(
                                  label: Text(
                                'Status',
                                style: TextStyle(fontWeight: FontWeight.bold),
                              )),
                              DataColumn(
                                  label: Text(
                                'Actions',
                                style: TextStyle(fontWeight: FontWeight.bold),
                              )),
                            ],
                            rowsPerPage: 5,
                            // actions: [
                            //   IconButton(onPressed: () {}, icon: Icon())
                            // ],
                          );

                          // final data = snapshot.data?.docs;
                        },
                      )

                      // PaginatedDataTable(
                      //   columnSpacing: 28,
                      //   showFirstLastButtons: true,
                      //   dataRowHeight: MediaQuery.of(context).size.height / 10,
                      //   header: Text("My Patients"),

                      //   source: _dataTableSource,
                      //   columns: [
                      //     DataColumn(label: Text('Name')),
                      //     DataColumn(label: Text('Age')),
                      //     DataColumn(label: Text('Status')),
                      //     DataColumn(label: Text('Actions')),
                      //   ],
                      //   rowsPerPage: 5,
                      //   // actions: [
                      //   //   IconButton(onPressed: () {}, icon: Icon())
                      //   // ],
                      // ),
                      ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  // List<DataRow> _createRows() {
  //   return _patients
  //       .map((book) => DataRow(cells: [
  //             DataCell(Text('#' + book['id'].toString())),
  //             DataCell(Text(book['title'])),
  //             DataCell(Text(book['author']))
  //           ]))
  //       .toList();
  // }
}

class CustomDataSource extends DataTableSource {
  GlobalKey landmarksDialogKey = GlobalKey();
  BuildContext? context;
  List<dynamic> patients;
  int totalPatients;
  Function refreshPatientsListCallback;

  // String? _dropdownValue = "Pending";

  CustomDataSource(
      {this.context,
      required this.patients,
      this.totalPatients = 0,
      required this.refreshPatientsListCallback});

  late final List<Map<String, dynamic>> _data = List.generate(
      this.totalPatients,
      (index) => {
            // "id": this.patients[index]['id'],
            "name": this.patients[index]['name'] ?? '',
            "age": this.patients[index]['age'] ?? '',
            "status": this.patients[index]['status'] ?? '',
          });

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
    return this._data.isNotEmpty
        ? DataRow(cells: [
            // DataCell(Text(_data[index]['id'].toString())),
            DataCell(Text(_data[index]['name'].toString())),
            DataCell(Text(_data[index]["age"].toString())),
            DataCell(
              DropdownButtonFormField<String>(
                decoration: InputDecoration(
                  hintText: 'Status',
                  border: OutlineInputBorder(
                      borderSide: BorderSide.none,
                      borderRadius: BorderRadius.circular(8)),
                  filled: true,
                  fillColor: Colors.grey[200],
                ),
                value: _data[index]["status"].toString(),
                icon: const Icon(Icons.arrow_downward),
                elevation: 16,
                // style: const TextStyle(
                //     color: Colors.deepPurple),
                // underline: Container(
                //   height: 2,
                //   color: Colors.deepPurpleAccent,
                // ),
                onChanged: (String? newValue) async {
                  // setState(() {
                  //   dropdownValue = newValue!;
                  // });
                  DatabaseService db = DatabaseService();
                  showLoaderDialog(this.context!, text: "Updating...");
                  await db.updatePatientStatus(
                      this.patients[index]['id'].toString(), newValue!);

                  Navigator.of(this.context!).pop();
                  refreshPatientsListCallback();
                },
                items: <String>['Pending', 'Ongoing', 'Completed']
                    .map<DropdownMenuItem<String>>((String value) {
                  return DropdownMenuItem<String>(
                    value: value,
                    child: Text(value),
                  );
                }).toList(),
              ),
            ),
            // DataCell(Text(_data[index]["status"].toString())),
            DataCell(Row(
              children: [
                FittedBox(
                  fit: BoxFit.contain,
                  child: Column(
                    children: [
                      IconButton(
                          color: Colors.grey,
                          onPressed: () {
                            if (this.patients[index]['imgUrl'] == null) {
                              ScaffoldMessenger.of(context!).showSnackBar(
                                SnackBar(
                                    content: Text('No landmarks data found')),
                              );
                              return;
                            }

                            showDialog<String>(
                                context: context!,
                                builder: (BuildContext context) =>
                                    LandmarksDialog(
                                      selectedPatient: this.patients[index],
                                    ));
                          },
                          icon: Icon(Icons.find_in_page_outlined)),
                      Text(
                        "View Landmarks",
                        style: TextStyle(fontSize: 10),
                      )
                    ],
                  ),
                ),
                SizedBox(
                  width: 12,
                ),
                FittedBox(
                  fit: BoxFit.contain,
                  child: Column(
                    children: [
                      IconButton(
                          color: Colors.grey,
                          onPressed: () async {
                            if (this.patients[index]['imgUrl'] == null) {
                              ScaffoldMessenger.of(context!).showSnackBar(
                                SnackBar(
                                    content: Text('No landmarks data found')),
                              );
                              return;
                            }

                            showLoaderDialog(this.context!,
                                text: "Generating report...");

                            /* The below method is used to convert the firebase
                            ceph data into maps*/
                            List tempPopulateLandmarksMeasurements =
                                populateLandmarksMeasurements(
                                    this.patients[index]);
                            late Map<String, List> landmarks =
                                tempPopulateLandmarksMeasurements[0];
                            late Map<String, List> measurements =
                                tempPopulateLandmarksMeasurements[1];

                            generateLandmarksPDF(
                                cephImageBytes: (await http.get(
                                  Uri.parse(this.patients[index]['imgUrl']),
                                ))
                                    .bodyBytes,
                                landmarks: landmarks,
                                measurements: measurements,
                                diagnosis: generateDiagnosis(measurements),
                                patient: this.patients[index]);
                            Navigator.of(this.context!).pop();

                            // ScaffoldMessenger.of(context!).showSnackBar(
                            //   SnackBar(content: Text('Report generated')),
                            // );
                          },
                          icon: Icon(Icons.download)),
                      Text(
                        "Download",
                        style: TextStyle(fontSize: 10),
                      )
                    ],
                  ),
                ),
              ],
            ))
          ])
        : DataRow(cells: []);
  }
}
