import 'package:flutter/material.dart';
import 'package:frontend/components/custom_appbar.dart';
import 'package:frontend/components/custom_drawer.dart';
import 'package:frontend/components/drag_object.dart';

class CephAnalysisScreen extends StatefulWidget {
  const CephAnalysisScreen({Key? key}) : super(key: key);

  @override
  _CephAnalysisScreenState createState() => _CephAnalysisScreenState();
}

class _CephAnalysisScreenState extends State<CephAnalysisScreen> {
  final _imageKey = GlobalKey();
  String coord = "";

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

  @override
  Widget build(BuildContext context) {
    return Stack(
      //alignment: Alignment.center,
      // fit: StackFit.passthrough,
      // clipBehavior: Clip.none,
      children: [
        // Container(
        //     child: Image.asset(
        //   "assets/images/ceph.jpg",
        //   fit: BoxFit.none,
        // )),
        // Positioned(
        //   // left: 0,
        //   // right: 0,
        //   // width: 1000,
        //   child: Image.asset(
        //     'assets/images/ceph.jpg',
        //     fit: BoxFit.contain,
        //   ),
        // ),
        Image.asset(
          'assets/images/ceph.jpg',
          key: _imageKey,
          fit: BoxFit.contain,
        ),

        Center(child: Text(coord)),
        DragObject(coordCallback),

        // Positioned(
        //   left: 20,
        //   child: DragObject(coordCallback),
        // ),
        // DragObject(coordCallback)
      ],
    );
  }
}
