import 'package:pin_point_gis/features/capture/domain/entities/capture_entity.dart';
import 'package:pin_point_gis/features/capture/data/datasource/capture_local_datasource.dart';
import 'package:pin_point_gis/shared/infrastructure/database/app_database.dart';
import 'package:pin_point_gis/shared/infrastructure/storage/capture_storage.dart';

class SqfliteCaptureLocalDataSource implements CaptureLocalDataSource {
  @override
  Future<void> saveCapture(CaptureEntity capture) async {
    final db = await AppDatabase.instance.database;
    final now = DateTime.now().toIso8601String();

    await db.transaction((txn) async {
      final captureId = await txn.insert('captures', {
        'latitude': capture.latitude,
        'longitude': capture.longitude,
        'altitude': capture.altitude,
        'accuracy': capture.accuracy,
        'timestamp': capture.timestamp.toIso8601String(),
        'observation': capture.observation,
        'was_offline': capture.wasOffline ? 1 : 0,
        'is_synced': 0,
        'created_at': now,
        'updated_at': now,
      });

      for (var i = 0; i < capture.photoPaths.length; i++) {
        final originalPath = capture.photoPaths[i];
        final storedPath = await CaptureStorage.storeCapturePhoto(
          captureId: captureId,
          sourcePath: originalPath,
          index: i,
        );

        await txn.insert('capture_photos', {
          'capture_id': captureId,
          'file_path': storedPath,
          'order_index': i,
          'created_at': now,
        });
      }
    });
  }

  @override
  Future<List<CaptureEntity>> getCaptures() async {
    final db = await AppDatabase.instance.database;
    final rows = await db.query('captures', orderBy: 'timestamp DESC');

    final List<CaptureEntity> captures = [];
    for (final row in rows) {
      final captureId = row['id'] as int;
      final photos = await db.query(
        'capture_photos',
        where: 'capture_id = ?',
        whereArgs: [captureId],
        orderBy: 'order_index ASC',
      );
      final photoPaths = photos.map((p) => p['file_path'] as String).toList();

      final entity = CaptureEntity(
        latitude: (row['latitude'] as num).toDouble(),
        longitude: (row['longitude'] as num).toDouble(),
        altitude: row['altitude'] != null
            ? (row['altitude'] as num).toDouble()
            : 0,
        accuracy: row['accuracy'] != null
            ? (row['accuracy'] as num).toDouble()
            : 0,
        timestamp: DateTime.parse(row['timestamp'] as String),
        observation: (row['observation'] as String?) ?? '',
        photoPaths: photoPaths,
        wasOffline: (row['was_offline'] as int) == 1,
      );

      captures.add(entity);
    }

    return captures;
  }
}
