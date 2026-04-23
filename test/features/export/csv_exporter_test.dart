import 'dart:io';

import 'package:archive/archive.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pin_point_gis/features/capture/domain/entities/capture_entity.dart';
import 'package:pin_point_gis/features/export/application/services/csv_exporter.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  const channel = MethodChannel('plugins.flutter.io/path_provider');
  late Directory tempDir;

  setUp(() async {
    tempDir = await Directory.systemTemp.createTemp('csv_test_');
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(channel, (call) async {
          if (call.method == 'getApplicationDocumentsDirectory')
            return tempDir.path;
          if (call.method == 'getTemporaryDirectory') return tempDir.path;
          return tempDir.path;
        });
  });

  tearDown(() async {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(channel, null);
    if (await tempDir.exists()) {
      await tempDir.delete(recursive: true);
    }
  });

  test('genera CSV y ZIP de fotos organizado por punto/coordenadas', () async {
    final photo = File('${tempDir.path}\\campo.jpg')
      ..writeAsBytesSync([9, 8, 7]);

    final captures = [
      CaptureEntity(
        latitude: -23.5505,
        longitude: -46.6333,
        altitude: 760.4,
        accuracy: 2.5,
        timestamp: DateTime(2026, 2, 20, 14, 30),
        observation: 'Obs "con comillas"',
        photoPaths: [photo.path],
        wasOffline: true,
      ),
    ];

    final exporter = CsvExporter();
    final result = await exporter.export(captures);

    expect(await result.csvFile.exists(), isTrue);
    expect(await result.photosZipFile.exists(), isTrue);

    final csv = await result.csvFile.readAsString();
    expect(
      csv,
      contains(
        'point_id,latitude,longitude,altitude,accuracy,timestamp,observation,was_offline,photo_count',
      ),
    );
    expect(csv, contains('P001'));
    expect(csv, contains('-23.550500'));
    expect(csv, contains('-46.633300'));
    expect(csv, contains('"Obs ""con comillas"""'));
    expect(csv, contains(',1,1'));

    final zipBytes = await result.photosZipFile.readAsBytes();
    final archive = ZipDecoder().decodeBytes(zipBytes);
    final names = archive.files.map((f) => f.name).toList();

    expect(
      names.any(
        (n) =>
            n.startsWith('photos/P001_lat_-23.5505_lon_-46.6333/') &&
            n.endsWith('photo_1.jpg'),
      ),
      isTrue,
    );
  });
}
