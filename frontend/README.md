# Flutter source collection

The 2022 Dart source covers patient management, draggable landmarks, report generation, authentication and storage. Read the UI in [ceph_analysis.dart](lib/screens/ceph_analysis.dart) alongside [ceph_procedures.dart](lib/services/ceph_procedures.dart).

The archived application expected 38 flat values and used a fixed 1935 × 2400 canvas. The curated client uses the decoded input dimensions. The corresponding Flask adapter flattens 19 pairs and calculates each axis independently.

This is a source collection, not a standalone Flutter distribution. Platform scaffolding, Firebase initialization details, old server URLs, medical images, classification graphics and illustration assets are intentionally excluded. Use an isolated test project, replacement assets and a compatible Flutter/Dart toolchain for any future rebuild. The relative endpoint defaults to a same-origin proxy. Set the Dart environment variable `EASYCEPH_API` for a different local backend. No live service is bundled. Do not connect this code to patient records.
