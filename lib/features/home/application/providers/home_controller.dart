import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'home_state.dart';

class HomeController extends StateNotifier<HomeState> {
  HomeController() : super(HomeState.initial());

  void changeBottomNav(int index) {
    state = state.copyWith(bottomNavIndex: index);
  }

  // Aquí en el futuro puedes añadir métodos como:
  // - refreshSummary()
  // - addRecentCapture(...)
  // - updateOnlineStatus(...)
}

final homeControllerProvider = StateNotifierProvider<HomeController, HomeState>(
  (ref) => HomeController(),
);
