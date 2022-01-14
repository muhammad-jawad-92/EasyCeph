//import 'dart:io';
import 'dart:html';
import 'dart:typed_data';

import 'package:dotted_border/dotted_border.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:frontend/components/custom_appbar.dart';
import 'package:frontend/components/custom_drawer.dart';
import 'package:frontend/components/drag_object.dart';
import 'package:flutter_dropzone/flutter_dropzone.dart';

class CephAnalysisScreen extends StatefulWidget {
  CephAnalysisScreen({Key? key}) : super(key: key);

  @override
  _CephAnalysisScreenState createState() => _CephAnalysisScreenState();
}

class _CephAnalysisScreenState extends State<CephAnalysisScreen> {
  final _imageKey = GlobalKey();
  late DropzoneViewController controller1;
  bool highlighted1 = false;
  String message1 = "";
  String coord = "";
  late Widget currentScreen =
      CephUploadScreen(changeCephAnalysisScreenCallback);
  Size getImageSize() {
    // final RenderBox renderBoxImage =
    //     _imageKey.currentContext?.findRenderObject() as RenderBox;
    // return renderBoxImage.size;
    return _imageKey.currentContext!.size!;
  }

  void coordCallback(Offset offset) {
    setState(() {
      coord = offset.toString();
      print(getImageSize());
      //print("SIZE of Red: $sizeRed");
    });
  }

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
                  ? Theme.of(context).colorScheme.secondary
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
                  Column(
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
                        style: ButtonStyle(
                            foregroundColor: MaterialStateProperty.all<Color>(
                                Theme.of(context).colorScheme.secondary)),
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
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ElevatedButton(
                  style: ButtonStyle(
                      backgroundColor:
                          MaterialStateProperty.all<Color>(Color(0xFFD4DBFF)),
                      foregroundColor: MaterialStateProperty.all<Color>(
                          Theme.of(context).colorScheme.secondary)),
                  onPressed: () {
                    widget.changeCephAnalysisScreenCallback(
                      CephUploadScreen(widget.changeCephAnalysisScreenCallback),
                    );
                  },
                  child: Text('Back')),
              SizedBox(
                width: MediaQuery.of(context).size.width / 10,
              ),
              ElevatedButton(onPressed: () {}, child: Text('Predict'))
            ],
          ),
        )
        //Center(child: Text(coord)),
        //DragObject(coordCallback),
      ],
    );
  }
}
