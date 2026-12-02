class RobotRoute {
  const RobotRoute(this.file, this.label, this.description, this.waypoints);

  final String file;
  final String label;
  final String description;
  final List<RouteStep> waypoints;
}

class RouteStep {
  const RouteStep(this.title, this.detail, {this.action = false});

  final String title;
  final String detail;
  final bool action;
}
