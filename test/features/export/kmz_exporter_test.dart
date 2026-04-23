import 'dart:io';

import 'package:archive/archive.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pin_point_gis/features/capture/domain/entities/capture_entity.dart';
import 'package:pin_point_gis/features/export/application/services/kmz_exporter.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  const channel = MethodChannel('plugins.flutter.io/path_provider');
  late Directory tempDir;

  setUp(() async {
    tempDir = await Directory.systemTemp.createTemp('kmz_test_');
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

  test('genera KMZ con doc.kml y fotos referenciadas en description', () async {
    final photo1 = File('${tempDir.path}\\p1.jpg')..writeAsBytesSync([1, 2, 3]);
    final photo2 = File('${tempDir.path}\\p2.jpg')..writeAsBytesSync([4, 5, 6]);

    final captures = [
      CaptureEntity(
        latitude: -12.0464,
        longitude: -77.0428,
        altitude: 120.0,
        accuracy: 4.0,
        timestamp: DateTime(2026, 2, 20, 10, 5),
        observation: 'Punto Lima',
        photoPaths: [photo1.path, photo2.path],
        wasOffline: false,
      ),
    ];

    final exporter = KmzExporter();
    final kmzFile = await exporter.exportToFile(captures);

    expect(await kmzFile.exists(), isTrue);
    expect(kmzFile.path.endsWith('.kmz'), isTrue);

    final bytes = await kmzFile.readAsBytes();
    final archive = ZipDecoder().decodeBytes(bytes);

    final names = archive.files.map((f) => f.name).toList();
    expect(names, contains('doc.kml'));
    expect(
      names.any(
        (n) => n.contains('photos/P001_lat_') && n.endsWith('photo_1.jpg'),
      ),
      isTrue,
    );
    expect(
      names.any(
        (n) => n.contains('photos/P001_lat_') && n.endsWith('photo_2.jpg'),
      ),
      isTrue,
    );

    final doc = archive.files.firstWhere((f) => f.name == 'doc.kml');
    final kml = String.fromCharCodes(doc.content as List<int>);
    expect(kml, contains('<name>P001</name>'));
    expect(kml, contains('Obs: Punto Lima'));
    expect(kml, contains('<img src="photos/P001_lat_'));
  });
}
