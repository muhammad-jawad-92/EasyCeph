import 'package:flutter/material.dart';

class DragObject extends StatefulWidget {
  Function tableUpdateCallback;
  String no;
  double x;
  double y;
  double size;
  DragObject(Function this.tableUpdateCallback,
      {Key? key,
      required this.no,
      required this.x,
      required this.y,
      required this.size})
      : super(key: key);

  @override
  _DragObjectState createState() => _DragObjectState();
}

class _DragObjectState extends State<DragObject> {
  //double width = 100.0, height = 100.0;
  //Offset position = Offset(0, 0);
  // double _x = 50;
  // double _y = 50;
  //double size = 24;
  final _dragObjectKey = GlobalKey();
  @override
  void initState() {
    super.initState();
    //position = Offset(0.0, height - 20);
  }

  @override
  Widget build(BuildContext context) {
    return Stack(children: [
      // Container(
      //   width: size,
      //   height: size,
      // ),

      Positioned(
        left: widget.x,
        top: widget.y,
        child: Draggable(
          child: Row(
              //key: _dragObjectKey,
              // alignment: Alignment.center,
              children: [
                Container(),
                Icon(
                  Icons.circle,
                  color: Colors.greenAccent[700],
                  size: widget.size,
                  key: _dragObjectKey,
                ),
                Text(
                  widget.no,
                  style: TextStyle(
                      color: Colors.orange,
                      fontSize: 10,
                      fontWeight: FontWeight.bold),
                ),
              ]),
          feedback: Icon(
            Icons.circle,
            //key: _dragObjectKey,
          ),
          childWhenDragging: Container(
              // height: 20,
              // width: 20,
              // color: Colors.red,
              ),
          onDragStarted: () {
            print('Start Size: ${_dragObjectKey.currentContext?.size}');
          },
          onDragEnd: (dragDetails) {
            RenderBox getBox = context.findRenderObject() as RenderBox;
            var local = getBox.globalToLocal(dragDetails.offset);
            print('local $local');

            setState(() {
              widget.x = local.dx;
              widget.y = local.dy;
              widget.tableUpdateCallback(widget.no, local);

              print(
                  "dx: ${dragDetails.offset.dx + widget.size / 2} dy:${dragDetails.offset.dy + widget.size / 2} ");
              print(dragDetails.offset.dy + widget.size / 2);
              print("small box");
              // final RenderBox renderBoxImage = _dragObjectKey.currentContext
              //     ?.findRenderObject() as RenderBox;
              // print(renderBoxImage.size);
              print('New Size: ${_dragObjectKey.currentContext?.size}');
              // print(_dragObjectKey.currentContext?.size?.height);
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
