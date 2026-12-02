import 'package:flutter/material.dart';

import '../data/robot_routes.dart';
import '../widgets/waypoint_mission.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  String _routeFile = robotRoutes.first.file;
  bool _connected = false;

  @override
  Widget build(BuildContext context) => WaypointMission(
    route: robotRoutes.firstWhere(
      (route) => route.file == _routeFile,
      orElse: () => robotRoutes.first,
    ),
    connected: _connected,
    onConnect: () => setState(() => _connected = !_connected),
    onSelect: (value) => setState(() => _routeFile = value),
  );
}
