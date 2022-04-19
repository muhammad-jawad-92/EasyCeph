import 'package:flutter/material.dart';

class TouchBubble extends StatelessWidget {
  TouchBubble({
    required this.position,
    required this.onStartDragging,
    required this.onDrag,
    required this.onEndDragging,
    required this.bubbleSize,
  })  : assert(onStartDragging != null),
        assert(onDrag != null),
        assert(onEndDragging != null),
        assert(bubbleSize != null && bubbleSize > 0);

  final Offset position;
  final double bubbleSize;
  final Function onStartDragging;
  final Function onDrag;
  final Function onEndDragging;

  @override
  Widget build(BuildContext context) {
    return Positioned(
        top: position == null
            ? 0
            : position.dy - 80, //Position corrections made for accuracy
        left: position == null
            ? 0
            : position.dx - 100, //Position corrections made for accuracy
        child: GestureDetector(
            onPanStart: (details) => onStartDragging(this.position),
            onPanUpdate: (details) => onDrag(details.globalPosition),
            onPanEnd: (_) => onEndDragging(),
            child: Container(
              width: bubbleSize,
              height: bubbleSize,
              decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Theme.of(context).accentColor.withOpacity(0.5)),
            )));
  }
}
