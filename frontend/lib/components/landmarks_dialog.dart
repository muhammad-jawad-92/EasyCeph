import 'package:flutter/material.dart';
import 'package:frontend/services/procedures.dart';

class LandmarksDialog extends StatefulWidget {
  const LandmarksDialog({Key? key}) : super(key: key);

  @override
  _LandmarksDialogState createState() => _LandmarksDialogState();
}

class _LandmarksDialogState extends State<LandmarksDialog> {
  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(32.0))),
      child: Container(
        height: MediaQuery.of(context).size.height * 0.75,
        width: MediaQuery.of(context).size.width * 2 / 3,
        child: LayoutBuilder(builder: (context, constraints) {
          return Column(
            children: [
              Expanded(
                flex: 1,
                child: Center(
                  child: Text(
                    "Ceph Landmarks",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
                  ),
                ),
              ),
              Expanded(
                flex: 10,
                child: SingleChildScrollView(
                  //primary: true,
                  child: Wrap(
                    alignment: WrapAlignment.center,
                    //runAlignment: WrapAlignment.center,
                    //crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      Padding(
                        padding: const EdgeInsets.fromLTRB(24, 0, 0, 24),
                        child: Image.asset(
                          'assets/images/ceph.jpg',
                          // height: 400,
                          width: isMobileSize(context) || isTabletSize(context)
                              ? constraints.maxWidth
                              : constraints.maxWidth * 0.5,
                          height: constraints.maxHeight * 0.8,
                        ),
                      ),
                      DataTable(
                        columns: const <DataColumn>[
                          DataColumn(
                            label: Text(
                              'No',
                              style: TextStyle(fontStyle: FontStyle.italic),
                            ),
                          ),
                          DataColumn(
                            label: Text(
                              'Name',
                              style: TextStyle(fontStyle: FontStyle.italic),
                            ),
                          ),
                          DataColumn(
                            label: Text(
                              'Coordinates',
                              style: TextStyle(fontStyle: FontStyle.italic),
                            ),
                          ),
                        ],
                        rows: const <DataRow>[
                          DataRow(
                            cells: <DataCell>[
                              DataCell(Text('1')),
                              DataCell(Text('Sella Turcica')),
                              DataCell(Text('19, 25')),
                            ],
                          ),
                          DataRow(
                            cells: <DataCell>[
                              DataCell(Text('2')),
                              DataCell(Text('Naison')),
                              DataCell(Text('200, 500')),
                            ],
                          ),
                          DataRow(
                            cells: <DataCell>[
                              DataCell(Text('3')),
                              DataCell(Text('Orbitale')),
                              DataCell(Text('230, 270')),
                            ],
                          ),
                          DataRow(
                            cells: <DataCell>[
                              DataCell(Text('William')),
                              DataCell(Text('27')),
                              DataCell(Text('Associate Professor')),
                            ],
                          ),
                          DataRow(
                            cells: <DataCell>[
                              DataCell(Text('William')),
                              DataCell(Text('27')),
                              DataCell(Text('Associate Professor')),
                            ],
                          ),
                          DataRow(
                            cells: <DataCell>[
                              DataCell(Text('William')),
                              DataCell(Text('27')),
                              DataCell(Text('Associate Professor')),
                            ],
                          ),
                          DataRow(
                            cells: <DataCell>[
                              DataCell(Text('William')),
                              DataCell(Text('27')),
                              DataCell(Text('Associate Professor')),
                            ],
                          ),
                          DataRow(
                            cells: <DataCell>[
                              DataCell(Text('William')),
                              DataCell(Text('27')),
                              DataCell(Text('Associate Professor')),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 16),
                child: Wrap(
                  // mainAxisAlignment: MainAxisAlignment.center,
                  // mainAxisSize: MainAxisSize.min,
                  children: [
                    ElevatedButton(
                        onPressed: () {}, child: Text("Download PDF")),
                    SizedBox(
                      width: MediaQuery.of(context).size.width / 20,
                    ),
                    ElevatedButton(onPressed: () {}, child: Text("Save")),
                  ],
                ),
              )
            ],
          );
        }),
      ),
    );
  }
}
