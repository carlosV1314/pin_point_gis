import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pin_point_gis/features/capture/data/datasource/capture_local_datasource_impl.dart';
import 'package:pin_point_gis/features/capture/data/repositories/capture_repository_impl.dart';
import 'package:pin_point_gis/features/capture/domain/usecases/get_captures_usecase.dart';
import 'package:pin_point_gis/features/home/application/providers/home_state.dart';

final recentCapturesProvider = FutureProvider<List<RecentCapture>>((ref) async {
  final local = SqfliteCaptureLocalDataSource();
  final repo = CaptureRepositoryImpl(local);
  final get = GetCapturesUseCase(repo);

  final captures = await get();
  final limited = captures.take(5).toList();

  String fmt(DateTime dt) {
    final d = dt.toLocal();
    String two(int n) => n.toString().padLeft(2, '0');
    return '${d.year}-${two(d.month)}-${two(d.day)} ${two(d.hour)}:${two(d.minute)}';
  }

  return limited.map((c) {    final idLabel =
        'Lat ${c.latitude.toStringAsFixed(5)}, Lon ${c.longitude.toStringAsFixed(5)}';
    return RecentCapture(
      id: idLabel,
      timeLabel: fmt(c.timestamp),
      statusLabel: 'Local',
      synced: false,
    );
  }).toList();
});
