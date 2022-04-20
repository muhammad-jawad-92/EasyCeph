//import 'dart:io';
import 'dart:convert';
import 'dart:html';
import 'dart:math';
import 'dart:typed_data';
import 'package:dropdown_search/dropdown_search.dart';
import 'package:frontend/components/magnifier/magnifier_core.dart';
import 'package:frontend/services/database.dart';
import 'package:frontend/services/networking.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:frontend/components/custom_appbar.dart';
import 'package:frontend/components/custom_drawer.dart';
import 'package:frontend/components/drag_object.dart';
import 'package:flutter_dropzone/flutter_dropzone.dart';
import 'package:frontend/services/procedures.dart';
import 'package:frontend/services/storage_service.dart';
import 'package:screenshot/screenshot.dart';
// import 'package:image_picker_web/image_picker_web.dart';
import 'package:image_picker/image_picker.dart';

class CephAnalysisScreen extends StatefulWidget {
  CephAnalysisScreen({Key? key}) : super(key: key);

  @override
  _CephAnalysisScreenState createState() => _CephAnalysisScreenState();
}

class _CephAnalysisScreenState extends State<CephAnalysisScreen> {
  late DropzoneViewController controller1;
  bool highlighted1 = false;
  String message1 = "";
  String coord = "";
  late Widget currentScreen =
      CephUploadScreen(changeCephAnalysisScreenCallback);

  void changeCephAnalysisScreenCallback(Widget screen) {
    setState(() {
      this.currentScreen = screen;
    });
  }

  @override
  Widget build(BuildContext context) {
    return currentScreen;
  }

  // @override
  // Widget build(BuildContext context) {
  //   return Stack(
  //     children: [
  //       Image.asset(
  //         'assets/images/ceph.jpg',
  //         key: _imageKey,
  //         fit: BoxFit.contain,
  //       ),
  //       Center(child: Text(coord)),
  //       DragObject(coordCallback),
  //     ],
  //   );
  // }

}

class CephUploadScreen extends StatefulWidget {
  Function changeCephAnalysisScreenCallback;
  CephUploadScreen(this.changeCephAnalysisScreenCallback, {Key? key})
      : super(key: key);

  @override
  _CephUploadScreenState createState() => _CephUploadScreenState();
}

class _CephUploadScreenState extends State<CephUploadScreen> {
  late DropzoneViewController controller1;
  bool highlighted1 = false;
  String message1 = "";
  double _screenWidth = 0;
  double _screenHeight = 0;

