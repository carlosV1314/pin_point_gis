import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pin_point_gis/features/capture/application/providers/capture_list_provider.dart';
import 'package:pin_point_gis/features/capture/domain/entities/capture_entity.dart';

class CaptureListScreen extends ConsumerWidget {
  const CaptureListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final asyncCaptures = ref.watch(captureListProvider);
    final cs = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Todas las capturas'),
        backgroundColor: cs.surface,
        foregroundColor: cs.onSurface,
      ),
      body: asyncCaptures.when(
        data: (captures) {
          if (captures.isEmpty) {
            return Center(
              child: Text(
                'Aún no hay capturas guardadas',
                style: Theme.of(
                  context,
                ).textTheme.bodyMedium?.copyWith(color: cs.secondary),
              ),
            );
          }

          return ListView.separated(
            padding: const EdgeInsets.all(16),
            itemCount: captures.length,
            separatorBuilder: (_, __) => const SizedBox(height: 12),
            itemBuilder: (context, index) {
              final capture = captures[index];
              return _CaptureListItem(capture: capture);
            },
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, st) => Center(
          child: Text(
            'Error al cargar las capturas',
            style: Theme.of(
              context,
            ).textTheme.bodyMedium?.copyWith(color: cs.error),
          ),
        ),
      ),
    );
  }
}

class _CaptureListItem extends StatelessWidget {
  final CaptureEntity capture;

  const _CaptureListItem({required this.capture});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    final photosCount = capture.photoPaths.length;
    final date = capture.timestamp.toLocal();
    String two(int n) => n.toString().padLeft(2, '0');
    final dateLabel =
        '${date.year}-${two(date.month)}-${two(date.day)} ${two(date.hour)}:${two(date.minute)}';

    final statusColor = capture.wasOffline ? Colors.orange : Colors.green;
    final statusLabel = capture.wasOffline ? 'OFFLINE' : 'ONLINE';

    return Container(
      decoration: BoxDecoration(
        color: cs.surface,
        borderRadius: BorderRadius.circular(18),
      ),
      padding: const EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Lat ${capture.latitude.toStringAsFixed(5)}, '
                      'Lon ${capture.longitude.toStringAsFixed(5)}',
                      style: Theme.of(
                        context,
                      ).textTheme.bodyMedium?.copyWith(color: cs.onSurface),
                    ),
                    const SizedBox(height: 4),
                    if (capture.observation.isNotEmpty)
                      Text(
                        capture.observation,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: Theme.of(
                          context,
                        ).textTheme.bodySmall?.copyWith(color: cs.secondary),
                      ),
                    const SizedBox(height: 4),
                    Text(
                      'Fecha: $dateLabel · Fotos: $photosCount',
                      style: Theme.of(
                        context,
                      ).textTheme.labelSmall?.copyWith(color: cs.secondary),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: statusColor.withOpacity(0.12),
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Text(
                  statusLabel,
                  style: Theme.of(
                    context,
                  ).textTheme.labelSmall?.copyWith(color: statusColor),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          _buildThumbnails(cs),
        ],
      ),
    );
  }

  Widget _buildThumbnails(ColorScheme cs) {
    final paths = capture.photoPaths.take(7).toList();

    if (paths.isEmpty) {
      return Container(
        height: 72,
        decoration: BoxDecoration(
          color: cs.primary.withOpacity(0.04),
          borderRadius: BorderRadius.circular(14),
        ),
        alignment: Alignment.center,
        child: Icon(Icons.photo_outlined, color: cs.primary),
      );
    }

    return SizedBox(
      height: 72,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: paths.length,
        separatorBuilder: (_, __) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          return _PhotoThumb(path: paths[index], colorScheme: cs);
        },
      ),
    );
  }
}

class _PhotoThumb extends StatelessWidget {
  final String path;
  final ColorScheme colorScheme;

  const _PhotoThumb({required this.path, required this.colorScheme});

  @override
  Widget build(BuildContext context) {
    final file = File(path);

    if (file.existsSync()) {
      return ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: Image.file(
          file,
          width: 72,
          height: 72,
          fit: BoxFit.cover,
        ),
      );
    }

    return Container(
      width: 72,
      height: 72,
      decoration: BoxDecoration(
        color: colorScheme.primary.withOpacity(0.08),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Icon(
        Icons.broken_image_outlined,
        size: 20,
        color: colorScheme.primary,
      ),
    );
  }
}
