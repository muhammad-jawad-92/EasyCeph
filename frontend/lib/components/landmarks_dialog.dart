import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:frontend/components/diagnosis_dialog.dart';
import 'package:frontend/services/ceph_procedures.dart';
import 'package:frontend/services/procedures.dart';
import 'package:frontend/services/storage_service.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:http/http.dart';
import 'package:http/http.dart' as http;

class LandmarksDialog extends StatefulWidget {
  Map selectedPatient;
  LandmarksDialog({Key? key, required this.selectedPatient}) : super(key: key);

  @override
  _LandmarksDialogState createState() => _LandmarksDialogState();
}

class _LandmarksDialogState extends State<LandmarksDialog> {
  Storage st = Storage();
  String _url = "";

  late Map<String, List> landmarks;
  late Map<String, List> measurements;
  bool _isLoadingCephReport = false;
  ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    // TODO: implement initState
    // TODO: called get patient objectc API
    super.initState();

/* The below method is used to convert the firebase
                            ceph data into maps*/
    List tempPopulateLandmarksMeasurements =
        populateLandmarksMeasurements(widget.selectedPatient);
    landmarks = tempPopulateLandmarksMeasurements[0];
    measurements = tempPopulateLandmarksMeasurements[1];

    print('landmarks patient ${widget.selectedPatient}');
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
                    "Ceph Landmarks",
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
                        Padding(
                          padding: const EdgeInsets.fromLTRB(24, 0, 0, 24),
                          child: CachedNetworkImage(
                            imageUrl: widget.selectedPatient['imgUrl'] ?? "",
                            placeholder: (context, url) =>
                                Center(child: CircularProgressIndicator()),
                            errorWidget: (context, url, error) =>
                                Icon(Icons.error),
                            fit: BoxFit.fill,
                          ),
                        ),
                        DataTable(
                          columns: const <DataColumn>[
                            DataColumn(
                              label: Text(
                                'Code',
                                style: TextStyle(fontWeight: FontWeight.bold),
                              ),
                            ),
                            DataColumn(
                              label: Text(
                                'Name',
                                style: TextStyle(fontWeight: FontWeight.bold),
                              ),
                            ),
                            DataColumn(
                              label: Text(
                                'Value',
                                style: TextStyle(fontWeight: FontWeight.bold),
                              ),
                            ),
                          ],
                          rows: <DataRow>[
                            for (MapEntry<String, List> entry
                                in landmarks.entries)
                              DataRow(
                                cells: <DataCell>[
                                  DataCell(Text(entry.key)),
                                  DataCell(Text(entry.value[0])),
                                  DataCell(Text(
                                      '(${entry.value[1].dx.round()}, ${entry.value[1].dy.round()})')),
                                ],
                              ),
                            for (MapEntry<String, List<dynamic>> entry
                                in this.measurements.entries)
                              DataRow(
                                cells: <DataCell>[
                                  DataCell(Text(entry.key)),
                                  DataCell(Text(entry.value[0])),
                                  DataCell(
                                      Text(entry.value[1].toStringAsFixed(2))),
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
                  //mainAxisAlignment: MainAxisAlignment.center,
                  // mainAxisSize: MainAxisSize.min,
                  spacing: MediaQuery.of(context).size.width / 20,
                  runSpacing: 24,
                  children: [
                    ElevatedButton(
                        onPressed: () {
                          showDialog<String>(
                              context: context,
                              builder: (BuildContext context) =>
                                  DiagnosisDialog(
                                    measurements: this.measurements,
                                  ));
                        },
                        child: Text("View Diagnosis")),
                    // SizedBox(
                    //   width: 24,
                    // ),
                    this._isLoadingCephReport
                        ? Center(
                            child: CircularProgressIndicator(),
                          )
                        : ElevatedButton(
                            onPressed: () async {
                              print('Check diag');
                              print(generateDiagnosis(measurements));
                              setState(() {
                                this._isLoadingCephReport = true;
                              });
                              generateLandmarksPDF(
                                  cephImageBytes: (await http.get(
                                    Uri.parse(widget.selectedPatient['imgUrl']),
                                  ))
                                      .bodyBytes,
                                  landmarks: this.landmarks,
                                  measurements: this.measurements,
                                  diagnosis: generateDiagnosis(measurements),
                                  patient: widget.selectedPatient);
                              setState(() {
                                this._isLoadingCephReport = false;
                              });
                              // ScaffoldMessenger.of(context!).showSnackBar(
                              //   SnackBar(content: Text('Report generated')),
                              // );
                            },
                            child: Text("Download PDF")),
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