  @override
  Widget build(BuildContext context) {
    //This function refreshes the screen to bring back disappeared widgets.
    WidgetsBinding.instance?.addPostFrameCallback((_) {
      if (MediaQuery.of(context).size.width != _screenWidth ||
          MediaQuery.of(context).size.height != _screenHeight) {
        setState(() {
          //widget.drawerRefreshCallback();
          _screenHeight = MediaQuery.of(context).size.height;
          _screenWidth = MediaQuery.of(context).size.width;
        });
      }
    });

    return Padding(
      padding: EdgeInsets.all(MediaQuery.of(context).size.width / 20),
      child: Container(
        child: DottedBorder(
            color: Colors.grey,
            dashPattern: [8, 4],
            strokeWidth: 2,
            child: Container(
              color: highlighted1
                  ? Theme.of(context).colorScheme.primary
                  : Colors.transparent,
              child: Stack(
                children: [
                  DropzoneView(
                    operation: DragOperation.copy,
                    //cursor: CursorType.grab,
                    onCreated: (ctrl) => controller1 = ctrl,
                    onLoaded: () => print('Zone 1 loaded'),
                    onError: (ev) => print('Zone 1 error: $ev'),
                    onHover: () {
                      setState(() => highlighted1 = true);
                      print('Zone 1 hovered');
                    },
                    onLeave: () {
                      setState(() => highlighted1 = false);
                      print('Zone 1 left');
                    },
                    onDrop: (ev) async {
                      print('Zone 1 drop: ${ev.name}');
                      setState(() {
                        message1 = '${ev.name} dropped';
                        highlighted1 = false;
                      });
                      final imageBytes = await controller1.getFileData(ev);
                      //print(bytes.sublist(0, 20));
                      setState(() {
                        widget.changeCephAnalysisScreenCallback(
                            CephPredictScreen(
                                widget.changeCephAnalysisScreenCallback,
                                filename: ev.name,
                                imageBytes: imageBytes));
                      });
                    },
                  ),
                  Center(
                    child: FittedBox(
                      fit: BoxFit.contain,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(message1),
                          Container(
                            // width: 50.0,
                            // height: 50.0,
                            decoration: BoxDecoration(
                                image: DecorationImage(
                              image: AssetImage('assets/images/folder.png'),
                            )),
                          ),
                          Container(
                              width: 150.0,
                              height: 150.0,
                              child: Image.asset('assets/images/folder.png')),
                          Text(
                            'Drag and drop your ceph image here',
                            style: TextStyle(height: 3.5),
                          ),
                          Text('Or'),
                          TextButton(
                            // style: ButtonStyle(
                            //     foregroundColor: MaterialStateProperty.all<Color>(
                            //         Theme.of(context).colorScheme.secondary)),
                            onPressed: () async {
                              FilePickerResult? result =
                                  await FilePicker.platform.pickFiles(
                                allowMultiple: false,
                                type: FileType.custom,
                                allowedExtensions: ['jpg', 'png'],
                              );
                              print("Here is image bytes");
                              var fileName;
                              if (result != null) {
                                var fileBytes = result.files.first.bytes;
                                fileName = result.files.first.name;
                                // print(result.files.single);
                                //Code to upload image to firebase storage
                                // _storage
                                //     .uploadFiles(result.files.single)
                                //     .then((value) => print('File Uploaded!!'))
                                //     .catchError((error) => print(error));
                                print(fileName);
                                // print(String.fromCharCodes(fileBytes!));
                              }
                              Uint8List? imageBytes = result?.files.first.bytes;

                              widget.changeCephAnalysisScreenCallback(
                                  CephPredictScreen(
                                      widget.changeCephAnalysisScreenCallback,
                                      filename: fileName,
                                      imageBytes: imageBytes!));
                            },
                            child: const Text('Browse File'),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            )),
      ),
    );
  }
}

class CephPredictScreen extends StatefulWidget {
  Uint8List imageBytes;
  String filename;
  Function changeCephAnalysisScreenCallback;
  CephPredictScreen(Function this.changeCephAnalysisScreenCallback,
      {Key? key, required this.imageBytes, required this.filename})
      : super(key: key);

  @override
  _CephPredictScreenState createState() => _CephPredictScreenState();
}

class _CephPredictScreenState extends State<CephPredictScreen> {
  String? dropdownValue = null;
  Future<List>? fetchPatientsFuture;
  DatabaseService db = new DatabaseService();
  Map<String, dynamic> selectedPatient = {};
  bool showPredictButton = false;
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    this.fetchPatientsFuture = db.fetchPatientsAssignedToDoctor();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          flex: 4,
          child: Row(
            children: [
              Expanded(
                child: Center(
                  child: Image.memory(
                    widget.imageBytes,
                    //key: _imageKey,
                    fit: BoxFit.contain,
                  ),
                ),
                flex: 1,
              ),
              Expanded(
                child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: FutureBuilder<List<dynamic>>(
                        future: fetchPatientsFuture,
                        builder: (context, snapshot) {
                          if (snapshot.hasError) {
                            return Text('Error: ${snapshot.error}');
                          }
                          if (snapshot.connectionState ==
                              ConnectionState.waiting) {
                            return Center(child: CircularProgressIndicator());
                          }

                          return DropdownSearch<String>(
                            showSearchBox: true,
                            mode: Mode.MENU,
                            // showSelectedItem: true,
                            items: [
                              for (var patientMap in snapshot.data!)
                                "${patientMap['name']} - ${patientMap['id']}"
                            ],

                            label: "select patient",
                            hint: "select patient",
                            // dropdownSearchDecoration: InputDecoration(
                            //     label: Text("select patient"),
                            //     hintText: "select patient"),

                            onChanged: (text) {
                              for (var patient in snapshot.data!) {
                                if (text!.contains(patient['id'])) {
                                  print("here in search dropdown");
                                  print(patient['id']);
                                  this.selectedPatient = patient;
                                  this.showPredictButton = true;

                                  break;
                                }
                              }

                              print(
                                  "selected patient is :${this.selectedPatient}");
                              setState(() {
                                print("In set state");
                                this.showPredictButton = true;
                              });
                            },
                          );
                        })),
                flex: 1,
              ),
            ],
          ),
        ),
        Expanded(
          flex: 1,
          child: Padding(
            padding: const EdgeInsets.only(top: 16.0),
            child: Wrap(
              //mainAxisAlignment: MainAxisAlignment.center,
              runSpacing: 16,
              children: [
                ElevatedButton(
                    style: ButtonStyle(
                      backgroundColor:
                          MaterialStateProperty.all<Color>(Color(0xFFD4DBFF)),
                      foregroundColor: MaterialStateProperty.all<Color>(
                          Theme.of(context).colorScheme.primary),
                    ),
                    onPressed: () {
                      widget.changeCephAnalysisScreenCallback(
                        CephUploadScreen(
                            widget.changeCephAnalysisScreenCallback),
                      );
                    },
                    child: Text('Back')),
                SizedBox(
                  width: MediaQuery.of(context).size.width / 30,
                ),
                ElevatedButton(
                  style: ButtonStyle(
                    backgroundColor: MaterialStateProperty.resolveWith<Color>(
                      (Set<MaterialState> states) {
                        if (states.contains(MaterialState.pressed))
                          return Theme.of(context)
                              .colorScheme
                              .primary
                              .withOpacity(0.5);
                        else if (states.contains(MaterialState.disabled))
                          return (
                              // set foreground color to white
                              Theme.of(context).colorScheme.primary.withOpacity(
                                    0.5,
                                  ));
                        // Color.fromARGB(209, 231, 231, 231));
                        // Use the component's default.
                        return Theme.of(context).colorScheme.primary;
                      },
                    ),
                    textStyle: MaterialStateProperty.resolveWith((states) {
                      Color textColor = states.contains(MaterialState.disabled)
                          ? Colors.white
                          : Theme.of(context).colorScheme.primary;
                      return TextStyle(color: textColor);
                    }),
                  ),
                  onPressed: this.showPredictButton
                      ? () async {
                          var originalImage =
                              await decodeImageFromList(widget.imageBytes);

                          int originalImageWidth = originalImage.width;
                          int originalImageHeight = originalImage.height;

                          setState(() {
                            _isLoading = true;
                          });
                          // _isLoading ? CircularProgressIndicator() : null;
                          var coordinates = await uploadCephImage(
                              widget.imageBytes,
                              'test.jpg',
                              originalImageWidth.toString(),
                              originalImageHeight.toString());

                          print("f1");
                          setState(() {
                            _isLoading = false;
                          });
                          if (coordinates == "error") {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text('Request failed')),
                            );
                          }
                          var coordinatesList = jsonDecode(coordinates);
                          print("f2");
                          // postBlogRequest();

                          widget.changeCephAnalysisScreenCallback(
                              CephResultsScreen(
                                  widget.changeCephAnalysisScreenCallback,
                                  imageBytes: widget.imageBytes,
                                  filename: widget.filename,
                                  selectedPatient: this.selectedPatient,
                                  coordinates: coordinatesList));
                        }
                      : null,
                  child: Text('Predict'),
                )
              ],
            ),
          ),
        )
        //Center(child: Text(coord)),
        //DragObject(coordCallback),
      ],
    );
  }
}

