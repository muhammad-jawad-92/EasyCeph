import 'package:flutter/material.dart';
import 'package:frontend/services/ceph_procedures.dart';
import 'package:frontend/services/procedures.dart';
import 'package:frontend/services/storage_service.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:http/http.dart';

class ClassificationTableDialog extends StatefulWidget {
  ClassificationTableDialog({Key? key}) : super(key: key);

  @override
  _ClassificationTableDialogState createState() =>
      _ClassificationTableDialogState();
}

class _ClassificationTableDialogState extends State<ClassificationTableDialog> {
  Storage st = Storage();
  String _url = "";
  ScrollController _scrollController = ScrollController();

  late Map<String, List> diagnosis = {
    'ANB': ['Angle ANB', ''],
    'SNB': ['Angle SNB', ''],
    'SNA': ['Angle SNA', ''],
    'ODI': ['Overbite Depth Indicator', ''],
    'APDI': ['AnteroPosterior Dysplasia Indicator', ''],
    'FHI': ['Ratio of Posterior and Anterior Face Height', ''],
    'FMA': ['Angle between lines (1, 2) and (10, 9)', ''],
  };

  @override
  void initState() {
    // TODO: implement initState
    // TODO: called get patient objectc API
    super.initState();

    // setState(() {
    //   this.diagnosis = generateClassificationTable(widget.measurements);
    // });
    // generateClassificationTable();
    // st.getImage().then((value) {
    //   setState(() {
    //     _url = value;
    //   });
    // });
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(32.0))),
      child: Container(
        height: MediaQuery.of(context).size.height * 0.75,
        width: MediaQuery.of(context).size.width * 2 / 4,
        child: LayoutBuilder(builder: (context, constraints) {
          return Scrollbar(
            isAlwaysShown: true,
            trackVisibility: true,
            controller: _scrollController,
            child: ListView(
              controller: _scrollController,
              children: [
                Padding(
                  padding: const EdgeInsets.only(top: 8, right: 8),
                  child: Align(
                      alignment: Alignment.centerRight,
                      child: IconButton(
                          onPressed: () {
                            Navigator.of(context).pop();
                          },
                          icon: Icon(
                            Icons.close,
                            color: Theme.of(context).colorScheme.primary,
                          ))),
                ),
                Expanded(
                  flex: 1,
                  child: Center(
                    child: Text(
                      "Classification Table",
                      style:
                          TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
                    ),
                  ),
                ),
                Expanded(
                  flex: 10,
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Image.asset(
                      'assets/images/ceph-classification-table.jpg',
                      fit: BoxFit.contain,
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(top: 16, left: 16, right: 16),
                  child: Text(
                      "*Skeletal class II can either be associated with maxillary protrusion, mandibular retrusions or the combination of the two."),
                ),
                Padding(
                  padding: const EdgeInsets.only(top: 16, left: 16, right: 16),
                  child: Text(
                      '*Skeletal class III can either be associated with maxillary retrusions, mandibular protrusion or the combination of the two.'),
                ),
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: SelectableText(
                      'Reference: ISBI 2015 cephalometric challenge'),
                )
              ],
            ),
          );
        }),
      ),
    );
  }
}
