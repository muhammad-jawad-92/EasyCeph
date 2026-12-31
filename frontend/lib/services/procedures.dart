import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'dart:typed_data';
import 'dart:html' as html;
import 'dart:math' as math;

void generateLandmarksPDF(
    {required Uint8List cephImageBytes,
    required Map<String, List> landmarks,
    required Map<String, List<dynamic>> measurements,
    required Map<String, List<dynamic>> diagnosis,
    required Map patient}) async {
  print(1);
  final pdf = pw.Document();

  final logoImage = pw.MemoryImage(
    (await rootBundle.load('assets/images/logo.png')).buffer.asUint8List(),
  );

  final ceph_classification_table = pw.MemoryImage(
    (await rootBundle.load('assets/images/ceph-classification-table.jpg'))
        .buffer
        .asUint8List(),
  );

  // final cephImage = pw.MemoryImage(
  //   (await rootBundle.load('assets/images/ceph.jpg')).buffer.asUint8List(),
  // );

  final cephImage = pw.MemoryImage(cephImageBytes);

  pdf.addPage(pw.Page(
      pageFormat: PdfPageFormat.a4,
      build: (pw.Context context) {
        return pw.Column(children: [
          pw.Expanded(
            flex: 1,
            child: pw.Row(children: [
              pw.Expanded(
                flex: 2,
                child: pw.Image(logoImage),
              ),
              pw.Expanded(
                  flex: 5,
                  child: pw.Align(
                    alignment: pw.Alignment.centerRight,
                    child: pw.Text("Cephalometric Analysis Report",
                        style: pw.TextStyle(
                          fontSize: 24,
                        )),
                  )),
            ]),
          ),
          pw.Expanded(
            flex: 10,
            child: pw.Column(
                mainAxisAlignment: pw.MainAxisAlignment.start,
                crossAxisAlignment: pw.CrossAxisAlignment.stretch,
                children: [
                  pw.Table(
                    children: [
                      pw.TableRow(children: [
                        pw.Text(
                          '\n\nPatient Name\n\n\n',
                          style: pw.TextStyle(fontSize: 20),
                        ),
                        pw.Text('\n\n${patient['name']}',
                            style: pw.TextStyle(fontSize: 20))
                      ]),
                      // pw.TableRow(children: [
                      //   pw.Text(
                      //     ' ',
                      //     style: pw.TextStyle(fontSize: 20),
                      //   ),
                      //   pw.Text('', style: pw.TextStyle(fontSize: 20))
                      // ]),
                      pw.TableRow(children: [
                        pw.Text(
                          'Patient ID\n\n\n',
                          style: pw.TextStyle(fontSize: 20),
                        ),
                        pw.Text(patient['id'],
                            style: pw.TextStyle(fontSize: 20))
                      ]),
                      pw.TableRow(children: [
                        pw.Text(
                          'Patient Age\n\n\n',
                          style: pw.TextStyle(fontSize: 20),
                        ),
                        pw.Text(patient['age'].toString(),
                            style: pw.TextStyle(fontSize: 20))
                      ]),
                      pw.TableRow(children: [
                        pw.Text(
                          'Patient Gender\n\n\n',
                          style: pw.TextStyle(fontSize: 20),
                        ),
                        pw.Text(patient['gender'],
                            style: pw.TextStyle(fontSize: 20))
                      ]),
                    ],
                  )
                ]),
          ),
        ]);
      }));

  pdf.addPage(pw.Page(
      pageFormat: PdfPageFormat.a4,
      build: (pw.Context context) {
        return pw.Column(children: [
          pw.Expanded(
            flex: 1,
            child: pw.Row(children: [
              pw.Expanded(
                flex: 2,
                child: pw.Image(logoImage),
              ),
              pw.Expanded(
                  flex: 5,
                  child: pw.Align(
                    alignment: pw.Alignment.centerRight,
                    child: pw.Text("Cephalometric X-Ray",
                        style: pw.TextStyle(
                          fontSize: 18,
                        )),
                  )),
            ]),
          ),
          pw.Expanded(
            flex: 10,
            child: pw.Row(
                crossAxisAlignment: pw.CrossAxisAlignment.start,
                children: [
                  pw.Image(cephImage),
                ]),
          ),
        ]);
      }));

  pdf.addPage(pw.Page(
      pageFormat: PdfPageFormat.a4,
      build: (pw.Context context) {
        return pw.Column(children: [
          pw.Expanded(
            flex: 1,
            child: pw.Row(children: [
              pw.Expanded(
                flex: 2,
                child: pw.Image(logoImage),
              ),
              pw.Expanded(
                  flex: 5,
                  child: pw.Align(
                    alignment: pw.Alignment.centerRight,
                    child: pw.Text("Landmarks",
                        style: pw.TextStyle(
                          fontSize: 18,
                        )),
                  )),
            ]),
          ),
          pw.Expanded(
            flex: 10,
            child: pw.Row(
                crossAxisAlignment: pw.CrossAxisAlignment.start,
                children: [
                  pw.Expanded(
                    flex: 1,
                    child: pw.Expanded(
                      flex: 1,
                      child: pw.Table.fromTextArray(data: [
                        ['Code', 'Name', 'Value'],
                        for (MapEntry<String, List> entry in landmarks.entries)
                          [
                            entry.key,
                            entry.value[0],
                            '(${entry.value[1].dx.round()}, ${entry.value[1].dy.round()})'
                          ],
                      ]),
                    ),
                  ),
                ]),
          ),
        ]);
      }));

  pdf.addPage(pw.Page(
      pageFormat: PdfPageFormat.a4,
      build: (pw.Context context) {
        return pw.Column(children: [
          pw.Expanded(
            flex: 1,
            child: pw.Row(children: [
              pw.Expanded(
                flex: 2,
                child: pw.Image(logoImage),
              ),
              pw.Expanded(
                  flex: 5,
                  child: pw.Align(
                    alignment: pw.Alignment.centerRight,
                    child: pw.Text("Measurements",
                        style: pw.TextStyle(
                          fontSize: 18,
                        )),
                  )),
            ]),
          ),
          pw.Expanded(
            flex: 10,
            child: pw.Row(
                crossAxisAlignment: pw.CrossAxisAlignment.start,
                children: [
                  pw.Expanded(
                    flex: 1,
                    child: pw.Table.fromTextArray(data: [
                      ['Code', 'Name', 'Value'],
                      for (MapEntry<String, List> entry in measurements.entries)
                        [
                          entry.key,
                          entry.value[0],
                          '${entry.value[1].toStringAsFixed(2)}'
                        ]
                    ]),
                  ),
                ]),
          ),
        ]);
      }));
  print('This is pdf' + diagnosis.toString());
  pdf.addPage(pw.Page(
      pageFormat: PdfPageFormat.a4,
      build: (pw.Context context) {
        return pw.Column(children: [
          pw.Expanded(
            flex: 1,
            child: pw.Row(children: [
              pw.Expanded(
                flex: 2,
                child: pw.Image(logoImage),
              ),
              pw.Expanded(
                  flex: 5,
                  child: pw.Align(
                    alignment: pw.Alignment.centerRight,
                    child: pw.Text("Diagnosis",
                        style: pw.TextStyle(
                          fontSize: 18,
                        )),
                  )),
            ]),
          ),
          pw.Expanded(
            flex: 10,
            child: pw.Column(
                crossAxisAlignment: pw.CrossAxisAlignment.start,
                children: [
                  pw.Expanded(
                    flex: 1,
                    child: pw.Table.fromTextArray(
                        tableWidth: pw.TableWidth
                            .max, //Needed since the column headers are long
                        data: [
                          ['Measurements', 'Values', 'Diagnosis'],
                          for (MapEntry<String, List> entry
                              in diagnosis.entries)
                            [
                              entry.key,
                              entry.value[0].toStringAsFixed(2),
                              '${entry.value[1]}'
                            ]
                        ]),
                  ),
                  pw.SizedBox(height: 50),
                  pw.Image(ceph_classification_table, fit: pw.BoxFit.contain),
                  pw.Text(
                      "*Skeletal class II can either be associated with maxillary protrusion, mandibular retrusions or the combination of the two."),
                  pw.Text(
                      '*Skeletal class III can either be associated with maxillary retrusions, mandibular protrusion or the combination of the two.'),
                  pw.Text(
                      '\nReference: ISBI 2015 cephalometric challenge'),
                ]),
          ),
        ]);
      }));

  print(2);
  Uint8List pdfInBytes = await pdf.save();
  final blob = html.Blob([pdfInBytes], 'application/pdf');
  final url = html.Url.createObjectUrlFromBlob(blob);
  var anchor = html.document.createElement('a') as html.AnchorElement
    ..href = url
    ..style.display = 'none'
    ..download = 'Patient_Report_${patient['id']}.pdf';
  html.document.body?.children.add(anchor);
  anchor.click();
}
/* The function is used to convert the firebase
                            ceph data into maps*/

