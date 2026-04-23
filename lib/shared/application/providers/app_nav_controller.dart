import 'package:flutter_riverpod/flutter_riverpod.dart';

class AppNavController extends StateNotifier<int> {
  AppNavController() : super(0);
  void setIndex(int index) => state = index;
}

final appNavIndexProvider = StateNotifierProvider<AppNavController, int>(
  (ref) => AppNavController(),
);