class CephResultsScreen extends StatefulWidget {
  Function changeCephAnalysisScreenCallback;
  Uint8List imageBytes;
  String filename;
  List coordinates;
  Map selectedPatient;
  CephResultsScreen(this.changeCephAnalysisScreenCallback,
      {Key? key,
      required this.imageBytes,
      required this.coordinates,
      required this.filename,
      required this.selectedPatient})
      : super(key: key);

  @override
  _CephResultsScreenState createState() => _CephResultsScreenState();
}

class _CephResultsScreenState extends State<CephResultsScreen> {
  static double dragObjectSize = 10;
  String _coord = "";
  final _imageKey = GlobalKey();
  ScreenshotController screenshotController = ScreenshotController();
  DatabaseService db = new DatabaseService();
  int count = 0;
  Size imageSize = Size(0, 0);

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

  List<double> getLandmarksAndMeasurementsList() {
    List<double> list = [];
    for (MapEntry<String, List> entry in landmarks.entries) {
      list.add(entry.value[1].dx);
      list.add(entry.value[1].dy);
    }

    for (MapEntry<String, List<dynamic>> entry in this.measurements.entries) {
      list.add(double.parse(entry.value[1].toStringAsFixed(2)));
    }

    return list;
  }

  Offset randCoord() {
    return Offset(Random().nextDouble() * 500, Random().nextDouble() * 500);
  }

