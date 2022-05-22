import 'dart:html';

import 'package:frontend/components/custom_appbar.dart';
import 'package:frontend/components/custom_body.dart';
import 'package:frontend/components/custom_drawer.dart';
import 'package:frontend/components/custom_navigation_rail.dart';
import 'package:frontend/components/drag_object.dart';
import 'package:frontend/screens/ceph_analysis.dart';
import 'package:frontend/screens/signin.dart';
import 'dart:math';
import 'package:fl_chart/fl_chart.dart';
import 'package:frontend/components/indicator.dart';
import 'package:flutter/material.dart';
import 'package:frontend/services/database.dart';
import 'package:frontend/services/procedures.dart';

class CustomStatsCard extends StatelessWidget {
  final String title;
  final String value;
  final Color color;
  final Image image;

  const CustomStatsCard(
      {Key? key,
      required this.title,
      required this.value,
      required this.color,
      required this.image})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      color: color,
      elevation: 10,
      // shadowColor: Colors.black.withOpacity(0.1),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Padding(
            padding: const EdgeInsets.only(bottom: 9, left: 14),
            child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  image,
                  const SizedBox(height: 5),
                  Spacer(),
                  Text(
                    value,
                    style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.white),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    title,
                    style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.white),
                  ),
                ]),
          ),
        ],
      ),
    );
  }
}

class DashboardScreen extends StatefulWidget {
  Function changeScreenCallback;
  DashboardScreen({Key? key, required Function this.changeScreenCallback})
      : super(key: key);

  @override
  _DashboardScreenState createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  // bool _sidebarOpen = false;
  DatabaseService db = new DatabaseService();
  int pendingCount = 0;
  int ongoingCount = 0;
  int completedCount = 0;

