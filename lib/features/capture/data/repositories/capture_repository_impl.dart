import 'package:pin_point_gis/features/capture/domain/entities/capture_entity.dart';
import 'package:pin_point_gis/features/capture/domain/repositories/capture_repository.dart';

import '../datasource/capture_local_datasource.dart';

class CaptureRepositoryImpl implements CaptureRepository {
  final CaptureLocalDataSource local;

  CaptureRepositoryImpl(this.local);

  @override
  Future<void> saveCapture(CaptureEntity capture) {
    return local.saveCapture(capture);
  }

  @override
  Future<List<CaptureEntity>> getCaptures() {
    return local.getCaptures();
  }
}
