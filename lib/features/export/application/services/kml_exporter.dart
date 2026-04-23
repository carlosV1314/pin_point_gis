import 'dart:convert';
import 'dart:io';

import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:pin_point_gis/features/capture/domain/entities/capture_entity.dart';

class KmlExporter {
  Future<File> exportToFile(List<CaptureEntity> captures) async {
    final content = buildKml(captures);
    final docsDir = await getApplicationDocumentsDirectory();
    final now = DateTime.now();
    String two(int n) => n.toString().padLeft(2, '0');
    final fileName =
        'pinpoint_${now.year}${two(now.month)}${two(now.day)}_${two(now.hour)}${two(now.minute)}.kml';
    final file = File(p.join(docsDir.path, fileName));
    return file.writeAsString(content, encoding: utf8);
  }

  String buildKml(List<CaptureEntity> captures) {
    final buffer = StringBuffer();

    buffer.writeln('<?xml version="1.0" encoding="UTF-8"?>');
    buffer.writeln('<kml xmlns="http://www.opengis.net/kml/2.2">');
    buffer.writeln('<Document>');
    buffer.writeln('<name>PinPointGIS Export</name>');

    for (var i = 0; i < captures.length; i++) {
      final c = captures[i];
      final name = 'Punto ${i + 1}';
      final obs = c.observation.isNotEmpty
          ? c.observation
          : 'Sin observaciones';
      final date = c.timestamp.toLocal();
      String two(int n) => n.toString().padLeft(2, '0');
      final dateLabel =
          '${date.year}-${two(date.month)}-${two(date.day)} ${two(date.hour)}:${two(date.minute)}';

      buffer.writeln('<Placemark>');
      buffer.writeln('<name>$name</name>');
      buffer.writeln(
        '<description><![CDATA['
        'Fecha: $dateLabel<br/>'
        'Obs: $obs<br/>'
        'Fotos: ${c.photoPaths.length}'
        ']]></description>',
      );
      buffer.writeln('<Point>');
      buffer.writeln(
        '<coordinates>${c.longitude},${c.latitude},${c.altitude}</coordinates>',
      );
      buffer.writeln('</Point>');
      buffer.writeln('</Placemark>');
    }

    buffer.writeln('</Document>');
    buffer.writeln('</kml>');

    return buffer.toString();
  }
}
