import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pin_point_gis/features/capture/application/providers/capture_list_provider.dart';
import 'package:pin_point_gis/features/export/application/providers/export_providers.dart';
import 'package:share_plus/share_plus.dart';
import 'package:pin_point_gis/shared/widgets/app_bottom_nav.dart';

class ExportScreen extends ConsumerStatefulWidget {
  const ExportScreen({super.key});

  @override
  ConsumerState<ExportScreen> createState() => _ExportScreenState();
}

enum ExportFormat { kml, kmz, csv }

class _ExportScreenState extends ConsumerState<ExportScreen> {
  ExportFormat _selected = ExportFormat.kml;
  bool _isExporting = false;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: cs.surface,
        foregroundColor: cs.onSurface,
        elevation: 0,
        title: const Text('Exportar'),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                'Seleccionar formato',
                style: Theme.of(context).textTheme.labelLarge?.copyWith(
                  color: cs.onSurface,
                  letterSpacing: 0.5,
                ),
              ),
              const SizedBox(height: 12),
              _FormatCard(
                title: 'KML (Google Earth)',
                description: 'Ideal para visualización de mapas 3D',
                icon: Icons.public,
                color: Colors.redAccent,
                selected: _selected == ExportFormat.kml,
                onTap: () {
                  setState(() => _selected = ExportFormat.kml);
                },
              ),
              const SizedBox(height: 8),
              _FormatCard(
                title: 'KMZ (Comprimido)',
                description: 'Incluye capas y fotos vinculadas',
                icon: Icons.layers_outlined,
                color: Colors.deepPurple,
                selected: _selected == ExportFormat.kmz,
                onTap: () {
                  setState(() => _selected = ExportFormat.kmz);
                },
              ),
              const SizedBox(height: 8),
              _FormatCard(
                title: 'CSV (Hoja de cálculo)',
                description: 'Datos tabulares para Excel o GIS',
                icon: Icons.table_chart_outlined,
                color: Colors.green,
                selected: _selected == ExportFormat.csv,
                onTap: () {
                  setState(() => _selected = ExportFormat.csv);
                },
              ),
              const SizedBox(height: 16),
              Container(
                decoration: BoxDecoration(
                  color: cs.surface,
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(color: cs.outline.withOpacity(0.3)),
                ),
                padding: const EdgeInsets.all(12),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(Icons.info_outline, color: cs.primary),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        'Las fotografías de los registros serán incluidas automáticamente en un archivo comprimido (.ZIP) para mantener la estructura de archivos.',
                        style: Theme.of(
                          context,
                        ).textTheme.labelMedium?.copyWith(color: cs.secondary),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              SizedBox(
                height: 48,
                child: ElevatedButton.icon(
                  onPressed: _isExporting ? null : _onGeneratePressed,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.redAccent,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(24),
                    ),
                  ),
                  icon: _isExporting
                      ? const SizedBox(
                          width: 18,
                          height: 18,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            valueColor: AlwaysStoppedAnimation<Color>(
                              Colors.white,
                            ),
                          ),
                        )
                      : const Icon(Icons.ios_share_rounded),
                  label: Text(
                    _isExporting ? 'Generando...' : 'Generar Archivo',
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: const AppBottomNav(),
    );
  }

  Future<void> _onGeneratePressed() async {
    final messenger = ScaffoldMessenger.of(context);

    setState(() {
      _isExporting = true;
    });

    try {
      final captures = await ref.read(captureListProvider.future);

      if (captures.isEmpty) {
        messenger.showSnackBar(
          const SnackBar(content: Text('No hay registros para exportar')),
        );
        return;
      }

      switch (_selected) {
        case ExportFormat.kml:
          final kmlExporter = ref.read(kmlExporterProvider);
          final kmlFile = await kmlExporter.exportToFile(captures);

          await Share.shareXFiles([
            XFile(
              kmlFile.path,
              mimeType: 'application/vnd.google-earth.kml+xml',
            ),
          ], text: 'Exportación KML generada con PinPoint GIS');
          break;

        case ExportFormat.kmz:
          final kmzExporter = ref.read(kmzExporterProvider);
          final kmzFile = await kmzExporter.exportToFile(captures);

          await Share.shareXFiles(
            [XFile(kmzFile.path, mimeType: 'application/vnd.google-earth.kmz')],
            text: 'Exportación KMZ (con fotografías) generada con PinPoint GIS',
          );
          break;

        case ExportFormat.csv:
          final csvExporter = ref.read(csvExporterProvider);
          final result = await csvExporter.export(captures);

          await Share.shareXFiles(
            [
              XFile(result.csvFile.path, mimeType: 'text/csv'),
              XFile(result.photosZipFile.path, mimeType: 'application/zip'),
            ],
            text: 'Exportación CSV y fotos generadas con PinPoint GIS',
          );
          break;
      }
    } catch (_) {
      messenger.showSnackBar(
        const SnackBar(content: Text('Error al exportar registros')),
      );
    } finally {
      if (mounted) {
        setState(() {
          _isExporting = false;
        });
      }
    }
  }
}

class _FormatCard extends StatelessWidget {
  final String title;
  final String description;
  final IconData icon;
  final Color color;
  final bool selected;
  final VoidCallback onTap;

  const _FormatCard({
    required this.title,
    required this.description,
    required this.icon,
    required this.color,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    return InkWell(
      borderRadius: BorderRadius.circular(18),
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: cs.surface,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(
            color: selected ? color : cs.outline.withOpacity(0.25),
            width: selected ? 1.8 : 1,
          ),
        ),
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            Container(
              height: 40,
              width: 40,
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Icon(icon, color: color),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: Theme.of(
                      context,
                    ).textTheme.bodyMedium?.copyWith(color: cs.onSurface),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    description,
                    style: Theme.of(
                      context,
                    ).textTheme.labelSmall?.copyWith(color: cs.secondary),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            Container(
              height: 18,
              width: 18,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: selected ? color : cs.outline.withOpacity(0.5),
                  width: 1.4,
                ),
                color: selected ? color : null,
              ),
              child: selected
                  ? const Icon(Icons.check, size: 12, color: Colors.white)
                  : null,
            ),
          ],
        ),
      ),
    );
  }
}
