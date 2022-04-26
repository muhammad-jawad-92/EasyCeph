import 'dart:convert';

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

  generateDiagnosis({
    'ANB': ['Angle ANB', ANB],
    'SNB': ['Angle SNB', SNB],
    'SNA': ['Angle SNA', SNA],
    'ODI': ['Overbite Depth Indicator', ODI],
    'APDI': ['AnteroPosterior Dysplasia Indicator', APDI],
    'FHI': ['Ratio of Posterior and Anterior Face Height', FHI],
    'FMA': ['Angle between lines (1, 2) and (10, 9)', FMA],
  });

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

Map<String, List> generateDiagnosis(Map<String, List> measurements) {
  Map<String, List> diagnosis = {
    'ANB': [measurements['ANB']?[1], ''],
    'SNB': [measurements['SNB']?[1], ''],
    'SNA': [measurements['SNA']?[1], ''],
    'ODI': [measurements['ODI']?[1], ''],
    'APDI': [measurements['APDI']?[1], ''],
    'FHI': [measurements['FHI']?[1], ''],
    'FMA': [measurements['FMA']?[1], ''],
  };
  //ANB
  double ANB = measurements['ANB']?[1];
  if (3.2 <= ANB && ANB <= 5.7) {
    diagnosis['ANB']?[1] = 'Class I (Normal)';
  }

  if (ANB > 5.7) {
    diagnosis['ANB']?[1] = 'Class II';
  }
  if (ANB < 3.2) {
    diagnosis['ANB']?[1] = 'Class III';
  }

  //SNB
  double SNB = measurements['SNB']?[1];
  if (74.6 <= SNB && SNB <= 78.7) {
    diagnosis['SNB']?[1] = 'Normal mandible';
  }
  if (SNB < 74.6) {
    diagnosis['SNB']?[1] = 'Retrognathic mandible';
  }
  if (SNB > 78.7) {
    diagnosis['SNB']?[1] = 'Prognathic mandible';
  }

  double SNA = measurements['SNA']?[1];
  if (79.4 <= SNA && SNA <= 83.2) {
    diagnosis['SNA']?[1] = 'Class I Normal Maxilla';
  }

  if (SNA > 83.2) {
    diagnosis['SNA']?[1] = 'Prognathic Maxilla';
  }
  if (SNA < 79.4) {
    diagnosis['SNA']?[1] = 'Retrognathic Maxilla';
  }

  double ODI = measurements['ODI']?[1];
  if (68.4 <= ODI && ODI <= 80.5) {
    diagnosis['ODI']?[1] = 'Normal';
  }

  if (ODI > 80.5) {
    diagnosis['ODI']?[1] = 'Deep bite tendency';
  }
  if (ODI < 68.4) {
    diagnosis['ODI']?[1] = 'Open bite tendency';
  }

  double APDI = measurements['APDI']?[1];
  if (77.6 <= APDI && APDI <= 85.2) {
    diagnosis['APDI']?[1] = 'Normal';
  }

  if (APDI < 77.6) {
    diagnosis['APDI']?[1] = 'Class II tendency';
  }

  if (APDI > 85.2) {
    diagnosis['APDI']?[1] = 'Class III tendency';
  }

  double FHI = measurements['FHI']?[1];
  if (0.65 <= FHI && FHI <= 0.75) {
    diagnosis['FHI']?[1] = 'Normal';
  }

  if (FHI > 0.75) {
    diagnosis['FHI']?[1] = 'Short face tendency';
  }
  if (FHI < 0.65) {
    diagnosis['FHI']?[1] = 'Long face tendency';
  }

  double FMA = measurements['FMA']?[1];
  if (26.8 <= FMA && FMA <= 31.4) {
    diagnosis['FMA']?[1] = 'Normal';
  }

  if (FMA > 31.4) {
    diagnosis['FMA']?[1] = 'Mandible High Angle Tendency';
  }
  if (FMA < 26.8) {
    diagnosis['FMA']?[1] = 'Mandible lower angle tendency';
  }

  // print(measurements);
  // print(diagnosis);
  return diagnosis;
}
