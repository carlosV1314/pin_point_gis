import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pin_point_gis/features/export/presentation/export_screen.dart';
import 'package:pin_point_gis/features/map_view/presentation/map_sreen.dart';
import 'package:pin_point_gis/shared/application/providers/app_nav_controller.dart';
import 'package:pin_point_gis/features/home/presentation/home_screen.dart';

import 'package:pin_point_gis/features/settings/presentation/settings_screen.dart';

class AppBottomNav extends ConsumerWidget {
  const AppBottomNav({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colorScheme = Theme.of(context).colorScheme;
    final currentIndex = ref.watch(appNavIndexProvider);

    return BottomNavigationBar(
      currentIndex: currentIndex,
      onTap: (index) {
        if (index == currentIndex) return;
        ref.read(appNavIndexProvider.notifier).setIndex(index);
        Widget destination;
        switch (index) {
          case 0:
            destination = const HomeScreen();
            break;
          case 1:
            destination = const MapScreen();
            break;
          case 2:
            destination = const ExportScreen();
            break;
          case 3:
            destination = const SettingsScreen();
            break;
          default:
            destination = const HomeScreen();
        }
        Navigator.of(
          context,
        ).pushReplacement(MaterialPageRoute(builder: (_) => destination));
      },
      selectedItemColor: colorScheme.primary,
      unselectedItemColor: colorScheme.secondary,
      type: BottomNavigationBarType.fixed,
      items: const [
        BottomNavigationBarItem(
          icon: Icon(Icons.home_outlined),
          label: 'Inicio',
        ),
        BottomNavigationBarItem(icon: Icon(Icons.map_outlined), label: 'Mapa'),
        BottomNavigationBarItem(
          icon: Icon(Icons.ios_share_outlined),
          label: 'Exportar',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.settings_outlined),
          label: 'Config',
        ),
      ],
    );
  }
}
