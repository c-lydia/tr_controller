import 'package:flutter/material.dart';

import '../data/robot_routes.dart';
import '../models/robot_route.dart';
import '../theme/app_theme.dart';

/// A compact phone prototype with two fixed waypoint columns. Connect only changes the displayed demo state.
class WaypointMission extends StatelessWidget {
  const WaypointMission({
    super.key,
    required this.route,
    required this.connected,
    required this.onConnect,
    required this.onSelect,
  });

  final RobotRoute route;
  final bool connected;
  final VoidCallback onConnect;
  final ValueChanged<String> onSelect;

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      toolbarHeight: MediaQuery.orientationOf(context) == Orientation.landscape
          ? 48
          : 56,
      backgroundColor: AppColors.background,
      surfaceTintColor: Colors.transparent,
      title: const Text(
        'TR Controller',
        style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
        overflow: TextOverflow.ellipsis,
      ),
      actions: [
        TextButton.icon(
          onPressed: onConnect,
          icon: Icon(connected ? Icons.link : Icons.link_off, size: 16),
          label: Text(
            connected ? 'Disconnect' : 'Connect',
            style: const TextStyle(fontSize: 16),
          ),
        ),
        const SizedBox(width: 8),
      ],
    ),
    body: SafeArea(
      top: false,
      child: LayoutBuilder(
        builder: (context, constraints) {
          final landscape =
              constraints.maxWidth >= 600 &&
              constraints.maxWidth > constraints.maxHeight;
          if (landscape) {
            return Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                SizedBox(
                  width: (constraints.maxWidth * .34).clamp(260.0, 320.0),
                  child: _panel(_overview(context)),
                ),
                const VerticalDivider(width: 1, color: AppColors.border),
                Expanded(child: _panel(_waypoints())),
              ],
            );
          }
          return Column(
            children: [
              Expanded(flex: 4, child: _panel(_overview(context))),
              Expanded(flex: 6, child: _panel(_waypoints())),
            ],
          );
        },
      ),
    ),
  );

  Widget _panel(List<Widget> children) => Padding(
    padding: const EdgeInsets.fromLTRB(16, 4, 16, 12),
    child: LayoutBuilder(
      builder: (context, constraints) => Align(
        alignment: Alignment.topLeft,
        child: FittedBox(
          fit: BoxFit.scaleDown,
          alignment: Alignment.topLeft,
          child: SizedBox(
            width: constraints.maxWidth,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: children,
            ),
          ),
        ),
      ),
    ),
  );

  List<Widget> _overview(BuildContext context) => [
    Text(
      connected
          ? 'Demo connected · UI prototype'
          : 'Not connected · UI prototype',
      style: const TextStyle(color: AppColors.muted, fontSize: 10),
    ),
    const SizedBox(height: 10),
    _states(context),
    const SizedBox(height: 20),
    const Text(
      'WAYPOINT FILE',
      style: TextStyle(
        color: AppColors.muted,
        fontSize: 10,
        letterSpacing: 1.2,
      ),
    ),
    const SizedBox(height: 6),
    _routeSelector(),
    const SizedBox(height: 8),
    Text(
      route.description,
      style: const TextStyle(color: AppColors.muted, fontSize: 12, height: 1.4),
    ),
  ];

  List<Widget> _waypoints() => [
    Row(
      children: [
        const Expanded(
          child: Text(
            'Waypoints',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
          ),
        ),
        Text(
          '${route.waypoints.length} steps',
          style: const TextStyle(color: AppColors.muted, fontSize: 11),
        ),
      ],
    ),
    const SizedBox(height: 6),
    Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (var column = 0; column < 2; column++) ...[
          if (column > 0) const SizedBox(width: 16),
          Expanded(
            child: Column(
              key: ValueKey('waypoint-column-$column'),
              mainAxisSize: MainAxisSize.min,
              children: [
                for (
                  var index = column * ((route.waypoints.length + 1) ~/ 2);
                  index < (column + 1) * ((route.waypoints.length + 1) ~/ 2) &&
                      index < route.waypoints.length;
                  index++
                )
                  _step(index),
              ],
            ),
          ),
        ],
      ],
    ),
  ];

  Widget _states(BuildContext context) => LayoutBuilder(
    builder: (context, constraints) {
      final columns =
          constraints.maxWidth >= 400 &&
              MediaQuery.textScalerOf(context).scale(10) < 14
          ? 4
          : 2;
      final width = (constraints.maxWidth - (columns - 1) * 6) / columns;
      return Wrap(
        spacing: 6,
        runSpacing: 6,
        children: [
          for (final entry in {
            'Mobility': 'IDLE',
            'Navigation': 'WAITING',
            'Earthblock': 'IDLE',
            'Skyblock': 'IDLE',
          }.entries)
            Container(
              width: width,
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    entry.key,
                    style: const TextStyle(
                      color: AppColors.muted,
                      fontSize: 11,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    connected ? entry.value : '—',
                    style: TextStyle(
                      color: connected ? AppColors.text : AppColors.muted,
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
        ],
      );
    },
  );

  Widget _routeSelector() => Container(
    padding: const EdgeInsets.symmetric(horizontal: 12),
    decoration: BoxDecoration(
      color: AppColors.surface,
      borderRadius: BorderRadius.circular(10),
      border: Border.all(color: AppColors.border),
    ),
    child: DropdownButtonHideUnderline(
      child: DropdownButton<String>(
        value: route.file,
        isExpanded: true,
        itemHeight: null,
        dropdownColor: AppColors.surface,
        borderRadius: BorderRadius.circular(10),
        icon: const Icon(Icons.expand_more, color: AppColors.cyan, size: 20),
        selectedItemBuilder: (context) => [
          for (final item in robotRoutes)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 10),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.label,
                    style: const TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    item.file,
                    style: const TextStyle(
                      fontSize: 12,
                      color: AppColors.muted,
                    ),
                  ),
                ],
              ),
            ),
        ],
        items: [
          for (final item in robotRoutes)
            DropdownMenuItem(
              value: item.file,
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      item.label,
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '${item.file} · ${item.waypoints.length} waypoints',
                      style: const TextStyle(
                        fontSize: 11,
                        color: AppColors.muted,
                      ),
                    ),
                  ],
                ),
              ),
            ),
        ],
        onChanged: (value) {
          if (value != null) onSelect(value);
        },
      ),
    ),
  );

  Widget _step(int index) {
    final step = route.waypoints[index];
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 6),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(color: AppColors.border.withValues(alpha: .55)),
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 32,
            height: 32,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: step.action ? AppColors.selected : AppColors.surface,
              borderRadius: BorderRadius.circular(7),
            ),
            child: Text(
              '${index + 1}'.padLeft(2, '0'),
              style: TextStyle(
                fontSize: 13,
                color: step.action ? AppColors.cyan : AppColors.muted,
              ),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  step.title,
                  style: const TextStyle(
                    fontSize: 16,
                    height: 1.2,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  step.detail,
                  style: const TextStyle(
                    color: AppColors.muted,
                    fontSize: 14,
                    height: 1.2,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
