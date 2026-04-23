import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'splash_state.dart';

class SplashController extends StateNotifier<SplashState> {
  SplashController() : super(SplashState.loading());

  Future<void> init() async {
    await Future.delayed(const Duration(milliseconds: 1200));
    state = const SplashState(status: SplashStatus.ready);
  }
}

final splashControllerProvider =
    StateNotifierProvider<SplashController, SplashState>(
      (ref) => SplashController(),
    );
