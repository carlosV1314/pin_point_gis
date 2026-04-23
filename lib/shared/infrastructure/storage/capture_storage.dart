import 'dart:io';

import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

class CaptureStorage {
  static Future<String> storeCapturePhoto({
    required int captureId,
    required String sourcePath,
    required int index,
  }) async {
    final docsDir = await getApplicationDocumentsDirectory();
    final captureDir = Directory(
      p.join(docsDir.path, 'captures', '$captureId'),
    );

    if (!await captureDir.exists()) {
      await captureDir.create(recursive: true);
    }

    final ext = p.extension(sourcePath.isNotEmpty ? sourcePath : '.jpg');
    final fileName = '${DateTime.now().millisecondsSinceEpoch}_$index$ext';
    final targetPath = p.join(captureDir.path, fileName);

    final sourceFile = File(sourcePath);
    await sourceFile.copy(targetPath);

    return targetPath;
  }
}
