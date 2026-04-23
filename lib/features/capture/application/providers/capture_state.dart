import 'package:pin_point_gis/features/capture/domain/entities/capture_entity.dart';

class CaptureState {
  final double? latitude;
  final double? longitude;
  final double? altitude;
  final double? accuracy;
  final DateTime? timestamp;
  final String observation;
  final List<String> photoPaths;
  final bool wasOffline;
  final bool isSaving;
  final String? error;

  const CaptureState({
    required this.latitude,
    required this.longitude,
    required this.altitude,
    required this.accuracy,
    required this.timestamp,
    required this.observation,
    required this.photoPaths,
    required this.wasOffline,
    required this.isSaving,
    required this.error,
  });

  factory CaptureState.initial() {
    return const CaptureState(
      latitude: -12.046374,
      longitude: -77.042793,
      altitude: 154,
      accuracy: 3.2,
      timestamp: null,
      observation: '',
      photoPaths: [],
      wasOffline: false,
      isSaving: false,
      error: null,
    );
  }

  CaptureState copyWith({
    double? latitude,
    double? longitude,
    double? altitude,
    double? accuracy,
    DateTime? timestamp,
    String? observation,
    List<String>? photoPaths,
    bool? wasOffline,
    bool? isSaving,
    String? error,
  }) {
    return CaptureState(
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      altitude: altitude ?? this.altitude,
      accuracy: accuracy ?? this.accuracy,
      timestamp: timestamp ?? this.timestamp,
      observation: observation ?? this.observation,
      photoPaths: photoPaths ?? this.photoPaths,
      wasOffline: wasOffline ?? this.wasOffline,
      isSaving: isSaving ?? this.isSaving,
      error: error,
    );
  }

  CaptureEntity toEntity() {
    return CaptureEntity(
      latitude: latitude ?? 0,
      longitude: longitude ?? 0,
      altitude: altitude ?? 0,
      accuracy: accuracy ?? 0,
      timestamp: timestamp ?? DateTime.now(),
      observation: observation,
      photoPaths: photoPaths,
      wasOffline: wasOffline,
    );
  }
}
