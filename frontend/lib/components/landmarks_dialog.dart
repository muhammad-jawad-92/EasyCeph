import 'package:flutter/material.dart';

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
        height: MediaQuery.of(context).size.height / 1.5,
        width: MediaQuery.of(context).size.width / 1.5,
        child: Column(
          children: [
            Expanded(
                flex: 1,
                child: Center(
                    child: Text(
                  "Ceph Landmarks",
                  style: TextStyle(fontWeight: FontWeight.bold),
                ))),
            Expanded(
              flex: 10,
              child: Row(
                children: [
                  Expanded(
                    flex: 2,
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(24, 0, 0, 24),
                      child: Image.asset(
                        'assets/images/ceph.jpg',
                        fit: BoxFit.contain,
                      ),
                    ),
                  ),
                  Expanded(
                    flex: 3,
                    child: Column(
                      children: [
                        Expanded(
                          flex: 4,
                          child: SingleChildScrollView(
                            child: DataTable(
                              columns: const <DataColumn>[
                                DataColumn(
                                  label: Text(
                                    'No',
                                    style:
                                        TextStyle(fontStyle: FontStyle.italic),
                                  ),
                                ),
                                DataColumn(
                                  label: Text(
                                    'Name',
                                    style:
                                        TextStyle(fontStyle: FontStyle.italic),
                                  ),
                                ),
                                DataColumn(
                                  label: Text(
                                    'Coordinates',
                                    style:
                                        TextStyle(fontStyle: FontStyle.italic),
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
                          ),
                        ),
                        Expanded(
                          flex: 1,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              ElevatedButton(
                                  onPressed: () {},
                                  child: Text("Download PDF")),
                              SizedBox(
                                width: MediaQuery.of(context).size.width / 20,
                              ),
                              ElevatedButton(
                                  onPressed: () {}, child: Text("Save")),
                            ],
                          ),
                        )
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
