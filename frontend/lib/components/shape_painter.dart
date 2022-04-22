import 'package:flutter/material.dart';
import 'package:frontend/services/procedures.dart';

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
