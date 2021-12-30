import 'package:flutter/material.dart';

class DragObject extends StatefulWidget {
  const DragObject({Key? key}) : super(key: key);

  @override
  _DragObjectState createState() => _DragObjectState();
}

class _DragObjectState extends State<DragObject> {
  double width = 100.0, height = 100.0;
  //Offset position = Offset(0, 0);
  double _x = 100;
  double _y = 100;
  double size = 24;
  final _dragObjectKey = GlobalKey();
  @override
  void initState() {
    super.initState();
    //position = Offset(0.0, height - 20);
  }

  @override
  Widget build(BuildContext context) {
    return Stack(key: _dragObjectKey, children: [
      // Container(
      //   width: size,
      //   height: size,
      // ),
      Positioned(
        left: _x,
        top: _y,
        child: Draggable(
          child: Stack(alignment: Alignment.center, children: [
            Icon(Icons.circle, size: size),
            Text(
              "S1",
              style: TextStyle(color: Colors.white),
            ),
          ]),
          feedback: Icon(
            Icons.circle,
            size: size,
          ),
          childWhenDragging: Container(),
          onDragEnd: (dragDetails) {
            setState(() {
              _x = dragDetails.offset.dx;
              // if applicable, don't forget offsets like app/status bar
              _y = dragDetails.offset.dy -
                  Scaffold.of(context)
                      .appBarMaxHeight!; //- appBarHeight - statusBarHeight;
              print("a: ${Scaffold.of(context).appBarMaxHeight}");
              print(
                  "dx: ${dragDetails.offset.dx + size / 2} dy:${dragDetails.offset.dy + size / 2} ");
              print(dragDetails.offset.dy + size / 2);
              //print(_dragObjectKey.currentContext?.size?.width);
              //print(_dragObjectKey.currentContext?.size?.height);
            });
          },
        ),
      ),
      // Container(
      //   height: 1,
      //   width: 1,
      // )
    ]);
    // return Stack(
    //   children: <Widget>[
    //     Positioned(
    //       left: position.dx,
    //       //top: position.dy - height + 20,
    //       child: Draggable(
    //         child: Container(
    //           width: width,
    //           height: height,
    //           color: Colors.blue,
    //           child: Center(
    //             child: Text(
    //               "Drag",
    //               style: Theme.of(context).textTheme.headline,
    //             ),
    //           ),
    //         ),
    //         feedback: Container(
    //           child: Center(
    //             child: Text(
    //               "Drag",
    //               style: Theme.of(context).textTheme.headline,
    //             ),
    //           ),
    //           color: Colors.red[800],
    //           width: width,
    //           height: height,
    //         ),
    //         onDraggableCanceled: (Velocity velocity, Offset offset) {
    //           setState(() => position = offset);
    //         },
    //       ),
    //     ),
    //   ],
    // );
  }
}
