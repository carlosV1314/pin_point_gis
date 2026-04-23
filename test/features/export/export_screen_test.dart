import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pin_point_gis/features/capture/application/providers/capture_list_provider.dart';
import 'package:pin_point_gis/features/capture/domain/entities/capture_entity.dart';
import 'package:pin_point_gis/features/export/application/providers/export_providers.dart';
import 'package:pin_point_gis/features/export/application/services/csv_exporter.dart';
import 'package:pin_point_gis/features/export/application/services/kml_exporter.dart';
import 'package:pin_point_gis/features/export/application/services/kmz_exporter.dart';
import 'package:pin_point_gis/features/export/presentation/export_screen.dart';

void main() {
  group('ExportScreen', () {
    testWidgets('renderiza títulos y formatos', (tester) async {
      await tester.pumpWidget(
        const ProviderScope(child: MaterialApp(home: ExportScreen())),
      );

      expect(
        find.descendant(
          of: find.byType(AppBar),
          matching: find.text('Exportar'),
        ),
        findsOneWidget,
      );
      expect(
        find.descendant(
          of: find.byType(BottomNavigationBar),
          matching: find.text('Exportar'),
        ),
        findsOneWidget,
      );
      expect(find.text('Seleccionar formato'), findsOneWidget);
      expect(find.text('KML (Google Earth)'), findsOneWidget);
      expect(find.text('KMZ (Comprimido)'), findsOneWidget);
      expect(find.text('CSV (Hoja de cálculo)'), findsOneWidget);
      expect(find.text('Generar Archivo'), findsOneWidget);
    });

    testWidgets('muestra snackbar si no hay registros', (tester) async {
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            captureListProvider.overrideWith((ref) async => <CaptureEntity>[]),
          ],
          child: const MaterialApp(home: ExportScreen()),
        ),
      );

      await tester.tap(find.text('Generar Archivo'));
      await tester.pump(); // inicia exportación + snackbar

      expect(find.text('No hay registros para exportar'), findsOneWidget);
      expect(find.text('Generar Archivo'), findsOneWidget);
    });

    testWidgets('al exportar KML entra en estado Generando...', (tester) async {
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            captureListProvider.overrideWith((ref) async => [_sampleCapture()]),
            kmlExporterProvider.overrideWith((ref) => _PendingKmlExporter()),
          ],
          child: const MaterialApp(home: ExportScreen()),
        ),
      );

      await tester.tap(find.text('Generar Archivo'));
      await tester.pump();

      expect(find.text('Generando...'), findsOneWidget);
      expect(find.byType(CircularProgressIndicator), findsOneWidget);
    });

    testWidgets('al seleccionar KMZ y exportar también muestra Generando...', (
      tester,
    ) async {
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            captureListProvider.overrideWith((ref) async => [_sampleCapture()]),
            kmzExporterProvider.overrideWith((ref) => _PendingKmzExporter()),
          ],
          child: const MaterialApp(home: ExportScreen()),
        ),
      );

      await tester.tap(find.text('KMZ (Comprimido)'));
      await tester.pump();

      await tester.tap(find.text('Generar Archivo'));
      await tester.pump();

      expect(find.text('Generando...'), findsOneWidget);
      expect(find.byType(CircularProgressIndicator), findsOneWidget);
    });
  });
}

CaptureEntity _sampleCapture() {
  return CaptureEntity(
    latitude: -12.0464,
    longitude: -77.0428,
    altitude: 120,
    accuracy: 3,
    timestamp: DateTime(2026, 2, 20, 10, 30),
    observation: 'Punto de prueba',
    photoPaths: const [],
    wasOffline: false,
  );
}

class _PendingKmlExporter extends KmlExporter {
  @override
  Future<File> exportToFile(List<CaptureEntity> captures) {
    return Completer<File>().future; // mantiene estado de carga
  }
}

class _PendingKmzExporter extends KmzExporter {
  @override
  Future<File> exportToFile(List<CaptureEntity> captures) {
    return Completer<File>().future; // mantiene estado de carga
  }
}

class _PendingCsvExporter extends CsvExporter {
  @override
  Future<CsvExportResult> export(List<CaptureEntity> captures) {
    return Completer<CsvExportResult>().future;
  }
}