  Map patientCount = {};
  late Future<Map> stats;
  late Future<Map> patientsByMonth;
  int touchedIndex = -1;
  ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    // this.stats = db.getDoctorStats();
    this.stats = db.getDoctorStats();
    this.patientsByMonth = db.getMonthlyPatientCount();
    patientsByMonth.then((value) {
      setState(() {
        patientCount = value;
      });
    });
  }

  List<DataItem> _generateBarGraphData() {
    List<DataItem> list = [];
    int count = 0;
    for (MapEntry<dynamic, dynamic> entry in patientCount.entries) {
      list.add(DataItem(
        x: count,
        y1: entry.value,
      ));
      count += 1;
    }
    return list;
  }

  final List<DataItem> _myData = List.generate(
      12,
      (index) => DataItem(
            x: index,
            y1: Random().nextInt(20) + Random().nextDouble(),
          ));

  Widget bottomTitles(double value, TitleMeta meta) {
    const style = TextStyle(color: Color(0xff939393), fontSize: 10);
    String text;
    switch (value.toInt()) {
      case 0:
        text = 'Jan';
        break;
      case 1:
        text = 'Feb';
        break;
      case 2:
        text = 'Mar';
        break;
      case 3:
        text = 'Apr';
        break;
      case 4:
        text = 'May';
        break;
      case 5:
        text = 'Jun';
        break;
      case 6:
        text = 'Jul';
        break;
      case 7:
        text = 'Aug';
        break;
      case 8:
        text = 'Sep';
        break;
      case 9:
        text = 'Oct';
        break;
      case 10:
        text = 'Nov';
        break;
      case 11:
        text = 'Dec';
        break;
      default:
        text = '';
        break;
    }
    return Center(child: Text(text, style: style));
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Expanded(
            flex: 1,
            child: Align(
              alignment: Alignment.bottomLeft,
              child: Padding(
                padding: const EdgeInsets.only(left: 16),
                child: Text(
                  "Good Morning, ${window.localStorage['name'] ?? ""}",
                  style: TextStyle(
                      fontSize: 30,
                      color: Theme.of(context).colorScheme.primary,
                      fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ),
          Expanded(
            flex: 6,
            child: Center(
              child: Scrollbar(
                controller: _scrollController,
                isAlwaysShown: true,
                trackVisibility: true,
                child: SingleChildScrollView(
                  controller: _scrollController,
                  child: Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(
                            left: 16, top: 24, bottom: 24),
                        child: Align(
                          alignment: Alignment.centerLeft,
                          child: Text(
                            "Current Treatment Statistics",
                            style: TextStyle(
                                fontWeight: FontWeight.bold, fontSize: 23),
                          ),
                        ),
                      ),
                      FutureBuilder<dynamic>(
                          future: this.stats,
                          builder: (BuildContext context,
                              AsyncSnapshot<dynamic> snapshot) {
                            if (snapshot.hasData) {
                              pendingCount = snapshot.data["Pending"];
                              ongoingCount = snapshot.data["Ongoing"];
                              completedCount = snapshot.data["Completed"];

                              return Wrap(
                                spacing: MediaQuery.of(context).size.width / 20,
                                runSpacing:
                                    MediaQuery.of(context).size.width / 15,
                                alignment: WrapAlignment.spaceBetween,
                                children: [
                                  FittedBox(
                                    child: Container(
                                      height: 300,
                                      width: 300,
                                      child: CustomStatsCard(
                                        title: "Pending",
                                        value: pendingCount.toString(),
                                        color: Color(0xFFEBB2FF),
                                        image: Image.asset(
                                            "assets/images/dashboard-pic-1.png"),
                                      ),
                                    ),
                                  ),
                                  FittedBox(
                                    child: Container(
                                      height: 300,
                                      width: 300,
                                      child: CustomStatsCard(
                                        title: "Ongoing",
                                        value: ongoingCount.toString(),
                                        color: Color(0xFFFDBE90),
                                        image: Image.asset(
                                            "assets/images/card-2-ongoing.png"),
                                      ),
                                    ),
                                  ),
                                  FittedBox(
                                    child: Container(
                                      height: 300,
                                      width: 300,
                                      child: CustomStatsCard(
                                        title: "Completed",
                                        value: completedCount.toString(),
                                        color: Color(0xFFA385FA),
                                        image: Image.asset(
                                            "assets/images/card-3-completed.png"),
                                      ),
                                    ),
                                  ),
                                ],
                              );
                            }
                            if (snapshot.connectionState ==
                                ConnectionState.waiting) {
                              return Center(child: CircularProgressIndicator());
                            }
                            return Center(
                              child: CircularProgressIndicator(),
                            );
                          }),
                      Padding(
                        padding: const EdgeInsets.only(
                            left: 16, top: 24, bottom: 24),
                        child: Align(
                          alignment: Alignment.centerLeft,
                          child: Text(
                            "Visual Statistics",
                            style: TextStyle(
                                fontWeight: FontWeight.bold, fontSize: 23),
                          ),
                        ),
                      ),
                      Wrap(
                        spacing: MediaQuery.of(context).size.width / 20,
                        //spacing: 10,
                        runSpacing: MediaQuery.of(context).size.width / 15,
                        alignment: WrapAlignment.spaceBetween,
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(bottom: 16.0),
                            child: FittedBox(
                              child: Container(
                                  // color: Colors.red,
                                  height: 370,
                                  width: 370,
                                  child: Card(
                                    margin: EdgeInsets.zero,
                                    elevation: 10,
                                    shape: RoundedRectangleBorder(
                                        borderRadius:
                                            BorderRadius.circular(24)),
                                    child: Padding(
                                      padding: const EdgeInsets.all(24.0),
                                      child: Column(
                                        children: [
                                          Text(
                                            "Patients by Status",
                                            style: TextStyle(
                                                fontWeight: FontWeight.bold,
                                                fontSize: 24),
                                          ),
                                          Expanded(
                                            child: FutureBuilder<dynamic>(
                                                future: this.stats,
                                                builder: (BuildContext context,
                                                    AsyncSnapshot<dynamic>
                                                        snapshot) {
                                                  if (snapshot.hasData) {
                                                    pendingCount = snapshot
                                                        .data["Pending"];
                                                    ongoingCount = snapshot
                                                        .data["Ongoing"];
                                                    completedCount = snapshot
                                                        .data["Completed"];

                                                    return (pendingCount == 0 &&
                                                            ongoingCount == 0 &&
                                                            completedCount == 0)
                                                        ? Container()
                                                        : PieChart(
                                                            PieChartData(
                                                              pieTouchData: PieTouchData(
                                                                  touchCallback:
                                                                      (FlTouchEvent
                                                                              event,
                                                                          pieTouchResponse) {
                                                                setState(() {
                                                                  if (!event
                                                                          .isInterestedForInteractions ||
                                                                      pieTouchResponse ==
                                                                          null ||
                                                                      pieTouchResponse
                                                                              .touchedSection ==
                                                                          null) {
                                                                    touchedIndex =
                                                                        -1;
                                                                    return;
                                                                  }
                                                                  touchedIndex =
                                                                      pieTouchResponse
                                                                          .touchedSection!
                                                                          .touchedSectionIndex;
                                                                });
                                                              }),
                                                              sections:
                                                                  showingSections(),
                                                              centerSpaceRadius:
                                                                  50,
                                                            ),
                                                          );
                                                  }
                                                  if (snapshot
                                                          .connectionState ==
                                                      ConnectionState.waiting) {
                                                    return Center(
                                                        child:
                                                            CircularProgressIndicator());
                                                  }
                                                  return Center(
                                                    child:
                                                        CircularProgressIndicator(),
                                                  );
                                                }),
                                          ),
                                          Column(
                                            mainAxisSize: MainAxisSize.max,
                                            mainAxisAlignment:
                                                MainAxisAlignment.end,
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: const <Widget>[
                                              Indicator(
                                                color: Color.fromARGB(
                                                    255, 236, 156, 6),
                                                text: 'Pending',
                                                isSquare: true,
                                              ),
                                              SizedBox(
                                                height: 4,
                                              ),
                                              Indicator(
                                                color: Color.fromARGB(
                                                    255, 230, 226, 20),
                                                text: 'Ongoing',
                                                isSquare: true,
                                              ),
                                              SizedBox(
                                                height: 4,
                                              ),
                                              Indicator(
                                                color: Colors.green,
                                                text: 'Completed',
                                                isSquare: true,
                                              ),
                                              SizedBox(
                                                height: 4,
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ),
                                  )),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.only(bottom: 16.0),
                            child: FittedBox(
                              child: Container(
                                height: 370,
                                width: 370,
                                child: Card(
                                  margin: EdgeInsets.zero,
                                  elevation: 10,
                                  shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(24)),
                                  child: Padding(
                                    padding: const EdgeInsets.all(24.0),
                                    child: Column(
                                      children: [
                                        Text(
                                          "Patients Per Month",
                                          style: TextStyle(
                                              fontWeight: FontWeight.bold,
                                              fontSize: 24),
                                        ),
                                        SizedBox(
                                          height: 10,
                                        ),
                                        Expanded(
                                          child: FutureBuilder<dynamic>(
                                              future: patientsByMonth,
                                              builder: (BuildContext context,
                                                  AsyncSnapshot<dynamic>
                                                      snapshot) {
                                                if (snapshot.hasData) {
                                                  return BarChart(BarChartData(
                                                      borderData: FlBorderData(
                                                          border: const Border(
                                                        top: BorderSide.none,
                                                        right: BorderSide.none,
                                                        left: BorderSide(
                                                            width: 1),
                                                        bottom: BorderSide(
                                                            width: 1),
                                                      )),
                                                      titlesData: FlTitlesData(
                                                        bottomTitles:
                                                            AxisTitles(
                                                          sideTitles:
                                                              SideTitles(
                                                            showTitles: true,
                                                            reservedSize: 28,
                                                            getTitlesWidget:
                                                                bottomTitles,
                                                          ),
                                                        ),
                                                        topTitles: AxisTitles(
                                                          sideTitles:
                                                              SideTitles(
                                                                  showTitles:
                                                                      false),
                                                        ),
                                                        rightTitles: AxisTitles(
                                                          sideTitles:
                                                              SideTitles(
                                                                  showTitles:
                                                                      false),
                                                        ),
                                                        leftTitles: AxisTitles(
                                                          sideTitles:
                                                              SideTitles(
                                                                  showTitles:
                                                                      true,
                                                                  interval: 1),
                                                        ),
                                                      ),
                                                      groupsSpace: 1,
                                                      barGroups:
                                                          _generateBarGraphData()
                                                              .map((dataItem) =>
                                                                  BarChartGroupData(
                                                                      x: dataItem
                                                                          .x,
                                                                      barRods: [
                                                                        BarChartRodData(
                                                                            toY: dataItem
                                                                                .y1,
                                                                            width:
                                                                                10,
                                                                            color:
                                                                                Colors.blue),
                                                                      ]))
                                                              .toList()));
                                                }
                                                if (snapshot.hasError) {
                                                  return Text(
                                                      'Error: ${snapshot.error}');
                                                } else {
                                                  return Center(
                                                      child:
                                                          CircularProgressIndicator());
                                                }
                                              }),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.only(bottom: 16.0),
                            child: FittedBox(
                              child: Container(
                                height: 370,
                                width: 370,
                                child: Card(
                                  margin: EdgeInsets.zero,
                                  elevation: 10,
                                  shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(24)),
                                  child: Padding(
                                    padding: const EdgeInsets.all(24.0),
                                    child: Column(
                                      children: [
                                        Text(
                                          "Patients Treated",
                                          style: TextStyle(
                                              fontWeight: FontWeight.bold,
                                              fontSize: 24),
                                        ),
                                        SizedBox(
                                          height: 10,
                                        ),
                                        Expanded(
                                          child: FutureBuilder<dynamic>(
                                              future: this.stats,
                                              builder: (BuildContext context,
                                                  AsyncSnapshot<dynamic>
                                                      snapshot) {
                                                if (snapshot.hasData) {
                                                  int total_patients = snapshot
                                                          .data["Pending"] +
                                                      snapshot.data["Ongoing"] +
                                                      snapshot
                                                          .data["Completed"];

                                                  return Column(
                                                    children: [
                                                      Image.asset(
                                                        "assets/images/avatar-${window.localStorage['avatar'] ?? 'none'}.png",
                                                        fit: BoxFit.contain,
                                                      ),
                                                      SizedBox(
                                                        height: 8,
                                                      ),
                                                      Text(
                                                        total_patients
                                                            .toString(),
                                                        style: TextStyle(
                                                            fontSize: 32,
                                                            fontWeight:
                                                                FontWeight
                                                                    .bold),
                                                      ),
                                                      SizedBox(
                                                        height: 8,
                                                      ),
                                                      Text(
                                                        "Patients treated successfully!",
                                                        style: TextStyle(
                                                          fontSize: 18,
                                                        ),
                                                      ),
                                                      SizedBox(
                                                        height: 8,
                                                      ),
                                                      Image.asset(
                                                        "assets/images/chart-graphic.png",
                                                        fit: BoxFit.contain,
                                                      ),
                                                    ],
                                                  );
                                                }
                                                if (snapshot.hasError) {
                                                  return Text(
                                                      'Error: ${snapshot.error}');
                                                } else {
                                                  return Center(
                                                      child:
                                                          CircularProgressIndicator());
                                                }
                                              }),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                          // add space after the wodget at bottom

                          // Padding(padding: EdgeInsets.only(bottom: 20)),
                        ],
                      ),
                      Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Stack(
                            alignment: AlignmentDirectional.bottomCenter,
                            children: [
                              Container(
                                decoration: BoxDecoration(
                                    color:
                                        Theme.of(context).colorScheme.primary,
                                    borderRadius: BorderRadius.circular(24)),
                                width: scrWidth(context) * 0.8,
                                height: scrHeight(context) * 0.2,
                                child: Center(
                                  child: Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: Text(
                                      "Try our AI based cephalometric analyis software to get immediate results and without the manual labor of labelling each ceph point.",
                                      style: TextStyle(
                                          color: Colors.white, fontSize: 18),
                                    ),
                                  ),
                                ),
                              ),
                              ElevatedButton(
                                  style: ButtonStyle(
                                    backgroundColor:
                                        MaterialStateProperty.all<Color>(
                                            Colors.white),
                                    foregroundColor: MaterialStateProperty.all<
                                            Color>(
                                        Theme.of(context).colorScheme.primary),
                                  ),
                                  onPressed: () {
                                    widget.changeScreenCallback(
                                        CephAnalysisScreen());
                                  },
                                  child: Text('Try Ceph AI Predictor'))
                            ]),
                      )
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  List<PieChartSectionData> showingSections() {
    return List.generate(3, (i) {
      final isTouched = i == touchedIndex;
      final fontSize = isTouched ? 20.0 : 12.0;
      final radius = isTouched ? 60.0 : 50.0;
      switch (i) {
        case 0:
          return PieChartSectionData(
            color: Color.fromARGB(255, 236, 156, 6),
            value: pendingCount.toDouble(),
            title: 'Pending',
            radius: radius,
            titleStyle: TextStyle(
                fontSize: fontSize,
                fontWeight: FontWeight.bold,
                color: const Color(0xffffffff)),
          );
        case 1:
          return PieChartSectionData(
            color: const Color(0xfff8b250),
            value: ongoingCount.toDouble(),
            title: 'Ongoing',
            radius: radius,
            titleStyle: TextStyle(
                fontSize: fontSize,
                fontWeight: FontWeight.bold,
                color: const Color(0xffffffff)),
          );
        case 2:
          return PieChartSectionData(
            color: Colors.green,
            value: completedCount.toDouble(),
            title: 'Completed',
            radius: radius,
            titleStyle: TextStyle(
                fontSize: fontSize,
                fontWeight: FontWeight.bold,
                color: const Color(0xffffffff)),
          );

        default:
          throw Error();
      }
    });
  }
}

class DataItem {
  int x;
  double y1;

  DataItem({required this.x, required this.y1});
}

// List<PieChartSectionData> data = [
//   PieChartSectionData(
//     color: Color.fromARGB(255, 236, 156, 6),
//     value: pendingCount.toDouble(),
//     title: 'Pending',
//     titleStyle: TextStyle(
//       color: Colors.white,
//       fontSize: 10,
//     ),
//   ),
//   PieChartSectionData(
//     color: Color.fromARGB(255, 230, 226, 20),
//     value: ongoingCount.toDouble(),
//     title: 'Ongoing',
//     titleStyle: TextStyle(
//       color: Colors.white,
//       fontSize: 10,
//     ),
//   ),
//   PieChartSectionData(
//     color: Colors.green,
//     value: completedCount.toDouble(),
//     title: 'Completed',
//     titleStyle: TextStyle(
//       color: Colors.white,
//       fontSize: 10,
//     ),
//   ),
// ];