List populateLandmarksMeasurements(Map selectedPatient) {
  Map<String, List> landmarks = {
    '1': ['Sella turcica', Offset(0, 0)],
    '2': ['Naison', Offset(0, 0)],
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

  Map<String, List<dynamic>> measurements = {
    'ANB': ['Angle ANB', 0],
    'SNB': ['Angle SNB', 0],
    'SNA': ['Angle SNA', 0],
    'ODI': ['Overbite Depth Indicator', 0],
    'APDI': ['AnteroPosterior Dysplasia Indicator', 0],
    'FHI': ['Ratio of Posterior and Anterior Face Height', 0],
    'FMA': ['Angle between lines (1, 2) and (10, 9)', 0],
  };

  if (selectedPatient['cephLandmarks'] == null)
    return [landmarks, measurements];

  List landmarksMeasurementsList = selectedPatient['cephLandmarks'];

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

  return [landmarks, measurements];
}

generatePatientsPDF(List patients) async {
  final pdf = pw.Document();

  final logoImage = pw.MemoryImage(
    (await rootBundle.load('assets/images/logo.png')).buffer.asUint8List(),
  );

  pdf.addPage(pw.MultiPage(
      header: (pw.Context context) {
        //discover first page of this MultiPage here ???
        return pw.Column(
          children: [
            pw.Row(
              children: [
                pw.Expanded(
                  flex: 2,
                  child: pw.Image(logoImage),
                ),
                pw.Expanded(
                    flex: 5,
                    child: pw.Align(
                      alignment: pw.Alignment.centerRight,
                      child: pw.Text("Patients List",
                          style: pw.TextStyle(
                            fontSize: 24,
                          )),
                    )),
              ],
            ),
            pw.SizedBox(height: 25)
          ],
        );
      },
      pageFormat: PdfPageFormat.a4,
      build: (pw.Context context) {
        return <pw.Widget>[
          pw.Table.fromTextArray(data: [
            ['Name', 'Age', 'Status', 'ID'],
            for (Map patient in patients)
              [
                patient['name'],
                patient['age'],
                patient['status'],
                patient['id']
              ],
          ]),
        ];
      }));

  Uint8List pdfInBytes = await pdf.save();
  final blob = html.Blob([pdfInBytes], 'application/pdf');
  final url = html.Url.createObjectUrlFromBlob(blob);
  var anchor = html.document.createElement('a') as html.AnchorElement
    ..href = url
    ..style.display = 'none'
    ..download = 'Patients_List.pdf';
  html.document.body?.children.add(anchor);
  anchor.click();
}

double scrHeight(BuildContext context) {
  return MediaQuery.of(context).size.height;
}

double scrWidth(BuildContext context) {
  return MediaQuery.of(context).size.width;
}

bool isMobileSize(BuildContext context) =>
    MediaQuery.of(context).size.width < 650;

bool isTabletSize(BuildContext context) =>
    MediaQuery.of(context).size.width < 900 &&
    MediaQuery.of(context).size.width >= 650;

bool isDesktopSize(BuildContext context) =>
    MediaQuery.of(context).size.width >= 900;

//Advanced Annotations

double getDotProduct(Offset vec1, Offset vec2) {
  return vec1.dx * vec2.dx + vec1.dy * vec2.dy;
}

double vecMagnitude(Offset vec1) {
  return math.sqrt(math.pow(vec1.dx, 2) + math.pow(vec1.dy, 2));
}

double getAngleBetweenThreePoints(Offset a, Offset b, Offset c) {
  Offset vec1 = Offset(a.dx - b.dx, a.dy - b.dy);
  Offset vec2 = Offset(c.dx - b.dx, c.dy - b.dy);

  //.abs() keeps the dot product positive and ensures that only  < 90 angles
  //are calculated every time
  double dotProduct = getDotProduct(vec1, vec2).abs();

  return math.acos(dotProduct / (vecMagnitude(vec1) * vecMagnitude(vec2))) *
      (180 / math.pi);

  return 0;
}

Offset directionVec(Offset a, Offset b) {
  return Offset(a.dx - b.dx, a.dy - b.dy);
}

double getAngleBetweenTwoVectors(Offset a, Offset b, Offset c, Offset d) {
  Offset vec1 = directionVec(a, b);
  Offset vec2 = directionVec(c, d);

  //.abs() keeps the dot product positive and ensures that only  < 90 angles
  //are calculated every time
  double dotProduct = getDotProduct(vec1, vec2).abs();

  print(dotProduct.abs());

  return math.acos(dotProduct / (vecMagnitude(vec1) * vecMagnitude(vec2))) *
      (180 / math.pi);
}

double vecGradient(Offset vec1) {
  /*To get the common gradient, multiply the calculated gradient with -1
  The calculated gradient is not appropriate since
  its origin is at the top right corner
  */
  return (vec1.dy / vec1.dx) * -1;
}

showLoaderDialog(BuildContext context, {String text = 'Loading...'}) {
  AlertDialog alert = AlertDialog(
    content: new Row(
      children: [
        CircularProgressIndicator(),
        Container(margin: EdgeInsets.only(left: 7), child: Text(text)),
      ],
    ),
  );
  showDialog(
    barrierDismissible: false,
    context: context,
    builder: (BuildContext context) {
      return alert;
    },
  );
}
