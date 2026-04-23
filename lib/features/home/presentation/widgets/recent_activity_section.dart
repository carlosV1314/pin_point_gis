import 'package:flutter/material.dart';
import 'package:pin_point_gis/features/capture/presentation/capture_list_screen.dart';
import 'package:pin_point_gis/features/home/application/providers/home_state.dart';

class RecentActivitySection extends StatelessWidget {
  final List<RecentCapture> items;

  const RecentActivitySection({super.key, required this.items});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              'Actividad reciente',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                color: colorScheme.onBackground,
              ),
            ),
            const Spacer(),
            GestureDetector(
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => const CaptureListScreen(),
                  ),
                );
              },
              child: Text(
                'Ver todo',
                style: Theme.of(context)
                    .textTheme
                    .labelMedium
                    ?.copyWith(color: colorScheme.primary),
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Column(
          children: items
              .map(
                (item) => Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: _RecentItemCard(item: item),
                ),
              )
              .toList(),
        ),
      ],
    );
  }
}

class _RecentItemCard extends StatelessWidget {
  final RecentCapture item;

  const _RecentItemCard({required this.item});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final statusColor = item.synced ? Colors.green : Colors.orange;

    return Container(
      decoration: BoxDecoration(
        color: colorScheme.surface,
        borderRadius: BorderRadius.circular(18),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      child: Row(
        children: [
          Container(
            width: 28,
            height: 28,
            decoration: BoxDecoration(
              color: statusColor.withOpacity(0.12),
              shape: BoxShape.circle,
            ),
            child: Icon(
              item.synced ? Icons.check : Icons.pending,
              size: 16,
              color: statusColor,
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.id,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: colorScheme.onSurface,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  item.timeLabel,
                  style: Theme.of(context).textTheme.labelSmall?.copyWith(
                    color: colorScheme.secondary,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: statusColor.withOpacity(0.12),
              borderRadius: BorderRadius.circular(999),
            ),
            child: Text(
              item.statusLabel.toUpperCase(),
              style: Theme.of(
                context,
              ).textTheme.labelSmall?.copyWith(color: statusColor),
            ),
          ),
        ],
      ),
    );
  }
}
