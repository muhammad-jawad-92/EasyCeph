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
            Expanded(flex: 1, child: Center(child: Text("CEPH Landmarks"))),
            Expanded(
              flex: 10,
              child: Row(
                children: [
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.only(left: 24.0),
                      child: Image.asset(
                        'assets/images/ceph.jpg',
                        fit: BoxFit.contain,
                      ),
                    ),
                  ),
                  Expanded(
                    child: Column(
                      children: [
                        Expanded(
                          flex: 4,
                          child: SingleChildScrollView(
                            child: DataTable(
                              columns: const <DataColumn>[
                                DataColumn(
                                  label: Text(
                                    'Name',
                                    style:
                                        TextStyle(fontStyle: FontStyle.italic),
                                  ),
                                ),
                                DataColumn(
                                  label: Text(
                                    'Age',
                                    style:
                                        TextStyle(fontStyle: FontStyle.italic),
                                  ),
                                ),
                                DataColumn(
                                  label: Text(
                                    'Role',
                                    style:
                                        TextStyle(fontStyle: FontStyle.italic),
                                  ),
                                ),
                              ],
                              rows: const <DataRow>[
                                DataRow(
                                  cells: <DataCell>[
                                    DataCell(Text('Sarah')),
                                    DataCell(Text('19')),
                                    DataCell(Text('Student')),
                                  ],
                                ),
                                DataRow(
                                  cells: <DataCell>[
                                    DataCell(Text('Janine')),
                                    DataCell(Text('43')),
                                    DataCell(Text('Professor')),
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
