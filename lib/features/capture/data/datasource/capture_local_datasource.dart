import 'package:pin_point_gis/features/capture/domain/entities/capture_entity.dart';

abstract class CaptureLocalDataSource {
  Future<void> saveCapture(CaptureEntity capture);
  Future<List<CaptureEntity>> getCaptures();
}

class InMemoryCaptureLocalDataSource implements CaptureLocalDataSource {
  final List<CaptureEntity> _storage = [];

  @override
  Future<void> saveCapture(CaptureEntity capture) async {
    _storage.add(capture);
  }

  @override
  Future<List<CaptureEntity>> getCaptures() async {
    return List.unmodifiable(_storage);
  }
}
