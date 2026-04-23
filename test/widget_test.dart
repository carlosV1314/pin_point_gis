import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pin_point_gis/features/splash/application/providers/splash_controller.dart';
import 'package:pin_point_gis/main.dart';

void main() {
  testWidgets('muestra splash inicial', (WidgetTester tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          splashControllerProvider.overrideWith((ref) => _FakeSplashController()),
        ],
        child: const MyApp(),
      ),
    );

    expect(find.text('PinPoint GIS'), findsOneWidget);
    expect(find.text('Field data collection'), findsOneWidget);
  });
}

class _FakeSplashController extends SplashController {
  @override
  Future<void> init() async {}
}
