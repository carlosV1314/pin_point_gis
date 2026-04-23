import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pin_point_gis/features/capture/application/providers/connectivity_providers.dart';
import 'package:pin_point_gis/features/home/application/providers/home_controller.dart';
import 'package:pin_point_gis/features/home/application/providers/home_state.dart';
import 'package:pin_point_gis/features/home/application/providers/recent_captures_provider.dart';
import 'package:pin_point_gis/features/capture/application/providers/capture_list_provider.dart';

import 'package:pin_point_gis/features/home/presentation/widgets/technician_header_card.dart';
import 'package:pin_point_gis/features/home/presentation/widgets/quick_actions_section.dart';
import 'package:pin_point_gis/features/home/presentation/widgets/recent_activity_section.dart';
import 'package:pin_point_gis/shared/widgets/app_bottom_nav.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(homeControllerProvider);
    final baseSummary = state.summary;
    final recentAsync = ref.watch(recentCapturesProvider);
    final capturesAsync = ref.watch(captureListProvider);

    final connectivity =
        ref.watch(connectivityStatusProvider).value ??
        ConnectivityStatus.online;
    final isOnline = connectivity == ConnectivityStatus.online;

    final updatedSummary = baseSummary.copyWith(
      online: isOnline,
      captures: capturesAsync.asData?.value.length ?? baseSummary.captures,
      gps: (() {
        final list = capturesAsync.asData?.value;
        if (list != null && list.isNotEmpty) {
          final last = list.first;
          return 'Lat ${last.latitude.toStringAsFixed(2)}';
        }
        return baseSummary.gps;
      })(),
    );

    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      backgroundColor: colorScheme.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TechnicianHeaderCard(summary: updatedSummary),
              const SizedBox(height: 16),
              Text(
                'Acciones rápidas',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  color: colorScheme.onBackground,
                ),
              ),
              const SizedBox(height: 8),
              const QuickActionsSection(),
              const SizedBox(height: 16),
              recentAsync.when(
                data: (items) => RecentActivitySection(items: items),
                loading: () => const Center(child: CircularProgressIndicator()),
                error: (e, st) => Padding(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  child: Text('No se pudieron cargar las capturas recientes'),
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: const AppBottomNav(),
    );
  }
}
