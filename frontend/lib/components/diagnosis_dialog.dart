import 'package:flutter/material.dart';
import 'package:frontend/services/procedures.dart';
import 'package:frontend/services/storage_service.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:http/http.dart';

class DiagnosisDialog extends StatefulWidget {
  Map<String, List<dynamic>> measurements;
  DiagnosisDialog({Key? key, required this.measurements}) : super(key: key);

  @override
  _DiagnosisDialogState createState() => _DiagnosisDialogState();
}

class _DiagnosisDialogState extends State<DiagnosisDialog> {
  Storage st = Storage();
  String _url = "";

  late Map<String, List> diagnosis = {
    'ANB': ['Angle ANB', ''],
    'SNB': ['Angle SNB', ''],
    'SNA': ['Angle SNA', ''],
    'ODI': ['Overbite Depth Indicator', ''],
    'APDI': ['AnteroPosterior Dysplasia Indicator', ''],
    'FHI': ['Ratio of Posterior and Anterior Face Height', ''],
    'FMA': ['Angle between lines (1, 2) and (10, 9)', ''],
  };

  @override
  void initState() {
    // TODO: implement initState
    // TODO: called get patient objectc API
    super.initState();
    // generateDiagnosis();
    // st.getImage().then((value) {
    //   setState(() {
    //     _url = value;
    //   });
    // });
  }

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
                  child: Wrap(
                    alignment: WrapAlignment.center,
                    children: [
                      DataTable(
                        columns: const <DataColumn>[
                          DataColumn(
                            label: Text(
                              'Measurement',
                              style: TextStyle(fontStyle: FontStyle.italic),
                            ),
                          ),
                          DataColumn(
                            label: Text(
                              'Diagnosis',
                              style: TextStyle(fontStyle: FontStyle.italic),
                            ),
                          ),
                        ],
                        rows: <DataRow>[
                          for (MapEntry<String, List> entry
                              in this.diagnosis.entries)
                            DataRow(
                              cells: <DataCell>[
                                // DataCell(Text(entry.key)),
                                // DataCell(Text(entry.value)),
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
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  // mainAxisSize: MainAxisSize.min,
                  children: [
                    ElevatedButton(
                        onPressed: () {}, child: Text("Download PDF")),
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
