import '../entities/capture_entity.dart';

abstract class CaptureRepository {
  Future<void> saveCapture(CaptureEntity capture);
  Future<List<CaptureEntity>> getCaptures();
}
