// import 'dart:async';
// import 'dart:math' show pi;
// import 'package:flutter/material.dart';
// import 'package:flutter_svg/svg.dart';
// import 'package:geolocator/geolocator.dart';
// import 'package:prayertime/common/widgets/loading.dart';
// import 'package:prayertime/views/tab_views/quibla/loction_error.dart';
// import 'package:flutter_qiblah_plus/flutter_qiblah_plus.dart'; // <--- UTILISE CELLE-CI
//
// // IMPORTANT : Utilise bien cet import
//
//
// class QiblahCompass extends StatefulWidget {
//   @override
//   _QiblahCompassState createState() => _QiblahCompassState();
// }
//
// class _QiblahCompassState extends State<QiblahCompass> {
//   // 1. Changement : LocationStatus -> QiblahLocationStatus
//   final _locationStreamController =
//   StreamController<QiblahLocationStatus>.broadcast();
//
//   get stream => _locationStreamController.stream;
//
//   @override
//   void initState() {
//     _checkLocationStatus();
//     super.initState();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       alignment: Alignment.center,
//       padding: const EdgeInsets.all(8.0),
//       child: StreamBuilder(
//         stream: stream,
//         // 2. Changement : LocationStatus -> QiblahLocationStatus
//         builder: (context, AsyncSnapshot<QiblahLocationStatus> snapshot) {
//           if (snapshot.connectionState == ConnectionState.waiting)
//             return LoadingIndicator();
//
//           if (snapshot.hasData && snapshot.data!.enabled == true) {
//             switch (snapshot.data!.status) {
//               case LocationPermission.always:
//               case LocationPermission.whileInUse:
//                 return QiblahCompassWidget();
//
//               case LocationPermission.denied:
//                 return LocationErrorWidget(
//                   error: "Location service permission denied",
//                   callback: _checkLocationStatus,
//                 );
//               case LocationPermission.deniedForever:
//                 return LocationErrorWidget(
//                   error: "Location service Denied Forever !",
//                   callback: _checkLocationStatus,
//                 );
//               default:
//                 return const SizedBox();
//             }
//           } else {
//             return LocationErrorWidget(
//               error: "Please enable Location service",
//               callback: _checkLocationStatus,
//             );
//           }
//         },
//       ),
//     );
//   }
//
//   Future<void> _checkLocationStatus() async {
//     // 3. Changement : FlutterQiblah -> FlutterQiblahPlus
//     final locationStatus = await FlutterQiblahPlus.checkLocationStatus();
//     if (locationStatus.enabled &&
//         locationStatus.status == LocationPermission.denied) {
//       await FlutterQiblahPlus.requestPermissions();
//       final s = await FlutterQiblahPlus.checkLocationStatus();
//       _locationStreamController.sink.add(s);
//     } else {
//       _locationStreamController.sink.add(locationStatus);
//     }
//   }
//
//   @override
//   void dispose() {
//     _locationStreamController.close();
//     // 4. Changement : On ne dispose plus via FlutterQiblah() direct,
//     // le plugin gère son cycle de vie ou utilise FlutterQiblahPlus().dispose()
//     super.dispose();
//   }
// }
//
// class QiblahCompassWidget extends StatelessWidget {
//   final _compassSvg = SvgPicture.asset('images/160863q.svg', color: Colors.purple[900]);
//   final _needleSvg = SvgPicture.asset(
//     'images/needleKaaba.svg',
//     color: Colors.blue[900],
//     fit: BoxFit.contain,
//     height: 300,
//     alignment: Alignment.center,
//   );
//
//   @override
//   Widget build(BuildContext context) {
//     return StreamBuilder(
//       // 5. Changement : FlutterQiblah -> FlutterQiblahPlus
//       stream: FlutterQiblahPlus.qiblahStream,
//       builder: (_, AsyncSnapshot<QiblahDirection> snapshot) {
//         if (snapshot.connectionState == ConnectionState.waiting)
//           return LoadingIndicator();
//
//         if (snapshot.hasError) return Text("Error: ${snapshot.error}");
//
//         final qiblahDirection = snapshot.data!;
//
//         return CircleAvatar(
//           radius: 150,
//           backgroundColor: Colors.transparent, // Correction visuelle mineure
//           child: Stack(
//             alignment: Alignment.center,
//             children: <Widget>[
//               Transform.rotate(
//                 angle: (qiblahDirection.direction * (pi / 180) * -1),
//                 child: _compassSvg,
//               ),
//               Transform.rotate(
//                 angle: (qiblahDirection.qiblah * (pi / 180) * -1),
//                 alignment: Alignment.center,
//                 child: _needleSvg,
//               ),
//               Positioned(
//                 bottom: 8,
//                 child: Text("${qiblahDirection.offset.toStringAsFixed(3)}°"),
//               )
//             ],
//           ),
//         );
//       },
//     );
//   }
// }