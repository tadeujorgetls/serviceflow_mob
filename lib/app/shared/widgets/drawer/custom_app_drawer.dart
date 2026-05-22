import 'package:flutter/material.dart';

import '../../../core/services/auth_service.dart';
import '../../../core/theme/app_colors.dart';
import '../../../routes/app_routes.dart';

class CustomAppDrawer extends StatelessWidget {
  const CustomAppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        children: [
          DrawerHeader(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Image.asset('assets/images/serviceflow_logo.png', height: 56),
                const SizedBox(height: 8),
                Text('ServiceFlow', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: AppColors.adaptiveText(context))),
              ],
            ),
          ),
          _item(context, Icons.dashboard, 'Dashboard', AppRoutes.home),
          _item(context, Icons.people, 'Clientes', AppRoutes.clientes),
          _item(context, Icons.assignment, 'Ordens de Serviço', AppRoutes.ordensServico),
          _item(context, Icons.inventory, 'Estoque', AppRoutes.estoque),
          _item(context, Icons.bar_chart, 'Relatórios', AppRoutes.relatorios),
          _item(context, Icons.science, 'Laboratório', AppRoutes.laboratorio),
          _item(context, Icons.settings, 'Configurações', AppRoutes.configuracoes),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.logout),
            title: const Text('Sair'),
            onTap: () async {
              await AuthService().logout();
              if (context.mounted) Navigator.pushNamedAndRemoveUntil(context, AppRoutes.login, (_) => false);
            },
          ),
        ],
      ),
    );
  }

  Widget _item(BuildContext context, IconData icon, String label, String route) {
    return ListTile(leading: Icon(icon), title: Text(label), onTap: () => Navigator.pushReplacementNamed(context, route));
  }
}
