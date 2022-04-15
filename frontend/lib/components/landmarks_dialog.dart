import 'package:flutter/material.dart';
import 'package:frontend/services/procedures.dart';
import 'package:frontend/services/storage_service.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:http/http.dart';

class LandmarksDialog extends StatefulWidget {
  Map selectedPatient;
  LandmarksDialog({Key? key, required this.selectedPatient}) : super(key: key);

  @override
  _LandmarksDialogState createState() => _LandmarksDialogState();
}

class _LandmarksDialogState extends State<LandmarksDialog> {
  Storage st = Storage();
  String _url = "";

  late Map<String, List> landmarks = {
    '1': ['Sella turcica', Offset(0, 0)],
    '2': ['Naison,', Offset(0, 0)],
    '3': ['Orbitale', Offset(0, 0)],
    '4': ['Porion', Offset(0, 0)],
    '5': ['Subspinale', Offset(0, 0)],
    '6': ['Supramentale', Offset(0, 0)],
    '7': ['Pogonion', Offset(0, 0)],
    '8': ['Menton', Offset(0, 0)],
    '9': ['Gnathion', Offset(0, 0)],
    '10': ['Gonion', Offset(0, 0)],
    '11': ['Lower incisal incision', Offset(0, 0)],
    '12': ['Upper incisal incision', Offset(0, 0)],
    '13': ['Upper lip', Offset(0, 0)],
    '14': ['Lower lip', Offset(0, 0)],
    '15': ['Subnasale', Offset(0, 0)],
    '16': ['Soft tissue pogonion', Offset(0, 0)],
    '17': ['Posterior nasal spine', Offset(0, 0)],
    '18': ['Anterior nasal spine', Offset(0, 0)],
    '19': ['Articulate', Offset(0, 0)],
  };

  late Map<String, List<dynamic>> measurements = {
    'ANB': ['Angle ANB', 0],
    'SNB': ['Angle SNB', 0],
    'SNA': ['Angle SNA', 0],
    'ODI': ['Overbite Depth Indicator', 0],
    'APDI': ['AnteroPosterior Dysplasia Indicator', 0],
    'FHI': ['Ratio of Posterior and Anterior Face Height', 0],
    'FMA': ['Angle between lines (1, 2) and (10, 9)', 0],
  };

  populateLandmarksMeasurements() {
    if (widget.selectedPatient['cephLandmarks'] == null) return;

    List landmarksMeasurementsList = widget.selectedPatient['cephLandmarks'];

    for (int i = 1; i <= 19; i++) {
      double x = landmarksMeasurementsList[(i - 1) * 2];
      double y = landmarksMeasurementsList[(i - 1) * 2 + 1];
      landmarks['$i']?.removeLast();
      landmarks['$i']?.add(Offset(x, y));
    }

    measurements['ANB']?[1] = landmarksMeasurementsList[38];
    measurements['SNB']?[1] = landmarksMeasurementsList[39];
    measurements['SNA']?[1] = landmarksMeasurementsList[40];
    measurements['ODI']?[1] = landmarksMeasurementsList[41];
    measurements['APDI']?[1] = landmarksMeasurementsList[42];
    measurements['FHI']?[1] = landmarksMeasurementsList[43];
    measurements['FMA']?[1] = landmarksMeasurementsList[44];
  }

  @override
  void initState() {
    // TODO: implement initState
    // TODO: called get patient objectc API
    super.initState();
    populateLandmarksMeasurements();
    // st.getImage().then((value) {
    //   setState(() {
    //     _url = value;
    //   });
    // });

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
                              'Value',
                              style: TextStyle(fontStyle: FontStyle.italic),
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
