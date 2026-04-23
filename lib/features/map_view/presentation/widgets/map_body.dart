import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:latlong2/latlong.dart';
import 'package:pin_point_gis/features/capture/application/providers/capture_list_provider.dart';
import 'package:pin_point_gis/features/capture/domain/entities/capture_entity.dart';
import 'package:pin_point_gis/features/map_view/presentation/widgets/capture_point_details_sheet.dart';

class MapBody extends ConsumerStatefulWidget {
  const MapBody({super.key});

  @override
  ConsumerState<MapBody> createState() => _MapBodyState();
}

class _MapBodyState extends ConsumerState<MapBody> {
  final MapController _mapController = MapController();
  double _zoom = 8;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final capturesAsync = ref.watch(captureListProvider);

    return capturesAsync.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (e, st) => Center(
        child: Text(
          'Error al cargar las capturas',
          style: Theme.of(
            context,
          ).textTheme.bodyMedium?.copyWith(color: cs.error),
        ),
      ),
      data: (captures) {
        if (captures.isEmpty) {
          return Center(
            child: Text(
              'Aún no hay puntos capturados',
              style: Theme.of(
                context,
              ).textTheme.bodyMedium?.copyWith(color: cs.secondary),
            ),
          );
        }

        final center = _computeCenter(captures);
        final markers = captures
            .map(
              (c) => Marker(
                width: 36,
                height: 36,
                point: LatLng(c.latitude, c.longitude),
                child: GestureDetector(
                  onTap: () {
                    showModalBottomSheet<void>(
                      context: context,
                      shape: const RoundedRectangleBorder(
                        borderRadius: BorderRadius.vertical(
                          top: Radius.circular(24),
                        ),
                      ),
                      builder: (sheetContext) =>
                          CapturePointDetailsSheet(capture: c),
                    );
                  },
                  child: Icon(
                    Icons.place,
                    color: c.wasOffline ? Colors.orange : cs.primary,
                    size: 28,
                  ),
                ),
              ),
            )
            .toList();

        return Stack(
          children: [
            FlutterMap(
              mapController: _mapController,
              options: MapOptions(initialCenter: center, initialZoom: _zoom),
              children: [
                TileLayer(
                  urlTemplate:
                      'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                  userAgentPackageName: 'com.holo.pin_point_gis',
                ),
                MarkerLayer(markers: markers),
              ],
            ),
            Positioned(
              right: 16,
              top: 16,
              child: Column(
                children: [
                  _MapIconButton(
                    icon: Icons.my_location_rounded,
                    color: Colors.redAccent,
                    onTap: () {
                      _mapController.move(center, _zoom);
                    },
                  ),
                  const SizedBox(height: 8),
                  _ZoomControl(
                    onZoomIn: () {
                      setState(() {
                        _zoom = (_zoom + 1).clamp(3, 18);
                        _mapController.move(
                          _mapController.camera.center,
                          _zoom,
                        );
                      });
                    },
                    onZoomOut: () {
                      setState(() {
                        _zoom = (_zoom - 1).clamp(3, 18);
                        _mapController.move(
                          _mapController.camera.center,
                          _zoom,
                        );
                      });
                    },
                  ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }

  LatLng _computeCenter(List<CaptureEntity> captures) {
    double lat = 0;
    double lon = 0;
    for (final c in captures) {
      lat += c.latitude;
      lon += c.longitude;
    }
    return LatLng(lat / captures.length, lon / captures.length);
  }
}

class _MapIconButton extends StatelessWidget {
  final IconData icon;
  final Color color;
  final VoidCallback onTap;

  const _MapIconButton({
    required this.icon,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      shape: const CircleBorder(),
      elevation: 2,
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: Icon(
            icon,
            size: 20,
            color: color,
          ),
        ),
      ),
    );
  }
}

class _ZoomControl extends StatelessWidget {
  final VoidCallback onZoomIn;
  final VoidCallback onZoomOut;

  const _ZoomControl({
    required this.onZoomIn,
    required this.onZoomOut,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(16),
      elevation: 2,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          InkWell(
            onTap: onZoomIn,
            child: const Padding(
              padding: EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              child: Icon(Icons.add, size: 18),
            ),
          ),
          const Divider(height: 1),
          InkWell(
            onTap: onZoomOut,
            child: const Padding(
              padding: EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              child: Icon(Icons.remove, size: 18),
            ),
          ),
        ],
      ),
    );
  }
}
