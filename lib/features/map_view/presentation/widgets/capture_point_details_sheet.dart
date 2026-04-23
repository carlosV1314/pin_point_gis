import 'dart:io';

import 'package:flutter/material.dart';
import 'package:pin_point_gis/features/capture/domain/entities/capture_entity.dart';

class CapturePointDetailsSheet extends StatelessWidget {
  final CaptureEntity capture;

  const CapturePointDetailsSheet({super.key, required this.capture});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final date = capture.timestamp.toLocal();
    String two(int n) => n.toString().padLeft(2, '0');
    final dateLabel =
        '${date.year}-${two(date.month)}-${two(date.day)} ${two(date.hour)}:${two(date.minute)}';

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 36,
                height: 4,
                decoration: BoxDecoration(
                  color: cs.secondary.withOpacity(0.4),
                  borderRadius: BorderRadius.circular(999),
                ),
              ),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: Row(
                    children: [
                      Icon(
                        Icons.place,
                        color: capture.wasOffline ? Colors.orange : cs.primary,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        'Punto',
                        style: Theme.of(context)
                            .textTheme
                            .titleMedium
                            ?.copyWith(color: cs.onSurface),
                      ),
                      const SizedBox(width: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: Colors.red.shade50,
                          borderRadius: BorderRadius.circular(999),
                        ),
                        child: Text(
                          'ACTIVO',
                          style: Theme.of(context)
                              .textTheme
                              .labelSmall
                              ?.copyWith(color: Colors.red.shade700),
                        ),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  onPressed: () => Navigator.of(context).maybePop(),
                  icon: const Icon(Icons.close_rounded),
                  color: cs.secondary,
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              'Última actualización: ${two(date.day)}/${two(date.month)}/${date.year} ${two(date.hour)}:${two(date.minute)}',
              style: Theme.of(context).textTheme.labelSmall?.copyWith(color: Colors.red.shade400),
            ),
            const SizedBox(height: 12),
            const Divider(),
            Text(
              'Lat ${capture.latitude.toStringAsFixed(6)}\n'
              'Lon ${capture.longitude.toStringAsFixed(6)}',
              style: Theme.of(
                context,
              ).textTheme.bodyMedium?.copyWith(color: cs.onSurface),
            ),
            const SizedBox(height: 8),
            Text(
              'Fecha: $dateLabel',
              style: Theme.of(
                context,
              ).textTheme.labelSmall?.copyWith(color: cs.secondary),
            ),
            if (capture.observation.isNotEmpty) ...[
              const SizedBox(height: 8),
              Text(
                capture.observation,
                style: Theme.of(
                  context,
                ).textTheme.bodySmall?.copyWith(color: cs.onSurface),
              ),
            ],
            const SizedBox(height: 12),
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: (capture.wasOffline ? Colors.orange : Colors.green)
                        .withOpacity(0.12),
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Text(
                    capture.wasOffline ? 'GPS OFFLINE' : 'GPS ONLINE',
                    style: Theme.of(context).textTheme.labelSmall?.copyWith(
                      color: capture.wasOffline ? Colors.orange : Colors.green,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  'Fotos: ${capture.photoPaths.length}',
                  style: Theme.of(
                    context,
                  ).textTheme.labelSmall?.copyWith(color: cs.secondary),
                ),
              ],
            ),
            const SizedBox(height: 12),
            const Divider(),
            Row(
              children: [
                Icon(Icons.photo_library_outlined, color: Colors.redAccent, size: 18),
                const SizedBox(width: 6),
                Text(
                  "${capture.photoPaths.length.toString().padLeft(2, '0')} imágenes",
                  style: Theme.of(context)
                      .textTheme
                      .labelMedium
                      ?.copyWith(color: cs.onSurface),
                ),
              ],
            ),
            const SizedBox(height: 8),
            _PhotosStrip(photoPaths: capture.photoPaths),
          ],
        ),
      ),
    );
  }
}

class _PhotosStrip extends StatelessWidget {
  final List<String> photoPaths;

  const _PhotosStrip({required this.photoPaths});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    if (photoPaths.isEmpty) {
      return Container(
        height: 80,
        decoration: BoxDecoration(
          color: cs.primary.withOpacity(0.04),
          borderRadius: BorderRadius.circular(14),
        ),
        alignment: Alignment.center,
        child: Icon(Icons.photo_outlined, color: cs.primary),
      );
    }

    final paths = photoPaths.take(7).toList();

    return SizedBox(
      height: 80,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: paths.length,
        separatorBuilder: (_, __) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          final path = paths[index];
          final file = File(path);
          if (file.existsSync()) {
            return ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.file(file, width: 80, height: 80, fit: BoxFit.cover),
            );
          }
          return Container(
            width: 80,
            height: 80,
            decoration: BoxDecoration(
              color: cs.primary.withOpacity(0.08),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(Icons.broken_image_outlined, color: cs.primary),
          );
        },
      ),
    );
  }
}
