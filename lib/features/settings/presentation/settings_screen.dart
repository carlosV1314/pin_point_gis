import 'dart:io';

import 'package:flutter/material.dart';
import 'package:path_provider/path_provider.dart';
import 'package:pin_point_gis/features/settings/presentation/privacy_screen.dart';
import 'package:pin_point_gis/features/settings/presentation/terms_screen.dart';
import 'package:pin_point_gis/shared/widgets/app_bottom_nav.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  static const int _softTotalBytes = 1024 * 1024 * 1024; // 1 GB
  int _usedBytes = 0;
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _refreshUsage();
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    final percent = (_usedBytes / _softTotalBytes).clamp(0.0, 1.0);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: cs.surface,
        foregroundColor: cs.onSurface,
        elevation: 0,
        title: const Text('Ajustes'),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                'ALMACENAMIENTO',
                style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  color: cs.secondary,
                  letterSpacing: 1.2,
                ),
              ),
              const SizedBox(height: 8),
              Container(
                decoration: BoxDecoration(
                  color: cs.surface,
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(color: cs.outline.withOpacity(0.3)),
                ),
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Almacenamiento Local',
                                style: Theme.of(context).textTheme.bodyMedium
                                    ?.copyWith(color: cs.onSurface),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                _loading
                                    ? 'Calculando…'
                                    : '${_formatBytes(_usedBytes)} de 1 GB usado',
                                style: Theme.of(context).textTheme.labelSmall
                                    ?.copyWith(color: cs.secondary),
                              ),
                            ],
                          ),
                        ),
                        Text(
                          _loading ? '--%' : '${(percent * 100).round()}%',
                          style: Theme.of(context).textTheme.labelMedium
                              ?.copyWith(color: Colors.redAccent),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: LinearProgressIndicator(
                        value: _loading ? null : percent,
                        minHeight: 8,
                        backgroundColor: cs.outline.withOpacity(0.15),
                        valueColor: const AlwaysStoppedAnimation<Color>(
                          Colors.redAccent,
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    SizedBox(
                      height: 40,
                      child: OutlinedButton.icon(
                        onPressed: _loading ? null : _clearCache,
                        style: OutlinedButton.styleFrom(
                          foregroundColor: Colors.redAccent,
                          side: const BorderSide(color: Colors.redAccent),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                        icon: const Icon(Icons.delete_sweep_outlined, size: 18),
                        label: const Text('Limpiar Caché'),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              Text(
                'ACERCA DE',
                style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  color: cs.secondary,
                  letterSpacing: 1.2,
                ),
              ),
              const SizedBox(height: 8),
              Material(
                color: cs.surface,
                borderRadius: BorderRadius.circular(18),
                child: Column(
                  children: [
                    ListTile(
                      title: const Text('Versión'),
                      trailing: const Text('1.0.0 (Build 1)'),
                    ),
                    Divider(height: 1, color: cs.outline.withOpacity(0.15)),
                    ListTile(
                      title: const Text('Términos de Servicio'),
                      trailing: const Icon(Icons.chevron_right_rounded),
                      onTap: () {
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (_) => const TermsScreen(),
                          ),
                        );
                      },
                    ),
                    Divider(height: 1, color: cs.outline.withOpacity(0.15)),
                    ListTile(
                      title: const Text('Política de Privacidad'),
                      trailing: const Icon(Icons.chevron_right_rounded),
                      onTap: () {
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (_) => const PrivacyScreen(),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              Center(
                child: Text(
                  'Desarrollado por HOLO',
                  style: Theme.of(
                    context,
                  ).textTheme.labelSmall?.copyWith(color: cs.secondary),
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: const AppBottomNav(),
    );
  }

  Future<void> _refreshUsage() async {
    setState(() => _loading = true);
    try {
      final docs = await getApplicationDocumentsDirectory();
      final temp = await getTemporaryDirectory();
      final docsSize = await _dirSizeSafe(docs);
      final tempSize = await _dirSizeSafe(temp);
      setState(() {
        _usedBytes = docsSize + tempSize;
      });
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  Future<void> _clearCache() async {
    setState(() => _loading = true);
    try {
      final tmp = await getTemporaryDirectory();
      if (await tmp.exists()) {
        for (final entity in tmp.listSync(recursive: true)) {
          try {
            if (entity is File) await entity.delete();
          } catch (_) {}
        }
      }
    } finally {
      await _refreshUsage();
    }
  }

  Future<int> _dirSizeSafe(Directory dir) async {
    int total = 0;
    try {
      if (!await dir.exists()) return 0;
      final lister = dir.list(recursive: true, followLinks: false);
      await for (final entity in lister) {
        if (entity is File) {
          try {
            total += await entity.length();
          } catch (_) {}
        }
      }
    } catch (_) {}
    return total;
  }

  String _formatBytes(int bytes) {
    const kb = 1024;
    const mb = kb * 1024;
    const gb = mb * 1024;
    if (bytes >= gb) return '${(bytes / gb).toStringAsFixed(2)} GB';
    if (bytes >= mb) return '${(bytes / mb).toStringAsFixed(1)} MB';
    if (bytes >= kb) return '${(bytes / kb).toStringAsFixed(0)} KB';
    return '$bytes B';
  }
}
