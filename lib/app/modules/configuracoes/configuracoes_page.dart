import 'package:flutter/material.dart';

import '../../core/logging/log_service.dart';
import '../../core/services/schedule_manager.dart';
import '../../core/services/sync_system_initializer.dart';
import '../../shared/widgets/home/custom_gradient_app_bar.dart';

class ConfiguracoesPage extends StatefulWidget { const ConfiguracoesPage({super.key}); @override State<ConfiguracoesPage> createState() => _ConfiguracoesPageState(); }

class _ConfiguracoesPageState extends State<ConfiguracoesPage> {
  Map<String, dynamic> status = ScheduleManager().getStatus();
  Future<void> _sync() async { await SyncSystemInitializer.forceSyncAll(); setState(() => status = ScheduleManager().getStatus()); if (mounted) ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Sincronização manual executada.'))); }
  Future<void> _cleanup() async { await LogService().cleanupOldLogs(days: 30); if (mounted) ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Logs antigos removidos.'))); }
  @override Widget build(BuildContext context) => Scaffold(appBar: const CustomGradientAppBar(title: 'Configurações'), body: ListView(padding: const EdgeInsets.all(16), children: [
    Card(elevation: 0, child: ListTile(leading: const Icon(Icons.sync), title: const Text('Schedules registrados'), subtitle: Text((status['features'] as List).join(', ')), trailing: Text('${status['schedules']}'))),
    FilledButton.icon(onPressed: _sync, icon: const Icon(Icons.cloud_sync), label: const Text('Forçar sincronização geral')),
    const SizedBox(height: 12),
    OutlinedButton.icon(onPressed: _cleanup, icon: const Icon(Icons.cleaning_services), label: const Text('Limpar logs antigos')),
  ]));
}
