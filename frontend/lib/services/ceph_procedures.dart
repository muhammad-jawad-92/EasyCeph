import 'package:flutter/material.dart';
import 'procedures.dart';

Map<String, List<dynamic>> getMeasurements(Map<String, List> landmarks) {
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
  double FMA = getAngleBetweenTwoVectors(landmarks['1']?[1], landmarks['2']?[1],
      landmarks['10']?[1], landmarks['9']?[1]);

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
