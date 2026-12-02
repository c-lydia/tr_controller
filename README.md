# TR Controller

Flutter UI prototype for an Android phone in landscape: Connect, robot state cards, a route selector, and two waypoint columns.

Connect shows sample states only. Live robot communication is not implemented. Routes and state names follow the sibling `swerve_robot` project.

## Run

```bash
flutter run
```

For a browser preview, use `flutter run -d chrome`.

## Robot states

Display these exact names:

| Card | States |
| --- | --- |
| Mobility | `IDLE`, `MANUAL`, `SEMI_AUTO`, `STOPPED` |
| Navigation | `WAITING`, `NAVIGATING`, `NAVIGATED`, `FAULT` |
| Earthblock | `INIT`, `IDLE`, `CATCHING`, `CATCHED`, `DROPPING`, `DROPPED`, `DONE` |
| Skyblock | `INIT`, `IDLE`, `CATCHING`, `CATCHED`, `LIFTED`, `DROPPING`, `DROPPED`, `DONE` |

Disconnected cards show `—`. For future live data, use `Unknown` when a state is missing or unrecognized. The robot publishes state information on `/piseth_debug`: `log_a` contains robot/mechanism names; `log_b` contains navigation values or contextual messages. These will need an adapter before display.

## Files

- `lib/widgets/waypoint_mission.dart`: screen layout
- `lib/screens/homepage.dart`: prototype interactions
- `lib/data/robot_routes.dart`: route descriptions
- `lib/theme/app_theme.dart`: colors and theme
