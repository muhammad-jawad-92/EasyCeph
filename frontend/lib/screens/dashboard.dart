import 'dart:math';

import 'package:fl_chart/fl_chart.dart';
import 'package:frontend/components/custom_appbar.dart';
import 'package:frontend/components/custom_body.dart';
import 'package:frontend/components/custom_drawer.dart';
import 'package:frontend/components/custom_navigation_rail.dart';
import 'package:frontend/components/drag_object.dart';
import 'package:frontend/screens/signin.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

// new updates made by Nabeel
// class DashboardScreen extends StatefulWidget {
//   const DashboardScreen({Key? key}) : super(key: key);

//   @override
//   State<DashboardScreen> createState() => _DashboardScreenState();
// }

// class _DashboardScreenState extends State<DashboardScreen> {
//   @override
//   Widget build(BuildContext context) {
//     return Column(s
//       mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//       crossAxisAlignment: CrossAxisAlignment.center,
//       children: [
//         Expanded(
//           flex: 1,
//           child: Align(
//             alignment: Alignment.bottomCenter,
//             child: Text(
//               "Good Morning, Dr. Example",
//               style: TextStyle(
//                   fontSize: 30,
//                   color: Theme.of(context).colorScheme.primary,
//                   fontWeight: FontWeight.bold),
//             ),
//           ),
//         ),
//         Expanded(
//           flex: 6,
//           child: Center(
//             child: SingleChildScrollView(
//               child: Wrap(
//                   direction: Axis.horizontal,
//                   //runAlignment: WrapAlignment.center,
//                   spacing: MediaQuery.of(context).size.width / 10,
//                   //spacing: 10,
//                   runSpacing: MediaQuery.of(context).size.width / 15,
//                   alignment: WrapAlignment.spaceEvenly,
//                   children: [
//                     Column(children: [
//                       Container(
//                         height: MediaQuery.of(context).size.height / 2,
//                         width: MediaQuery.of(context).size.height / 2,
//                         decoration: BoxDecoration(
//                           borderRadius: BorderRadius.circular(15),
//                           color: Color(0xFFEBB2FF),
//                           boxShadow: [
//                             BoxShadow(
//                               color: Colors.black.withOpacity(0.1),
//                               spreadRadius: 1,
//                               blurRadius: 1,
//                               offset:
//                                   Offset(0, 1), // changes position of shadow
//                             ),
//                           ],
//                         ),
//                         // color: Colors.white,
//                         // make a rounded rectange box and fit Piechart inside it
//                         child: Container(
//                           child: Image.asset(
//                             'assets/images/dashboard-pic-1.png',
//                           ),
//                         ),
//                       ),
//                       Text(
//                         'Total Patients',
//                         style: TextStyle(
//                           fontSize: 16,
//                           fontWeight: FontWeight.bold,
//                         ),
//                       ),
//                       Text("200 Patients",
//                           style: TextStyle(
//                               fontWeight: FontWeight.bold, color: Colors.grey)),
//                     ]),
//                     Column(children: [
//                       Container(
//                         height: MediaQuery.of(context).size.height / 2,
//                         width: MediaQuery.of(context).size.height / 2,
//                         decoration: BoxDecoration(
//                           borderRadius: BorderRadius.circular(15),
//                           color: Color(0xFFEBB2FF),
//                           boxShadow: [
//                             BoxShadow(
//                               color: Colors.black.withOpacity(0.1),
//                               spreadRadius: 1,
//                               blurRadius: 1,
//                               offset:
//                                   Offset(0, 1), // changes position of shadow
//                             ),
//                           ],
//                         ),
//                         // color: Colors.white,
//                         // make a rounded rectange box and fit Piechart inside it
//                         child: ClipRRect(
//                           borderRadius: BorderRadius.circular(20),
//                           child: PieChart(
//                             PieChartData(
//                               sections: data,
//                               centerSpaceRadius: 25,
//                             ),
//                           ),
//                         ),
//                       ),
//                     ]),
//                     Column(children: [
//                       Container(
//                         height: MediaQuery.of(context).size.height / 3.5,
//                         width: MediaQuery.of(context).size.height / 3.5,
//                         decoration: BoxDecoration(
//                           borderRadius: BorderRadius.circular(15),
//                           color: Color(0xFFEDF0FF),
//                         ),
//                         // color: Colors.white,
//                         // make a rounded rectange box and fit Piechart inside it
//                         child: ClipRRect(
//                           borderRadius: BorderRadius.circular(20),
//                           child: PieChart(
//                             PieChartData(
//                               sections: data,
//                               centerSpaceRadius: 50,
//                             ),
//                           ),
//                         ),
//                       )
//                     ])
//                   ]),
//             ),
//           ),
//         ),
//       ],
//     );
//   }
// }

