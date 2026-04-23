import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pin_point_gis/features/export/application/services/kml_exporter.dart';
import 'package:pin_point_gis/features/export/application/services/kmz_exporter.dart';
import 'package:pin_point_gis/features/export/application/services/csv_exporter.dart';

final kmlExporterProvider = Provider<KmlExporter>((ref) {
  return KmlExporter();
});

final kmzExporterProvider = Provider<KmzExporter>((ref) {
  return KmzExporter();
});

final csvExporterProvider = Provider<CsvExporter>((ref) {
  return CsvExporter();
});
