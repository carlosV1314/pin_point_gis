import 'package:flutter_test/flutter_test.dart';
import 'package:pin_point_gis/features/capture/domain/entities/capture_entity.dart';
import 'package:pin_point_gis/features/export/application/services/kml_exporter.dart';

void main() {
  group('KmlExporter.buildKml', () {
    test(
      'incluye fecha, observación, fotos y coordenadas en orden lon,lat,alt',
      () {
        final exporter = KmlExporter();
        final captures = [
          CaptureEntity(
            latitude: -23.5505,
            longitude: -46.6333,
            altitude: 760.4,
            accuracy: 3.2,
            timestamp: DateTime(2026, 2, 20, 14, 30),
            observation: 'Equipo operativo',
            photoPaths: const ['a.jpg', 'b.jpg'],
            wasOffline: false,
          ),
        ];

        final kml = exporter.buildKml(captures);

        expect(kml, contains('<kml xmlns="http://www.opengis.net/kml/2.2">'));
        expect(kml, contains('<name>Punto 1</name>'));
        expect(kml, contains('Fecha: 2026-02-20 14:30'));
        expect(kml, contains('Obs: Equipo operativo'));
        expect(kml, contains('Fotos: 2'));
        expect(
          kml,
          contains('<coordinates>-46.6333,-23.5505,760.4</coordinates>'),
        );
      },
    );

    test('usa fallback de observación cuando está vacía', () {
      final exporter = KmlExporter();
      final captures = [
        CaptureEntity(
          latitude: 1,
          longitude: 2,
          altitude: 3,
          accuracy: 1,
          timestamp: DateTime(2026, 1, 1, 8, 0),
          observation: '',
          photoPaths: const [],
          wasOffline: true,
        ),
      ];

      final kml = exporter.buildKml(captures);
      expect(kml, contains('Obs: Sin observaciones'));
    });
  });
}
