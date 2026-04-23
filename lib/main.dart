import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pin_point_gis/core/theme/app_theme.dart';
import 'package:pin_point_gis/features/splash/presentation/splash_screen.dart';

void main() {
  runApp(const ProviderScope(child: MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'PinPoint GIS',
      theme: AppTheme.light,
      home: const SplashScreen(),
    );
  }
}
