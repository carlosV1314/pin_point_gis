import 'dart:convert';
import 'dart:io';

import 'package:archive/archive.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:pin_point_gis/features/capture/domain/entities/capture_entity.dart';
import 'package:pin_point_gis/features/export/application/services/kml_exporter.dart';

class KmzExporter {
  KmzExporter({KmlExporter? kmlExporter})
    : _kmlExporter = kmlExporter ?? KmlExporter();

  final KmlExporter _kmlExporter;

  Future<File> exportToFile(List<CaptureEntity> captures) async {
    final archive = Archive();

    final buffer = StringBuffer();
    buffer.writeln('<?xml version="1.0" encoding="UTF-8"?>');
    buffer.writeln('<kml xmlns="http://www.opengis.net/kml/2.2">');
    buffer.writeln('<Document>');
    buffer.writeln('<name>PinPointGIS Export (KMZ)</name>');

    for (var i = 0; i < captures.length; i++) {
      final c = captures[i];
      final pointId = 'P${(i + 1).toString().padLeft(3, '0')}';
      final latStr = c.latitude.toStringAsFixed(4);
      final lonStr = c.longitude.toStringAsFixed(4);
      final folder = 'photos/${pointId}_lat_${latStr}_lon_${lonStr}';

      final date = c.timestamp.toLocal();
      String two(int n) => n.toString().padLeft(2, '0');
      final dateLabel =
          '${date.year}-${two(date.month)}-${two(date.day)} ${two(date.hour)}:${two(date.minute)}';
      final obs = c.observation.isNotEmpty ? c.observation : 'Sin observaciones';

      final photoRelativePaths = <String>[];
      for (var j = 0; j < c.photoPaths.length; j++) {
        final src = c.photoPaths[j];
        if (src.isEmpty) continue;
        final srcFile = File(src);
        if (!await srcFile.exists()) continue;
        final bytes = await srcFile.readAsBytes();
        final ext = p.extension(src.isNotEmpty ? src : '.jpg');
        final nameInZip = '$folder/photo_${j + 1}$ext';
        archive.addFile(ArchiveFile(nameInZip, bytes.length, bytes));
        photoRelativePaths.add(nameInZip);
      }

      final description = StringBuffer();
      description.write('<![CDATA[');
      description.write('Fecha: $dateLabel<br/>');
      description.write('Obs: $obs<br/>');
      if (photoRelativePaths.isNotEmpty) {
        description.write('Fotos (${photoRelativePaths.length}):<br/>');
        for (final rel in photoRelativePaths) {
          description.write('<img src="$rel" width="320"/><br/>');
        }
      } else {
        description.write('Fotos: 0');
      }
      description.write(']]>');

      buffer.writeln('<Placemark>');
      buffer.writeln('<name>${pointId}</name>');
      buffer.writeln('<description>${description.toString()}</description>');
      buffer.writeln('<Point>');
      buffer.writeln('<coordinates>${c.longitude},${c.latitude},${c.altitude}</coordinates>');
      buffer.writeln('</Point>');
      buffer.writeln('</Placemark>');
    }

    buffer.writeln('</Document>');
    buffer.writeln('</kml>');

    final kmlBytes = utf8.encode(buffer.toString());
    archive.addFile(ArchiveFile('doc.kml', kmlBytes.length, kmlBytes));

    final encoder = ZipEncoder();
    final kmzBytes = encoder.encode(archive) ?? <int>[];

    final docsDir = await getApplicationDocumentsDirectory();
    final now = DateTime.now();
    String two(int n) => n.toString().padLeft(2, '0');
    final fileName =
        'pinpoint_${now.year}${two(now.month)}${two(now.day)}_${two(now.hour)}${two(now.minute)}.kmz';
    final file = File(p.join(docsDir.path, fileName));

    await file.writeAsBytes(kmzBytes, flush: true);
    return file;
  }
}
