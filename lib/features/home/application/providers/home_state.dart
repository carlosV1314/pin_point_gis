class TechnicianSummary {
  final String role;
  final String name;
  final bool online;
  final int captures;
  final int pending;
  final String gps;
  final double capturesDelta; // 0.12 = +12%
  final String pendingLabel;

  const TechnicianSummary({
    required this.role,
    required this.name,
    required this.online,
    required this.captures,
    required this.pending,
    required this.gps,
    required this.capturesDelta,
    required this.pendingLabel,
  });

  TechnicianSummary copyWith({
    String? role,
    String? name,
    bool? online,
    int? captures,
    int? pending,
    String? gps,
    double? capturesDelta,
    String? pendingLabel,
  }) {
    return TechnicianSummary(
      role: role ?? this.role,
      name: name ?? this.name,
      online: online ?? this.online,
      captures: captures ?? this.captures,
      pending: pending ?? this.pending,
      gps: gps ?? this.gps,
      capturesDelta: capturesDelta ?? this.capturesDelta,
      pendingLabel: pendingLabel ?? this.pendingLabel,
    );
  }
}

class RecentCapture {
  final String id;
  final String timeLabel;
  final String statusLabel;
  final bool synced;

  const RecentCapture({
    required this.id,
    required this.timeLabel,
    required this.statusLabel,
    required this.synced,
  });

  RecentCapture copyWith({
    String? id,
    String? timeLabel,
    String? statusLabel,
    bool? synced,
  }) {
    return RecentCapture(
      id: id ?? this.id,
      timeLabel: timeLabel ?? this.timeLabel,
      statusLabel: statusLabel ?? this.statusLabel,
      synced: synced ?? this.synced,
    );
  }
}

class HomeState {
  final TechnicianSummary summary;
  final List<RecentCapture> recentCaptures;
  final int bottomNavIndex;

  const HomeState({
    required this.summary,
    required this.recentCaptures,
    required this.bottomNavIndex,
  });

  factory HomeState.initial() {
    return HomeState(
      summary: const TechnicianSummary(
        role: 'Holo company',
        name: 'PinPointGIS',
        online: true,
        captures: 24,
        pending: 3,
        gps: '40.71 N',
        capturesDelta: 0.12,
        pendingLabel: 'En espera',
      ),
      recentCaptures: const [
        RecentCapture(
          id: 'Capture #8824',
          timeLabel: 'Today · 14:42 PM',
          statusLabel: 'Synced',
          synced: true,
        ),
        RecentCapture(
          id: 'Capture #8823',
          timeLabel: 'Today · 14:20 PM',
          statusLabel: 'Pending',
          synced: false,
        ),
        RecentCapture(
          id: 'Capture #8822',
          timeLabel: 'Today · 13:55 PM',
          statusLabel: 'Synced',
          synced: true,
        ),
      ],
      bottomNavIndex: 0,
    );
  }

  HomeState copyWith({
    TechnicianSummary? summary,
    List<RecentCapture>? recentCaptures,
    int? bottomNavIndex,
  }) {
    return HomeState(
      summary: summary ?? this.summary,
      recentCaptures: recentCaptures ?? this.recentCaptures,
      bottomNavIndex: bottomNavIndex ?? this.bottomNavIndex,
    );
  }
}
