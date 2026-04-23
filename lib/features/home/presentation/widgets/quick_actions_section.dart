import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pin_point_gis/features/capture/presentation/capture_screen.dart';
import 'package:pin_point_gis/features/export/presentation/export_screen.dart';
import 'package:pin_point_gis/features/map_view/presentation/map_sreen.dart';
import 'package:pin_point_gis/shared/application/providers/app_nav_controller.dart';

class QuickActionsSection extends ConsumerWidget {
  const QuickActionsSection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colorScheme = Theme.of(context).colorScheme;

    return Column(
      children: [
        InkWell(
          borderRadius: BorderRadius.circular(24),
          onTap: () {
            Navigator.of(
              context,
            ).push(MaterialPageRoute(builder: (_) => const CaptureScreen()));
          },
          child: Container(
            decoration: BoxDecoration(
              color: colorScheme.primary,
              borderRadius: BorderRadius.circular(24),
            ),
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Nueva captura',
                        style: Theme.of(context).textTheme.titleMedium
                            ?.copyWith(color: colorScheme.onPrimary),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Iniciar captura de punto',
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: colorScheme.onPrimary.withOpacity(0.8),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 12),
                Container(
                  height: 40,
                  width: 40,
                  decoration: BoxDecoration(
                    color: colorScheme.onPrimary,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Icon(
                    Icons.photo_camera_outlined,
                    color: colorScheme.primary,
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: _SecondaryActionCard(
                icon: Icons.map_outlined,
                title: 'Ver mapa',
                onTap: () {
                  ref.read(appNavIndexProvider.notifier).setIndex(1);
                  Navigator.of(context).pushReplacement(
                    MaterialPageRoute(builder: (_) => const MapScreen()),
                  );
                },
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _SecondaryActionCard(
                icon: Icons.ios_share_outlined,
                title: 'Exportar datos',
                onTap: () {
                  ref.read(appNavIndexProvider.notifier).setIndex(2);
                  Navigator.of(context).pushReplacement(
                    MaterialPageRoute(builder: (_) => const ExportScreen()),
                  );
                },
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _SecondaryActionCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final VoidCallback onTap;

  const _SecondaryActionCard({
    required this.icon,
    required this.title,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return InkWell(
      borderRadius: BorderRadius.circular(20),
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: colorScheme.surface,
          borderRadius: BorderRadius.circular(20),
        ),
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Icon(icon, color: colorScheme.primary),
            const SizedBox(height: 8),
            Text(
              title,
              style: Theme.of(
                context,
              ).textTheme.bodyMedium?.copyWith(color: colorScheme.onSurface),
            ),
          ],
        ),
      ),
    );
  }
}
