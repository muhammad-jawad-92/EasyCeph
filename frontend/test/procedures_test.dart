// import 'package:test/test.dart';
// import 'package:counter_app/counter.dart';

import 'package:flutter_test/flutter_test.dart';
import 'package:frontend/services/ceph_procedures.dart';
import 'package:frontend/services/procedures.dart';

void main() {
  group('Ceph Procedures', () {
    test('Gradient should be -2 (origin correction)', () {
      expect(vecGradient(Offset(1, 2)), -2);
    });
    //
    test('Angle should be 14.04', () {
      expect(
          double.parse(getAngleBetweenThreePoints(
                  Offset(1, 2), Offset(1, -3), Offset(-1, 5))
              .toStringAsFixed(2)),
          14.04);
    });

    test('Angles should match', () {
      expect(
        double.parse(getAngleBetweenTwoVectors(
                Offset(1, 2), Offset(1, -3), Offset(1, -3), Offset(-1, 5))
            .toStringAsFixed(2)),
        double.parse(getAngleBetweenThreePoints(
                Offset(1, 2), Offset(1, -3), Offset(-1, 5))
            .toStringAsFixed(2)),
      );
    });

    test('Measurement values should match', () {
      expect(
          getMeasurements({
            '1': ['Sella turcica', Offset(227.4, 286.5)],
            '2': ['Naison', Offset(392.5, 274.0)],
            '3': ['Orbitale', Offset(352.5, 345.7)],
            '4': ['Porion', Offset(169.7, 344.1)],
            '5': ['Subspinale', Offset(382.5, 429.6)],
            '6': ['Supramentale', Offset(386.2, 520.4)],
            '7': ['Pogonion', Offset(382.4, 556.9)],
            '8': ['Menton', Offset(366.3, 574.0)],
            '9': ['Gnathion', Offset(377.2, 567.8)],
            '10': ['Gonion', Offset(209.1, 495.4)],
            '11': ['Lower incisal incision', Offset(397.2, 476.6)],
            '12': ['Upper incisal incision', Offset(392.8, 480.0)],
            '13': ['Upper lip', Offset(430.9, 459.5)],
            '14': ['Lower lip', Offset(430.5, 508.3)],
            '15': ['Subnasale', Offset(414.0, 424.7)],
            '16': ['Soft tissue pogonion', Offset(403.0, 578.8)],
            '17': ['Posterior nasal spine', Offset(268.1, 401.2)],
            '18': ['Anterior nasal spine', Offset(385.2, 409.1)],
            '19': ['Articulate', Offset(189.7, 369.3)]
          })['ANB']?[1]
              .toStringAsFixed(2),
          '2.21');
    });

    //
    // test('value should be decremented', () {
    //   final counter = Counter();
    //
    //   counter.decrement();
    //
    //   expect(counter.value, -1);
    // });
  });
}
