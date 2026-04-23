import '../entities/capture_entity.dart';
import '../repositories/capture_repository.dart';

class GetCapturesUseCase {
  final CaptureRepository repository;

  GetCapturesUseCase(this.repository);

  Future<List<CaptureEntity>> call() {
    return repository.getCaptures();
  }
}
