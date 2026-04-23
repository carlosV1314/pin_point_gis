import 'package:flutter/material.dart';
import 'package:pin_point_gis/features/home/application/providers/home_state.dart';

class TechnicianHeaderCard extends StatelessWidget {
  final TechnicianSummary summary;

  const TechnicianHeaderCard({super.key, required this.summary});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Container(
      decoration: BoxDecoration(
        color: colorScheme.surface,
        borderRadius: BorderRadius.circular(24),
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                height: 56,
                width: 56,
                decoration: BoxDecoration(
                  color: colorScheme.primary.withOpacity(0.08),
                  borderRadius: BorderRadius.circular(18),
                ),
                clipBehavior: Clip.antiAlias,
                child: Image.asset(
                  'assets/icons/app_icon.png',
                  fit: BoxFit.cover,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      summary.role.toUpperCase(),
                      style: Theme.of(context).textTheme.labelSmall?.copyWith(
                        color: colorScheme.secondary,
                        letterSpacing: 1.2,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      summary.name,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        color: colorScheme.onSurface,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: summary.online
                      ? Colors.green.shade50
                      : Colors.orange.shade50,
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 8,
                      height: 8,
                      decoration: BoxDecoration(
                        color: summary.online
                            ? Colors.green
                            : Colors.orange.shade600,
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: 6),
                    Text(
                      summary.online ? 'Online' : 'Offline',
                      style: Theme.of(context).textTheme.labelSmall?.copyWith(
                        color: summary.online
                            ? Colors.green.shade800
                            : Colors.orange.shade800,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              _MetricTile(
                title: 'Capturas',
                value: summary.captures.toString(),
                accent: '+${(summary.capturesDelta * 100).round()}%',
                accentColor: Colors.green,
              ),
              _MetricTile(
                title: 'Pendientes',
                value: summary.pending.toString(),
                accent: summary.pendingLabel,
                accentColor: Colors.orange,
              ),
              _MetricTile(
                title: 'GPS',
                value: summary.gps,
                accent: '',
                accentColor: colorScheme.secondary,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _MetricTile extends StatelessWidget {
  final String title;
  final String value;
  final String accent;
  final Color accentColor;

  const _MetricTile({
    required this.title,
    required this.value,
    required this.accent,
    required this.accentColor,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: Theme.of(
              context,
            ).textTheme.labelSmall?.copyWith(color: colorScheme.secondary),
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: Theme.of(
              context,
            ).textTheme.titleLarge?.copyWith(color: colorScheme.onSurface),
          ),
          if (accent.isNotEmpty) ...[
            const SizedBox(height: 2),
            Text(
              accent,
              style: Theme.of(
                context,
              ).textTheme.labelSmall?.copyWith(color: accentColor),
            ),
          ],
        ],
      ),
    );
  }
}
