import '../models/robot_route.dart';

// Display-only reference: swerve_robot/saved_waypoints and docs/OPERATIONS.md.
// Filenames are stable IDs; descriptive labels can change without losing selection.
const robotRoutes = [
  RobotRoute(
    'first.yaml',
    'Pickup & drop-off',
    'Skyblock, Earthblock, ramp, drop-off.',
    [
      RouteStep('Initial approach', 'Hold starting heading.'),
      RouteStep(
        'Skyblock pickup',
        'Align · RT to pick up · RT after success.',
        action: true,
      ),
      RouteStep('Approach Earthblock', 'Follow the pickup heading.'),
      RouteStep(
        'Earthblock pickup',
        'Boundary pickup · RT after success.',
        action: true,
      ),
      RouteStep(
        'Ramp alignment',
        'Stop, turn and align · RT to continue.',
        action: true,
      ),
      RouteStep('Ramp crossing', 'Continue to drop-off.'),
      RouteStep(
        'Drop-off',
        'Turn · Unload manually · Confirm with RT.',
        action: true,
      ),
    ],
  ),
  RobotRoute(
    'skyblock.yaml',
    'Skyblock pickup',
    'Skyblock pickup, then ramp exit.',
    [
      RouteStep('Initial approach', 'Move to the starting position.'),
      RouteStep('Transit to corner', 'Continue to the corner.'),
      RouteStep('Skyblock approach', 'Follow the pickup heading.'),
      RouteStep(
        'Skyblock pickup',
        'Align · RT to pick up · RT after success.',
        action: true,
      ),
      RouteStep('Return leg', 'Leave the pickup area.'),
      RouteStep('Ramp approach', 'Follow the ramp heading.'),
      RouteStep(
        'Ramp alignment',
        'Check alignment · RT to continue.',
        action: true,
      ),
      RouteStep('Final waypoint', 'Stop and finish.'),
    ],
  ),
  RobotRoute(
    'earth.yaml',
    'Earthblock pickup',
    'Boundary Earthblock pickup and exit.',
    [
      RouteStep('Initial approach', 'Move to the starting position.'),
      RouteStep(
        'Earthblock pickup',
        'Align for pickup · RT after success.',
        action: true,
      ),
      RouteStep('Final waypoint', 'Finish the turn and stop.'),
    ],
  ),
  RobotRoute(
    'full.yaml',
    'Earthblock then Skyblock',
    'Earthblock, Skyblock, ramp exit.',
    [
      RouteStep('Initial approach', 'Move to the starting position.'),
      RouteStep(
        'Earthblock pickup',
        'Boundary pickup · RT after success.',
        action: true,
      ),
      RouteStep('Skyblock approach', 'Follow the pickup heading.'),
      RouteStep(
        'Skyblock pickup',
        'Align · RT to pick up · RT after success.',
        action: true,
      ),
      RouteStep('Return leg', 'Leave the pickup area.'),
      RouteStep('Ramp approach', 'Follow the ramp heading.'),
      RouteStep(
        'Ramp alignment',
        'Check alignment · RT to continue.',
        action: true,
      ),
      RouteStep('Final waypoint', 'Stop and finish.'),
    ],
  ),
];