  @override
  void initState() {
    super.initState();
  }

  Map<String, List<dynamic>> getMeasurements() {
    double ANB = getAngleBetweenThreePoints(
        landmarks['5']?[1], landmarks['2']?[1], landmarks['6']?[1]);
    double SNB = getAngleBetweenThreePoints(
        landmarks['1']?[1], landmarks['2']?[1], landmarks['6']?[1]);
    double SNA = getAngleBetweenThreePoints(
        landmarks['1']?[1], landmarks['2']?[1], landmarks['5']?[1]);

    //ODI

    //1)MPAB
    double MPAB = getAngleBetweenTwoVectors(landmarks['8']?[1],
        landmarks['10']?[1], landmarks['5']?[1], landmarks['6']?[1]);

    //2)FHPP
    double FHPP = 0;
    if (vecGradient(directionVec(landmarks['17']?[1], landmarks['18']?[1])) >
        vecGradient(directionVec(landmarks['4']?[1], landmarks['3']?[1])))
      FHPP = getAngleBetweenTwoVectors(landmarks['4']?[1], landmarks['3']?[1],
          landmarks['17']?[1], landmarks['18']?[1]);
    else {
      FHPP = -1 *
          getAngleBetweenTwoVectors(landmarks['4']?[1], landmarks['3']?[1],
              landmarks['17']?[1], landmarks['18']?[1]);
    }
    double ODI = MPAB + FHPP;

    //APDI
    //1)  FHFP

    double FHFP = getAngleBetweenTwoVectors(landmarks['3']?[1],
        landmarks['4']?[1], landmarks['2']?[1], landmarks['7']?[1]);
    print("FHFP $FHFP");

    double FPAB = getAngleBetweenTwoVectors(landmarks['2']?[1],
        landmarks['7']?[1], landmarks['5']?[1], landmarks['6']?[1]);

    if (landmarks['5']?[1].dx >= landmarks['6']?[1].dx) {
      FPAB = -1 * FPAB;
    }
    print("FPAB $FPAB");

    double APDI = FHFP + FPAB + FHPP;

    double FHI =
        vecMagnitude(directionVec(landmarks['1']?[1], landmarks['10']?[1])) /
            vecMagnitude(directionVec(landmarks['2']?[1], landmarks['8']?[1]));
    double FMA = getAngleBetweenTwoVectors(landmarks['1']?[1],
        landmarks['2']?[1], landmarks['10']?[1], landmarks['9']?[1]);

    return {
      'ANB': ['Angle ANB', ANB],
      'SNB': ['Angle SNB', SNB],
      'SNA': ['Angle SNA', SNA],
      'ODI': ['Overbite Depth Indicator', ODI],
      'APDI': ['AnteroPosterior Dysplasia Indicator', APDI],
      'FHI': ['Ratio of Posterior and Anterior Face Height', FHI],
      'FMA': ['Angle between lines (1, 2) and (10, 9)', FMA],
    };
    // return {
    //   'ANB': 0,
    //   'SNB': 0,
    //   'SNA': 0,
    //   'ODI': 0,
    //   'APDI': 0,
    //   'FHI': 0,
    //   'FMA': 0,
    //   'MW': 0
    // };
  }

