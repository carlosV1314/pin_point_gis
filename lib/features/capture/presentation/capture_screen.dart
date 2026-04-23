import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import 'package:pin_point_gis/features/capture/application/providers/capture_controller.dart';
import 'package:pin_point_gis/features/capture/application/providers/connectivity_providers.dart';

import 'widgets/gps_info_card.dart';
import 'widgets/observation_field.dart';
import 'widgets/photo_grid.dart';
import 'widgets/capture_actions.dart';

class CaptureScreen extends ConsumerWidget {
  const CaptureScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(captureControllerProvider);
    final controller = ref.read(captureControllerProvider.notifier);
    final connectivity =
        ref.watch(connectivityStatusProvider).value ??
        ConnectivityStatus.online;
    final isOnline = connectivity == ConnectivityStatus.online;
    final cs = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: cs.surface,
        foregroundColor: cs.onSurface,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: Row(
          children: [
            const Text('Captura de Datos'),
            const Spacer(),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: isOnline ? Colors.green.shade50 : Colors.orange.shade50,
                borderRadius: BorderRadius.circular(999),
              ),
              child: Row(
                children: [
                  Container(
                    width: 8,
                    height: 8,
                    decoration: BoxDecoration(
                      color: isOnline ? Colors.green : Colors.orange.shade600,
                      shape: BoxShape.circle,
                    ),
                  ),
                  const SizedBox(width: 6),
                  Text(
                    isOnline ? 'ONLINE' : 'OFFLINE',
                    style: Theme.of(context).textTheme.labelSmall?.copyWith(
                      color: isOnline
                          ? Colors.green.shade800
                          : Colors.orange.shade800,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              GpsInfoCard(state: state),
              const SizedBox(height: 16),
              ObservationField(
                initialValue: state.observation,
                onChanged: controller.updateObservation,
              ),
              const SizedBox(height: 16),
              PhotoGrid(
                photos: state.photoPaths,
                onAddPhoto: () async {
                  final source = await showModalBottomSheet<ImageSource>(
                    context: context,
                    shape: const RoundedRectangleBorder(
                      borderRadius:
                          BorderRadius.vertical(top: Radius.circular(24)),
                    ),
                    builder: (sheetContext) {
                      return SafeArea(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            ListTile(
                              leading: const Icon(Icons.photo_camera_outlined),
                              title: const Text('Tomar foto'),
                              onTap: () => Navigator.of(sheetContext)
                                  .pop(ImageSource.camera),
                            ),
                            ListTile(
                              leading:
                                  const Icon(Icons.photo_library_outlined),
                              title: const Text('Elegir de la galería'),
                              onTap: () => Navigator.of(sheetContext)
                                  .pop(ImageSource.gallery),
                            ),
                          ],
                        ),
                      );
                    },
                  );

                  if (source != null) {
                    await controller.addPhotoFromSource(source);
                  }
                },
                onRemovePhoto: controller.removePhoto,
              ),
              const SizedBox(height: 24),
              CaptureActions(
                isSaving: state.isSaving,
                onCancel: () => Navigator.of(context).pop(),
                onSave: () async {
                  final ok = await controller.saveCurrentCapture();
                  if (!ok) {
                    final err = ref.read(captureControllerProvider).error;
                    if (err != null && context.mounted) {
                      ScaffoldMessenger.of(
                        context,
                      ).showSnackBar(SnackBar(content: Text(err)));
                    }
                    return;
                  }
                  if (context.mounted) {
                    Navigator.of(context).pop();
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
