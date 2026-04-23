import 'package:flutter/material.dart';
import 'package:pin_point_gis/shared/widgets/app_bottom_nav.dart';
import 'widgets/map_body.dart';

class MapScreen extends StatelessWidget {
  const MapScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: cs.surface,
        foregroundColor: cs.onSurface,
        elevation: 0,
        title: const Text('Map'),
      ),
      body: const MapBody(),
      bottomNavigationBar: const AppBottomNav(),
    );
  }
}
