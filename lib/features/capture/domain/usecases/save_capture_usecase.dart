import '../entities/capture_entity.dart';
import '../repositories/capture_repository.dart';

class SaveCaptureUseCase {
  final CaptureRepository repository;

  SaveCaptureUseCase(this.repository);

  Future<void> call(CaptureEntity capture) {
    return repository.saveCapture(capture);
  }
}
