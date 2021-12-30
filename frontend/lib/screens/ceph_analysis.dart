import 'package:flutter/material.dart';
import 'package:frontend/components/custom_appbar.dart';
import 'package:frontend/components/custom_drawer.dart';
import 'package:frontend/components/drag_object.dart';

class CephAnalysisScreen extends StatefulWidget {
  const CephAnalysisScreen({Key? key}) : super(key: key);

  @override
  _CephAnalysisScreenState createState() => _CephAnalysisScreenState();
}

class _CephAnalysisScreenState extends State<CephAnalysisScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: generateAppBar(),
      drawer: CustomDrawer(),
      body: Container(
        width: 500,
        height: 500,
        child: DragObject(),
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage("assets/images/ceph.jpg"),
            fit: BoxFit.cover,
          ),
        ),
      ),
    );
  }
}
