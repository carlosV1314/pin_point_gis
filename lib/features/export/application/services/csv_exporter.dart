import 'dart:convert';
import 'dart:io';

import 'package:archive/archive.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:pin_point_gis/features/capture/domain/entities/capture_entity.dart';

class CsvExportResult {
  final File csvFile;
  final File photosZipFile;

  const CsvExportResult({required this.csvFile, required this.photosZipFile});
}

class CsvExporter {
  Future<CsvExportResult> export(List<CaptureEntity> captures) async {
    final docsDir = await getApplicationDocumentsDirectory();
    final now = DateTime.now();
    String two(int n) => n.toString().padLeft(2, '0');
    final stamp =
        '${now.year}${two(now.month)}${two(now.day)}_${two(now.hour)}${two(now.minute)}';

    // 1) CSV
    final csvBuffer = StringBuffer();
    csvBuffer.writeln(
      'point_id,latitude,longitude,altitude,accuracy,timestamp,observation,was_offline,photo_count',
    );

    for (var i = 0; i < captures.length; i++) {
      final c = captures[i];
      final pointId = 'P${(i + 1).toString().padLeft(3, '0')}';
      final date = c.timestamp.toLocal();
      final dateLabel =
          '${date.year}-${two(date.month)}-${two(date.day)} ${two(date.hour)}:${two(date.minute)}';
      final obs = c.observation.isNotEmpty
          ? c.observation
          : 'Sin observaciones';

      csvBuffer.writeln(
        [
          pointId,
          c.latitude.toStringAsFixed(6),
          c.longitude.toStringAsFixed(6),
          c.altitude.toStringAsFixed(2),
          c.accuracy.toStringAsFixed(2),
          _csvEscape(dateLabel),
          _csvEscape(obs),
          c.wasOffline ? '1' : '0',
          c.photoPaths.length.toString(),
        ].join(','),
      );
    }

    final csvName = 'pinpoint_$stamp.csv';
    final csvFile = File(p.join(docsDir.path, csvName));
    await csvFile.writeAsString(csvBuffer.toString(), encoding: utf8);

    // 2) ZIP de fotos organizado por punto
    final archive = Archive();

    for (var i = 0; i < captures.length; i++) {
      final c = captures[i];
      if (c.photoPaths.isEmpty) continue;

      final pointId = 'P${(i + 1).toString().padLeft(3, '0')}';
      final latStr = c.latitude.toStringAsFixed(4);
      final lonStr = c.longitude.toStringAsFixed(4);
      final pointFolder = 'photos/${pointId}_lat_${latStr}_lon_${lonStr}';

      for (var j = 0; j < c.photoPaths.length; j++) {
        final path = c.photoPaths[j];
        if (path.isEmpty) continue;

        final file = File(path);
        if (!await file.exists()) continue;

        final bytes = await file.readAsBytes();
        final ext = p.extension(path.isNotEmpty ? path : '.jpg');
        final nameInZip = '$pointFolder/photo_${j + 1}$ext';

        archive.addFile(ArchiveFile(nameInZip, bytes.length, bytes));
      }
    }

    final encoder = ZipEncoder();
    final zipBytes = encoder.encode(archive) ?? <int>[];
    final zipName = 'pinpoint_photos_$stamp.zip';
    final zipFile = File(p.join(docsDir.path, zipName));
    await zipFile.writeAsBytes(zipBytes, flush: true);

    return CsvExportResult(csvFile: csvFile, photosZipFile: zipFile);
  }

  String _csvEscape(String value) {
    final escaped = value.replaceAll('"', '""').replaceAll('\n', ' ');
    return '"$escaped"';
  }
}
