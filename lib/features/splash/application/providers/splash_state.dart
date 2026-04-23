enum SplashStatus { loading, ready, error }

class SplashState {
  final SplashStatus status;
  final String? message;

  const SplashState({required this.status, this.message});

  factory SplashState.loading() =>
      const SplashState(status: SplashStatus.loading);

  SplashState copyWith({SplashStatus? status, String? message}) {
    return SplashState(
      status: status ?? this.status,
      message: message ?? this.message,
    );
  }
}
