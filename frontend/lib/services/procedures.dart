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
    required Map patient}) async {
  print(1);
  final pdf = pw.Document();

  final logoImage = pw.MemoryImage(
    (await rootBundle.load('assets/images/logo.png')).buffer.asUint8List(),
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
  print(2);
  Uint8List pdfInBytes = await pdf.save();
  final blob = html.Blob([pdfInBytes], 'application/pdf');
  final url = html.Url.createObjectUrlFromBlob(blob);
  var anchor = html.document.createElement('a') as html.AnchorElement
    ..href = url
    ..style.display = 'none'
    ..download = 'testpdf.pdf';
  html.document.body?.children.add(anchor);
  anchor.click();
}

generatePatientsPDF() async {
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
            ['Name', 'Age', 'Status'],
          ]),
        ];
      }));

  Uint8List pdfInBytes = await pdf.save();
  final blob = html.Blob([pdfInBytes], 'application/pdf');
  final url = html.Url.createObjectUrlFromBlob(blob);
  var anchor = html.document.createElement('a') as html.AnchorElement
    ..href = url
    ..style.display = 'none'
    ..download = 'testpdf.pdf';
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
