import 'package:flutter/material.dart';
import 'package:frontend/components/classification_table_dialog.dart';
import 'package:frontend/services/ceph_procedures.dart';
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
  ScrollController _scrollController = ScrollController();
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

    // setState(() {
    //   this.diagnosis = generateDiagnosis(widget.measurements);
    // });
    // generateDiagnosis();
    // st.getImage().then((value) {
    //   setState(() {
    //     _url = value;
    //   });
    // });
    this.diagnosis = generateDiagnosis(widget.measurements);
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(32.0))),
      child: Container(
        height: MediaQuery.of(context).size.height * 0.75,
        width: MediaQuery.of(context).size.width * 2 / 4,
        child: LayoutBuilder(builder: (context, constraints) {
          return Column(
            children: [
              Padding(
                padding: const EdgeInsets.only(top: 8, right: 8),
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
              Expanded(
                flex: 1,
                child: Center(
                  child: Text(
                    "Ceph Diagnosis",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
                  ),
                ),
              ),
              Expanded(
                flex: 10,
                child: Scrollbar(
                  controller: _scrollController,
                  isAlwaysShown: true,
                  trackVisibility: true,
                  child: SingleChildScrollView(
                    controller: _scrollController,
                    child: Wrap(
                      alignment: WrapAlignment.center,
                      children: [
                        DataTable(
                          columns: const <DataColumn>[
                            DataColumn(
                              label: Text(
                                'Measurement',
                                style: TextStyle(fontWeight: FontWeight.bold),
                              ),
                            ),
                            DataColumn(
                              label: Text(
                                'Value',
                                style: TextStyle(fontWeight: FontWeight.bold),
                              ),
                            ),
                            DataColumn(
                              label: Text(
                                'Diagnosis',
                                style: TextStyle(fontWeight: FontWeight.bold),
                              ),
                            ),
                          ],
                          rows: <DataRow>[
                            for (MapEntry<String, List> entry
                                in this.diagnosis.entries)
                              DataRow(
                                cells: <DataCell>[
                                  DataCell(Text(entry.key)),
                                  DataCell(
                                      Text(entry.value[0].toStringAsFixed(2))),
                                  DataCell(Text(entry.value[1])),
                                ],
                              ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 16),
                child: Wrap(
                  spacing: MediaQuery.of(context).size.width / 20,
                  runSpacing: 24,
                  children: [
                    ElevatedButton(
                        onPressed: () {
                          showDialog<String>(
                              context: context,
                              builder: (BuildContext context) =>
                                  ClassificationTableDialog());
                        },
                        child: Text("View Classification Table")),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(16),
                child: SelectableText(
                    'Reference: ISBI 2015 cephalometric challenge'),
              )
            ],
          );
        }),
      ),
    );
  }
}