// class DashboardScreen extends StatefulWidget {
//   const DashboardScreen({Key? key}) : super(key: key);

//   @override
//   State<DashboardScreen> createState() => _DashboardScreenState();
// }

// class _DashboardScreenState extends State<DashboardScreen> {
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       child: Row(
//           mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//           // space evenly
//           crossAxisAlignment: CrossAxisAlignment.start,

//           // crossAxisAlignment: CrossAxisAlignment.start,

//           children: [
//             const SizedBox(
//               width: 50,
//               // height: 100,
//             ),
//             Expanded(
//               flex: 2,
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   const SizedBox(
//                     width: 50,
//                     height: 100,
//                   ),
//                   CustomStatsCard(
//                     title: "Pending",
//                     value: "2000",
//                     color: Color(0xFFEBB2FF),
//                     image: Image.asset("assets/images/dashboard-pic-1.png"),
//                   ),
//                   // CustomStatsCard(
//                   //   title: "Ongoing",
//                   //   value: "2000",
//                   //   color: Color(0xFFFDBE90),
//                   //   image: Image.asset("assets/images/dashboard-pic-1.png"),
//                   // ),
//                   // CustomStatsCard(
//                   //     title: "Completed",
//                   //     value: "2000",
//                   //     color: Color(0xFFA385FA),
//                   //     image: Image.asset("assets/images/dashboard-pic-1.png"))
//                 ],
//               ),
//             ),
//             Expanded(
//               flex: 2,
//               child: Column(
//                 children: [
//                   const SizedBox(
//                     width: 50,
//                     height: 100,
//                   ),
//                   CustomStatsCard(
//                     title: "Total Patients",
//                     value: "2000",
//                     color: Color(0xFFEBB2FF),
//                     image: Image.asset("assets/images/dashboard-pic-1.png"),
//                   ),
//                 ],
//               ),
//             ),
//             Expanded(
//               flex: 2,
//               child: Column(
//                 children: [
//                   const SizedBox(
//                     width: 100,
//                     height: 100,
//                   ),
//                   CustomStatsCard(
//                     title: "Total Patients",
//                     value: "2000",
//                     color: Color(0xFFEBB2FF),
//                     image: Image.asset("assets/images/dashboard-pic-1.png"),
//                   ),
//                 ],
//               ),
//             ),
//             // Expanded(
//             //     child: SizedBox(
//             //   width: 100,
//             // ))
//           ]),
//     );
//   }
// }

// build custom stats card widget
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
                    "2000",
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

List<PieChartSectionData> data = [
  PieChartSectionData(
    color: Colors.blue,
    value: 10,
    title: 'Pending',
    titleStyle: TextStyle(
      color: Colors.white,
      fontSize: 12,
    ),
  ),
  PieChartSectionData(
    color: Colors.orange,
    value: 20,
    title: 'Ongoing',
    titleStyle: TextStyle(
      color: Colors.white,
      fontSize: 12,
    ),
  ),
  PieChartSectionData(
    color: Colors.green,
    value: 30,
    title: 'Completed',
    titleStyle: TextStyle(
      color: Colors.white,
      fontSize: 12,
    ),
  ),
];

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({Key? key}) : super(key: key);

  @override
  _DashboardScreenState createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  bool _sidebarOpen = false;
  final List<DataItem> _myData = List.generate(
      12,
      (index) => DataItem(
            x: index,
            y1: Random().nextInt(20) + Random().nextDouble(),
            y2: Random().nextInt(20) + Random().nextDouble(),
            y3: Random().nextInt(20) + Random().nextDouble(),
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
      // padding: EdgeInsets.only(bottom: 8),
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
                  "Welcome, Dr. Example",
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
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    Padding(
                      padding:
                          const EdgeInsets.only(left: 16, top: 24, bottom: 24),
                      child: Align(
                        alignment: Alignment.centerLeft,
                        child: Text(
                          "Current Treatment Statistics",
                          style: TextStyle(
                              fontWeight: FontWeight.bold, fontSize: 23),
                        ),
                      ),
                    ),
                    Wrap(
                      // direction: Axis.horizontal,
                      //runAlignment: WrapAlignment.center,
                      spacing: MediaQuery.of(context).size.width / 20,
                      //spacing: 10,
                      runSpacing: MediaQuery.of(context).size.width / 15,
                      alignment: WrapAlignment.spaceBetween,

                      children: [
                        // CustomStatsCard(
                        //   title: "Total Patients",
                        //   value: "2000",
                        //   color: Color(0xFFEBB2FF),
                        //   image: Image.asset("assets/images/dashboard-pic-1.png"),
                        // ),
                        FittedBox(
                          child: Container(
                            height: 300,
                            width: 300,
                            // decoration: BoxDecoration(
                            //   borderRadius: BorderRadius.circular(15),
                            //   color: Color.fromARGB(255, 190, 190, 190),
                            // ),
                            child: CustomStatsCard(
                              title: "Pending",
                              value: "2000",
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
                            // decoration: BoxDecoration(
                            //   borderRadius: BorderRadius.circular(15),
                            //   color: Color(0xFFEDF0FF),
                            // ),
                            child: CustomStatsCard(
                              title: "Ongoing",
                              value: "2000",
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
                            // decoration: BoxDecoration(
                            //   borderRadius: BorderRadius.circular(15),
                            //   color: Color(0xFFEDF0FF),
                            // ),
                            child: CustomStatsCard(
                              title: "Completed",
                              value: "2000",
                              color: Color(0xFFA385FA),
                              image: Image.asset(
                                  "assets/images/card-3-completed.png"),
                            ),
                          ),
                        ),

                        // Column(children: [
                        //   Container(
                        //     height: MediaQuery.of(context).size.height / 3.5,
                        //     width: MediaQuery.of(context).size.height / 3.5,
                        //     decoration: BoxDecoration(
                        //       borderRadius: BorderRadius.circular(15),
                        //       color: Color(0xFFEDF0FF),
                        //     ),
                        //     child: Image.asset(
                        //       'assets/images/dashboard-pic-2.png',
                        //       fit: BoxFit.contain,
                        //     ),
                        //   ),
                        //   Text(
                        //     'Pending Patients',
                        //     style: TextStyle(
                        //       fontSize: 16,
                        //       fontWeight: FontWeight.bold,
                        //     ),
                        //   ),
                        //   Text("20 Patients",
                        //       style: TextStyle(
                        //           fontWeight: FontWeight.bold, color: Colors.grey)),
                        // ]),
                        // Column(children: [
                        //   Container(
                        //     height: MediaQuery.of(context).size.height / 3.5,
                        //     width: MediaQuery.of(context).size.height / 3.5,
                        //     decoration: BoxDecoration(
                        //       borderRadius: BorderRadius.circular(15),
                        //       color: Color(0xFFEDF0FF),
                        //     ),
                        //     child: Image.asset(
                        //       'assets/images/dashboard-pic-3.png',
                        //       fit: BoxFit.contain,
                        //     ),
                        //   ),
                        //   Text(
                        //     'In-treatment Patients',
                        //     style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                        //   ),
                        //   Text("180 Patients",
                        //       style: TextStyle(
                        //           fontWeight: FontWeight.bold, color: Colors.grey)),
                        // ]),
                      ],
                    ),
                    Padding(
                      padding:
                          const EdgeInsets.only(left: 16, top: 24, bottom: 24),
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
                        FittedBox(
                          child: Container(
                              // color: Colors.red,
                              height: 300,
                              width: 300,
                              // height: MediaQuery.of(context).size.height / 2,
                              // width: MediaQuery.of(context).size.height / 2,
                              // decoration: BoxDecoration(
                              //   borderRadius: BorderRadius.circular(15),
                              //   color: Color(0xFFEBB2FF),
                              //   boxShadow: [
                              //     BoxShadow(
                              //       color: Colors.black.withOpacity(0.1),
                              //       spreadRadius: 1,
                              //       blurRadius: 1,
                              //       offset: Offset(
                              //           0, 1), // changes position of shadow
                              //     ),
                              //   ],
                              // ),

                              // decoration: BoxDecoration(
                              //   borderRadius: BorderRadius.circular(15),
                              //   color: Color(0xFFEDF0FF),
                              // ),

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
                                        "Patients by status",
                                        style: TextStyle(
                                            fontWeight: FontWeight.bold,
                                            fontSize: 20),
                                      ),
                                      Expanded(
                                        child: PieChart(
                                          PieChartData(
                                            sections: data,
                                            centerSpaceRadius: 25,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              )),
                        ),
                        FittedBox(
                          child: Container(
                              height: 500,
                              width: 900,
                              // decoration: BoxDecoration(
                              //   borderRadius: BorderRadius.circular(15),
                              //   color: Color(0xFFEDF0FF),
                              // ),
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
                                        "Patients per month",
                                        style: TextStyle(
                                            fontWeight: FontWeight.bold,
                                            fontSize: 20),
                                      ),
                                      Expanded(
                                        child: BarChart(BarChartData(
                                            // alignment: BarChartAlignment.end,
                                            borderData: FlBorderData(
                                                border: const Border(
                                              top: BorderSide.none,
                                              right: BorderSide.none,
                                              left: BorderSide(width: 1),
                                              bottom: BorderSide(width: 1),
                                            )),
                                            titlesData: FlTitlesData(
                                              bottomTitles: AxisTitles(
                                                sideTitles: SideTitles(
                                                  showTitles: true,
                                                  reservedSize: 28,
                                                  getTitlesWidget: bottomTitles,
                                                ),
                                              ),
                                              topTitles: AxisTitles(
                                                sideTitles: SideTitles(
                                                    showTitles: false),
                                              ),
                                              rightTitles: AxisTitles(
                                                sideTitles: SideTitles(
                                                    showTitles: false),
                                              ),
                                            ),
                                            groupsSpace: 3,
                                            barGroups: _myData
                                                .map((dataItem) =>
                                                    BarChartGroupData(
                                                        x: dataItem.x,
                                                        barRods: [
                                                          BarChartRodData(
                                                              toY: dataItem.y1,
                                                              width: 15,
                                                              color:
                                                                  Colors.amber),
                                                          // BarChartRodData(
                                                          //     toY: dataItem.y2, width: 15, color: Colors.red),
                                                          // BarChartRodData(
                                                          //     toY: dataItem.y3, width: 15, color: Colors.blue),
                                                        ]))
                                                .toList())),
                                      ),
                                    ],
                                  ),
                                ),
                              )),
                        ),
                      ],
                    )
                  ],
                ),
              ),
            ),
          ),
          // SizedBox(
          //   width: double.infinity,
          // ),
          // Expanded(
          //   flex: 6,
          //   child: Row(
          //     children: [
          //       Column(children: [
          //         Container(
          //           height: MediaQuery.of(context).size.height / 2,
          //           width: MediaQuery.of(context).size.height / 2,
          //           decoration: BoxDecoration(
          //             borderRadius: BorderRadius.circular(15),
          //             color: Color(0xFFEBB2FF),
          //             boxShadow: [
          //               BoxShadow(
          //                 color: Colors.black.withOpacity(0.1),
          //                 spreadRadius: 1,
          //                 blurRadius: 1,
          //                 offset: Offset(0, 1), // changes position of shadow
          //               ),
          //             ],
          //           ),
          //           // color: Colors.white,
          //           // make a rounded rectange box and fit Piechart inside it
          //           child:
          //         ),
          //       ]),
          //     ],
          //   ),
          // ),
          // PieChart(
        ],
      ),
    );
  }
}

class DataItem {
  int x;
  double y1;
  double y2;
  double y3;
  DataItem(
      {required this.x, required this.y1, required this.y2, required this.y3});
}
