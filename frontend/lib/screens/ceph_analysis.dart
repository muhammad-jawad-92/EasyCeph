//import 'dart:io';
import 'dart:html';
import 'dart:math';
import 'dart:typed_data';

import 'package:dotted_border/dotted_border.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:frontend/components/custom_appbar.dart';
import 'package:frontend/components/custom_drawer.dart';
import 'package:frontend/components/drag_object.dart';
import 'package:flutter_dropzone/flutter_dropzone.dart';
import 'package:frontend/services/procedures.dart';
import 'package:screenshot/screenshot.dart';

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
                        widget
                            .changeCephAnalysisScreenCallback(CephPredictScreen(
                          widget.changeCephAnalysisScreenCallback,
                          imageBytes: imageBytes,
                        ));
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
                            decoration: BoxDecoration(
                                image: DecorationImage(
                                    image: AssetImage(
                                        'assets/images/upload-icon.png'))),
                          ),
                          Image.asset('assets/images/upload-icon.png'),
                          Text(
                            'Drag and drop your file here',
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
                                type: FileType.custom,
                                allowedExtensions: ['jpg', 'png'],
                              );
                              Uint8List? imageBytes = result?.files.first.bytes;

                              widget.changeCephAnalysisScreenCallback(
                                  CephPredictScreen(
                                      widget.changeCephAnalysisScreenCallback,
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
  Function changeCephAnalysisScreenCallback;
  CephPredictScreen(Function this.changeCephAnalysisScreenCallback,
      {Key? key, required this.imageBytes})
      : super(key: key);

  @override
  _CephPredictScreenState createState() => _CephPredictScreenState();
}

class _CephPredictScreenState extends State<CephPredictScreen> {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          flex: 4,
          child: Image.memory(
            widget.imageBytes,
            //key: _imageKey,
            fit: BoxFit.contain,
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
                    onPressed: () {
                      widget.changeCephAnalysisScreenCallback(CephResultsScreen(
                        imageBytes: widget.imageBytes,
                      ));
                    },
                    child: Text('Predict'))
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
  Uint8List imageBytes;
  CephResultsScreen({Key? key, required this.imageBytes}) : super(key: key);

  @override
  _CephResultsScreenState createState() => _CephResultsScreenState();
}

class _CephResultsScreenState extends State<CephResultsScreen> {
  static double dragObjectSize = 24;
  String _coord = "";
  final _imageKey = GlobalKey();
  ScreenshotController screenshotController = ScreenshotController();

  late Map<String, List> landmarks = {
    '1': ['Sella turcica', randCoord()],
    '2': ['Naison', randCoord()],
    '3': ['Orbitale', randCoord()],
    '4': ['Porion', randCoord()],
    '5': ['Subspinale', randCoord()],
    '6': ['Supramentale', randCoord()],
    '7': ['Pogonion', randCoord()],
    '8': ['Menton', randCoord()],
    '9': ['Gnathion', randCoord()],
    '10': ['Gonion', randCoord()],
    '11': ['Lower incisal incision', randCoord()],
    '12': ['Upper incisal incision', randCoord()],
    '13': ['Upper lip', randCoord()],
    '14': ['Lower lip', randCoord()],
    '15': ['Subnasale', randCoord()],
    '16': ['Soft tissue pogonion', randCoord()],
    '17': ['Posterior nasal spine', randCoord()],
    '18': ['Anterior nasal spine', randCoord()],
    '19': ['Articulate', randCoord()],
  };

  Offset randCoord() {
    return Offset(Random().nextDouble() * 500, Random().nextDouble() * 500);
  }

  @override
  void initState() {
    super.initState();
  }

  void tableUpdateCallback(String no, Offset offset) {
    setState(() {
      landmarks[no]?[1] = offset;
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
    return Row(
      children: [
        Expanded(
          flex: 1,
          child: Screenshot(
            controller: screenshotController,
            child: Stack(
              children: [
                Image.memory(
                  widget.imageBytes,
                  key: _imageKey,
                  fit: BoxFit.contain,
                ),
                Center(child: Text(_coord)),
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
                      rows: <DataRow>[
                        for (MapEntry<String, List> entry in landmarks.entries)
                          DataRow(
                            cells: <DataCell>[
                              DataCell(Text(entry.key)),
                              DataCell(Text(entry.value[0])),
                              DataCell(Text(
                                  '${entry.value[1].dx.round()}, ${entry.value[1].dy.round()}')),
                            ],
                          ),
                      ],
                    ),
                  ),
                  flex: 3,
                ),
                Expanded(
                  flex: 1,
                  child: Center(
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
                                    landmarks: landmarks))
                                .catchError((onError) {
                              print(onError);
                            });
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
                          onPressed: () {
                            print(getImageSize());
                          },
                          child: Text("Save"),
                        ),
                      ],
                    ),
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

    Offset startingPoint = landmarks['1']?[1]; //Offset(0, size.height / 2);
    //startingPoint.translate(12, 12);
    Offset endingPoint =
        landmarks['2']?[1]; //Offset(size.width, size.height / 2);

    canvas.drawLine(
        startingPoint.translate(dragObjectSize / 2, dragObjectSize / 2),
        endingPoint.translate(dragObjectSize / 2, dragObjectSize / 2),
        paint);
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) {
    return false;
  }
}
