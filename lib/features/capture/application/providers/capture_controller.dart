import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:geolocator/geolocator.dart';
import 'package:image_picker/image_picker.dart';
import 'package:pin_point_gis/features/capture/application/providers/capture_state.dart';
import 'package:pin_point_gis/features/capture/data/datasource/capture_local_datasource_impl.dart';
import 'package:pin_point_gis/features/capture/data/repositories/capture_repository_impl.dart';
import 'package:pin_point_gis/features/capture/domain/usecases/get_captures_usecase.dart';
import 'package:pin_point_gis/features/capture/domain/usecases/save_capture_usecase.dart';
import 'package:pin_point_gis/features/home/application/providers/recent_captures_provider.dart';

class CaptureController extends StateNotifier<CaptureState> {
  CaptureController({
    required this.ref,
    required SaveCaptureUseCase saveCaptureUseCase,
    required GetCapturesUseCase getCapturesUseCase,
  }) : _saveCaptureUseCase = saveCaptureUseCase,
       _getCapturesUseCase = getCapturesUseCase,
       super(CaptureState.initial());

  final Ref ref;
  final SaveCaptureUseCase _saveCaptureUseCase;
  final GetCapturesUseCase _getCapturesUseCase;
  final ImagePicker _picker = ImagePicker();

  void updateObservation(String value) {
    state = state.copyWith(observation: value);
  }

  Future<void> openLocationSettings() async {
    await Geolocator.openLocationSettings();
  }

  Future<void> openAppSettings() async {
    await Geolocator.openAppSettings();
  }

  Future<void> ensureHighAccuracyFix() async {
    try {
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        await Geolocator.openLocationSettings();
        return;
      }
      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }
      if (permission == LocationPermission.denied ||
          permission == LocationPermission.deniedForever) {
        await Geolocator.openAppSettings();
        return;
      }

      const settings = LocationSettings(
        accuracy: LocationAccuracy.bestForNavigation,
        distanceFilter: 0,
      );
      try {
        final pos = await Geolocator.getPositionStream(
          locationSettings: settings,
        ).first.timeout(const Duration(seconds: 15));
        state = state.copyWith(
          latitude: pos.latitude,
          longitude: pos.longitude,
          altitude: pos.altitude,
          accuracy: pos.accuracy,
          timestamp: DateTime.now(),
          wasOffline: false,
          error: null,
        );
        return;
      } on TimeoutException {
        await updateGpsPosition();
      }
    } catch (e) {
      state = state.copyWith(
        wasOffline: true,
        error: 'No fue posible mejorar la precisión del GPS',
      );
    }
  }

  Future<void> addPhotoFromSource(ImageSource source) async {
    try {
      final picked = await _picker.pickImage(
        source: source,
        maxWidth: 1600,
        maxHeight: 1600,
        imageQuality: 80,
      );
      if (picked == null) return;
      final updated = [...state.photoPaths, picked.path];
      state = state.copyWith(photoPaths: updated, error: null);
    } catch (e) {
      state = state.copyWith(error: 'Error al agregar la foto');
    }
  }

  void removePhoto(int index) {
    if (index < 0 || index >= state.photoPaths.length) return;
    final updated = List<String>.from(state.photoPaths)..removeAt(index);
    state = state.copyWith(photoPaths: updated);
  }

  Future<bool> saveCurrentCapture() async {
    try {
      state = state.copyWith(isSaving: true, error: null);
      await _saveCaptureUseCase(state.toEntity());
      ref.invalidate(recentCapturesProvider);
      state = state.copyWith(isSaving: false);
      return true;
    } catch (e) {
      state = state.copyWith(
        isSaving: false,
        error: 'Error al guardar la captura',
      );
      return false;
    }
  }

  Future<void> refreshCaptures() async {
    await _getCapturesUseCase();
  }

  Future<void> updateGpsPosition() async {
    try {
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        state = state.copyWith(
          wasOffline: true,
          error: 'Servicio de ubicación desactivado',
        );
        return;
      }

      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }
      if (permission == LocationPermission.denied ||
          permission == LocationPermission.deniedForever) {
        state = state.copyWith(
          wasOffline: true,
          error: 'Permiso de ubicación denegado',
        );
        return;
      }

      Position position;
      try {
        position = await Geolocator.getCurrentPosition(
          desiredAccuracy: LocationAccuracy.bestForNavigation,
          timeLimit: const Duration(seconds: 10),
        );
        state = state.copyWith(
          latitude: position.latitude,
          longitude: position.longitude,
          altitude: position.altitude,
          accuracy: position.accuracy,
          timestamp: DateTime.now(),
          wasOffline: false,
          error: null,
        );
      } on TimeoutException {
        final last = await Geolocator.getLastKnownPosition();
        if (last != null) {
          state = state.copyWith(
            latitude: last.latitude,
            longitude: last.longitude,
            altitude: last.altitude,
            accuracy: last.accuracy,
            timestamp: DateTime.now(),
            wasOffline: true,
            error: 'Usando última posición conocida por timeout al leer el GPS',
          );
          return;
        }
        state = state.copyWith(
          wasOffline: true,
          error: 'Timeout al leer el GPS y no hay posición cacheada',
        );
      }
    } catch (e) {
      state = state.copyWith(
        wasOffline: true,
        error: 'Error inesperado al obtener la ubicación',
      );
    }
  }
}

final captureControllerProvider =
    StateNotifierProvider.autoDispose<CaptureController, CaptureState>((ref) {
      final local = SqfliteCaptureLocalDataSource();
      final repo = CaptureRepositoryImpl(local);
      final save = SaveCaptureUseCase(repo);
      final get = GetCapturesUseCase(repo);
      return CaptureController(
        ref: ref,
        saveCaptureUseCase: save,
        getCapturesUseCase: get,
      );
    });
