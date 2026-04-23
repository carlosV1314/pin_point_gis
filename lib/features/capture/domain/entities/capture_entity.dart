class CaptureEntity {
  final double latitude;
  final double longitude;
  final double altitude;
  final double accuracy;
  final DateTime timestamp;
  final String observation;
  final List<String> photoPaths;
  final bool wasOffline;

  const CaptureEntity({
    required this.latitude,
    required this.longitude,
    required this.altitude,
    required this.accuracy,
    required this.timestamp,
    required this.observation,
    required this.photoPaths,
    required this.wasOffline,
  });

  CaptureEntity copyWith({
    double? latitude,
    double? longitude,
    double? altitude,
    double? accuracy,
    DateTime? timestamp,
    String? observation,
    List<String>? photoPaths,
    bool? wasOffline,
  }) {
    return CaptureEntity(
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      altitude: altitude ?? this.altitude,
      accuracy: accuracy ?? this.accuracy,
      timestamp: timestamp ?? this.timestamp,
      observation: observation ?? this.observation,
      photoPaths: photoPaths ?? this.photoPaths,
      wasOffline: wasOffline ?? this.wasOffline,
    );
  }
}
