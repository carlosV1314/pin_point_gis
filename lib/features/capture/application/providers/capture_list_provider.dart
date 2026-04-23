import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pin_point_gis/features/capture/data/datasource/capture_local_datasource_impl.dart';
import 'package:pin_point_gis/features/capture/data/repositories/capture_repository_impl.dart';
import 'package:pin_point_gis/features/capture/domain/entities/capture_entity.dart';
import 'package:pin_point_gis/features/capture/domain/usecases/get_captures_usecase.dart';

final captureListProvider = FutureProvider<List<CaptureEntity>>((ref) async {
  final local = SqfliteCaptureLocalDataSource();
  final repo = CaptureRepositoryImpl(local);
  final get = GetCapturesUseCase(repo);

  return get();
});
