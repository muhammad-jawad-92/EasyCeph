import 'magnifier.dart';
import 'touch_bubble.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

// void main() {
//   runApp(MyApp());
// }
//
// class MyApp extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(home: MagnifierCore());
//   }
// }

class MagnifierCore extends StatefulWidget {
  Widget child;
  MagnifierCore({Key? key, required this.child}) : super(key: key);
  @override
  _MagnifierCoreState createState() => _MagnifierCoreState();
}

class _MagnifierCoreState extends State<MagnifierCore> {
  static const double touchBubbleSize = 50;

  Offset position = Offset(200, 200);
  double currentBubbleSize = 0;
  bool magnifierVisible = false;

  @override
  void initState() {
    currentBubbleSize = touchBubbleSize;
    SystemChrome.setEnabledSystemUIOverlays([SystemUiOverlay.bottom]);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Magnifier(
          position: position.translate(
              -46, -37), //Position corrections made for accuracy
          visible: magnifierVisible,
          child: widget.child,
        ),
        TouchBubble(
          position: position,
          bubbleSize: currentBubbleSize,
          onStartDragging: _startDragging,
          onDrag: _drag,
          onEndDragging: _endDragging,
        ),
      ],
    );
  }

  void _startDragging(Offset newPosition) {
    setState(() {
      magnifierVisible = true;
      position = newPosition;
      currentBubbleSize = touchBubbleSize * 1.5;
    });
  }

  void _drag(Offset newPosition) {
    setState(() {
      position = newPosition;
    });
  }

  void _endDragging() {
    setState(() {
      currentBubbleSize = touchBubbleSize;
      magnifierVisible = false;
    });
  }
}
