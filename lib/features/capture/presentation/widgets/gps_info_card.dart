import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pin_point_gis/features/capture/application/providers/capture_controller.dart';
import 'package:pin_point_gis/features/capture/application/providers/capture_state.dart';

class GpsInfoCard extends ConsumerWidget {
  final CaptureState state;

  const GpsInfoCard({super.key, required this.state});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final cs = Theme.of(context).colorScheme;

    return Container(
      decoration: BoxDecoration(
        color: cs.surface,
        borderRadius: BorderRadius.circular(24),
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.location_on_rounded, color: cs.primary),
              const SizedBox(width: 8),
              Text(
                'Información GPS',
                style: Theme.of(
                  context,
                ).textTheme.labelLarge?.copyWith(color: cs.onSurface),
              ),
              const Spacer(),
              // if (state.wasOffline)
              //   Container(
              //     padding: const EdgeInsets.symmetric(
              //       horizontal: 8,
              //       vertical: 4,
              //     ),
              //     decoration: BoxDecoration(
              //       color: Colors.orange.shade50,
              //       borderRadius: BorderRadius.circular(999),
              //     ),
              //     child: Text(
              //       'OFFLINE',
              //       style: Theme.of(context).textTheme.labelSmall?.copyWith(
              //         color: Colors.orange.shade700,
              //       ),
              //     ),
              //   ),
              // IconButton(
              //   icon: const Icon(Icons.settings_rounded),
              //   color: cs.primary,
              //   tooltip: 'Abrir ajustes de ubicación',
              //   onPressed: () {
              //     ref
              //         .read(captureControllerProvider.notifier)
              //         .openLocationSettings();
              //   },
              // ),
              IconButton(
                icon: const Icon(Icons.refresh_rounded),
                color: cs.primary,
                tooltip: 'Mejorar precisión',
                onPressed: () {
                  ref
                      .read(captureControllerProvider.notifier)
                      .ensureHighAccuracyFix();
                },
              ),
            ],
          ),
          const SizedBox(height: 12),
          _infoRow('Latitud', state.latitude?.toStringAsFixed(6) ?? '--'),
          _infoRow('Longitud', state.longitude?.toStringAsFixed(6) ?? '--'),
          _infoRow(
            'Altitud',
            state.altitude != null
                ? '${state.altitude!.toStringAsFixed(0)} m'
                : '--',
          ),
          _infoRow(
            'Precisión',
            state.accuracy != null
                ? '+/- ${state.accuracy!.toStringAsFixed(1)} m'
                : '--',
            valueColor: Colors.green,
          ),
          _infoRow(
            'Fecha/Hora',
            (state.timestamp ?? DateTime.now()).toIso8601String().substring(
              0,
              16,
            ),
          ),
        ],
      ),
    );
  }

  Widget _infoRow(String label, String value, {Color? valueColor}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Expanded(
            child: Text(
              label,
              style: const TextStyle(fontSize: 12, color: Color(0xFF6B7280)),
            ),
          ),
          Text(
            value,
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: valueColor ?? const Color(0xFF111827),
            ),
          ),
        ],
      ),
    );
  }
}