  void tableUpdateCallback(String no, Offset offset) {
    setState(() {
      landmarks[no]?[1] = offset;
      this.measurements = getMeasurements();
    });
  }

  Size getImageSize() {
    // final RenderBox renderBoxImage =
    //     _imageKey.currentContext?.findRenderObject() as RenderBox;
    // return renderBoxImage.size;
    //var a = landmarks.entries.iterator.current;
    return _imageKey.currentContext!.size!;
  }

  @override
  Widget build(BuildContext context) {
    final Storage _storage = new Storage();
    WidgetsBinding.instance?.addPostFrameCallback((_) async {
      if (count == 0) {
        // var originalImage = await decodeImageFromList(widget.imageBytes);
        // print("Original Image");
        // int originalImageWidth = originalImage.width;
        // int originalImageHeight = originalImage.height;
        //
        // print(originalImageWidth);
        // print(originalImageHeight);
        // print("Original End");

        setState(() {
          for (int i = 1; i <= 19; i++) {
            imageSize = getImageSize();

            double x = widget.coordinates[(i - 1) * 2];
            double y = widget.coordinates[(i - 1) * 2 + 1];
            x = x * (getImageSize().width / 1935);
            y = y * (getImageSize().height / 2400);
            landmarks['$i']?.removeLast();
            landmarks['$i']?.add(Offset(x, y));
          }

          this.measurements = getMeasurements();
        });

        count++;
      }

      print(getImageSize());
      if (getImageSize().height != imageSize.height ||
          getImageSize().width != imageSize.width) {
        setState(() {
          //imageSize = getImageSize();

          for (int i = 1; i <= 19; i++) {
            double x = landmarks['$i']?[1].dx *
                (getImageSize().width / imageSize.width);
            double y = landmarks['$i']?[1].dy *
                (getImageSize().height / imageSize.height);

            landmarks['$i']?.removeLast();
            landmarks['$i']?.add(Offset(x, y));
          }
          imageSize = getImageSize();

          this.measurements = getMeasurements();
        });
      }
      // print(getMeasurements());
    });
    return Row(
      children: [
        Expanded(
          flex: 1,
          child: MagnifierCore(
            child: Screenshot(
              controller: screenshotController,
              child: Stack(
                children: [
                  Image.memory(
                    widget.imageBytes,
                    key: _imageKey,
                    fit: BoxFit.contain,
                  ),

                  // DragObject(coordCallback, name: "S1", x: 12, y: 50),
                  // DragObject(coordCallback, name: "S2", x: 12, y: 50),

                  CustomPaint(
                    child: Container(),
                    painter: ShapePainter(
                        landmarks: landmarks, dragObjectSize: dragObjectSize),
                  ),

                  for (MapEntry<String, List> entry in landmarks.entries)
                    DragObject(tableUpdateCallback,
                        no: entry.key,
                        x: entry.value[1].dx,
                        y: entry.value[1].dy,
                        size: dragObjectSize),

                  // landmarks.forEach((name, offset) {
                  //   return DragObject(coordCallback,
                  //       name: name, x: offset.dx, y: offset.dy);
                  // })
                ],
              ),
            ),
          ),
        ),
        Expanded(
          flex: 1,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(0, 16, 16, 0),
            child: Column(
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    child: DataTable(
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
                        for (MapEntry<String, List> entry in landmarks.entries)
                          DataRow(
                            cells: <DataCell>[
                              DataCell(Text(entry.key)),
                              DataCell(Text(entry.value[0])),
                              DataCell(Text(
                                  '(${entry.value[1].dx.round() + dragObjectSize / 2}, ${entry.value[1].dy.round() + dragObjectSize / 2})')),
                            ],
                          ),
                        for (MapEntry<String, List<dynamic>> entry
                            in this.measurements.entries)
                          DataRow(
                            cells: <DataCell>[
                              DataCell(Text(entry.key)),
                              DataCell(Text(entry.value[0])),
                              DataCell(Text(entry.value[1].toStringAsFixed(2))),
                            ],
                          ),
                      ],
                    ),
                  ),
                  flex: 3,
                ),
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Wrap(
                    //crossAxisAlignment: WrapCrossAlignment.center,
                    spacing: MediaQuery.of(context).size.width / 20,
                    runSpacing: 24,
                    children: [
                      ElevatedButton(
                        onPressed: () {
                          screenshotController
                              .capture(
                                  pixelRatio:
                                      MediaQuery.of(context).devicePixelRatio)
                              .then((cephImageBytes) => generateLandmarksPDF(
                                  cephImageBytes: cephImageBytes!,
                                  landmarks: this.landmarks,
                                  measurements: this.measurements,
                                  patient: widget.selectedPatient))
                              .catchError((onError) {
                            print(onError);
                          });

                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text('Report generated')),
                          );
                        },
                        child: Text("Export to PDF"),
                      ),
                      // Expanded(
                      //   flex: 1,
                      //   child: SizedBox(
                      //       // width: MediaQuery.of(context).size.width / 12,
                      //       ),
                      // ),
                      // SizedBox(
                      //   height: double.infinity,
                      // ),
                      ElevatedButton(
                        onPressed: () async {
                          // File(widget.imageBytes);
                          // result.files.single
                          print("Here in Save Button");

                          screenshotController
                              .capture(
                                  pixelRatio:
                                      MediaQuery.of(context).devicePixelRatio)
                              .then((cephImageBytes) async {
                            print("tester1");

                            await db.updatePatientById(
                                widget.selectedPatient['id'],
                                '',
                                widget.selectedPatient['status'],
                                getLandmarksAndMeasurementsList());
                            print("tester2");

                            _storage
                                .uploadFiles(
                                    cephImageBytes!,
                                    widget.selectedPatient['id'],
                                    getLandmarksAndMeasurementsList(),
                                    widget.filename)
                                .then((value) {
                              print('File Uploaded!!');
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(content: Text('Saved')),
                              );
                            }).catchError((error) => print(error));
                          }).catchError((onError) {
                            print(onError);
                          });

                          // print(getImageSize());
                        },
                        child: Text("Save"),
                      ),
                      ElevatedButton(
                        onPressed: () {
                          widget.changeCephAnalysisScreenCallback(
                              CephAnalysisScreen());
                        },
                        child: Text("New Prediction"),
                      ),
                    ],
                  ),
                )
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class ShapePainter extends CustomPainter {
  Map<String, List> landmarks;
  double dragObjectSize;
  ShapePainter({required this.landmarks, required this.dragObjectSize});

  @override
  void paint(Canvas canvas, Size size) {
    var paint = Paint()
      ..color = Colors.red
      ..strokeWidth = 2
      ..strokeCap = StrokeCap.round;
    Offset l1,
        l2,
        l3,
        l4,
        l5,
        l6,
        l7,
        l8,
        l9,
        l10,
        l11,
        l12,
        l13,
        l14,
        l15,
        l16,
        l17,
        l18,
        l19;

    //Angle 526 (ANB)
    l5 = landmarks['5']?[1].translate(dragObjectSize / 2, dragObjectSize / 2);
    l2 = landmarks['2']?[1].translate(dragObjectSize / 2, dragObjectSize / 2);
    l6 = landmarks['6']?[1].translate(dragObjectSize / 2, dragObjectSize / 2);
    canvas.drawLine(l5, l2, paint);
    canvas.drawLine(l2, l6, paint);

    //Angle 126 (SNB)
    l1 = landmarks['1']?[1].translate(dragObjectSize / 2, dragObjectSize / 2);
    l2 = landmarks['2']?[1].translate(dragObjectSize / 2, dragObjectSize / 2);
    l6 = landmarks['6']?[1].translate(dragObjectSize / 2, dragObjectSize / 2);
    canvas.drawLine(l1, l2, paint);
    canvas.drawLine(l2, l6, paint);

    //Angle 125 (SNA)
    l1 = landmarks['1']?[1].translate(dragObjectSize / 2, dragObjectSize / 2);
    l2 = landmarks['2']?[1].translate(dragObjectSize / 2, dragObjectSize / 2);
    l5 = landmarks['5']?[1].translate(dragObjectSize / 2, dragObjectSize / 2);
    canvas.drawLine(l1, l2, paint);
    canvas.drawLine(l2, l5, paint);

    //ODI

    //1)MPAB
    l8 = landmarks['8']?[1].translate(dragObjectSize / 2, dragObjectSize / 2);
    l10 = landmarks['10']?[1].translate(dragObjectSize / 2, dragObjectSize / 2);
    l5 = landmarks['5']?[1].translate(dragObjectSize / 2, dragObjectSize / 2);
    l6 = landmarks['6']?[1].translate(dragObjectSize / 2, dragObjectSize / 2);
    canvas.drawLine(l8, l10, paint);
    canvas.drawLine(l5, l6, paint);

    //2)FHPP

    l4 = landmarks['4']?[1].translate(dragObjectSize / 2, dragObjectSize / 2);
    l3 = landmarks['3']?[1].translate(dragObjectSize / 2, dragObjectSize / 2);
    l17 = landmarks['17']?[1].translate(dragObjectSize / 2, dragObjectSize / 2);
    l18 = landmarks['18']?[1].translate(dragObjectSize / 2, dragObjectSize / 2);
    canvas.drawLine(l4, l3, paint);
    canvas.drawLine(l17, l18, paint);

    //APDI
    //1)  FHFP

    l3 = landmarks['3']?[1].translate(dragObjectSize / 2, dragObjectSize / 2);
    l4 = landmarks['4']?[1].translate(dragObjectSize / 2, dragObjectSize / 2);
    l2 = landmarks['2']?[1].translate(dragObjectSize / 2, dragObjectSize / 2);
    l7 = landmarks['7']?[1].translate(dragObjectSize / 2, dragObjectSize / 2);
    canvas.drawLine(l4, l3, paint);
    canvas.drawLine(l17, l18, paint);

    //2)  FPAB

    l2 = landmarks['2']?[1].translate(dragObjectSize / 2, dragObjectSize / 2);
    l7 = landmarks['7']?[1].translate(dragObjectSize / 2, dragObjectSize / 2);
    l5 = landmarks['5']?[1].translate(dragObjectSize / 2, dragObjectSize / 2);
    l6 = landmarks['6']?[1].translate(dragObjectSize / 2, dragObjectSize / 2);
    canvas.drawLine(l2, l7, paint);
    canvas.drawLine(l5, l6, paint);

    //Already drawn FHPP

    //FHI
    l1 = landmarks['1']?[1].translate(dragObjectSize / 2, dragObjectSize / 2);
    l10 = landmarks['10']?[1].translate(dragObjectSize / 2, dragObjectSize / 2);
    l2 = landmarks['2']?[1].translate(dragObjectSize / 2, dragObjectSize / 2);
    l8 = landmarks['8']?[1].translate(dragObjectSize / 2, dragObjectSize / 2);
    canvas.drawLine(l1, l10, paint);
    canvas.drawLine(l2, l8, paint);

    double FMA = getAngleBetweenTwoVectors(landmarks['1']?[1],
        landmarks['2']?[1], landmarks['10']?[1], landmarks['9']?[1]);
    l1 = landmarks['1']?[1].translate(dragObjectSize / 2, dragObjectSize / 2);
    l2 = landmarks['2']?[1].translate(dragObjectSize / 2, dragObjectSize / 2);
    l10 = landmarks['10']?[1].translate(dragObjectSize / 2, dragObjectSize / 2);
    l9 = landmarks['9']?[1].translate(dragObjectSize / 2, dragObjectSize / 2);
    canvas.drawLine(l1, l2, paint);
    canvas.drawLine(l10, l9, paint);
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) {
    return false;
  }
}
