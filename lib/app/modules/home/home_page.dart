import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../routes/app_routes.dart';
import '../../shared/widgets/cards/custom_menu_card.dart';
import '../../shared/widgets/drawer/custom_app_drawer.dart';
import '../../shared/widgets/home/custom_gradient_app_bar.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final modules = [
      _Module('Clientes', 'Cadastro e consulta', Icons.people, AppRoutes.clientes),
      _Module('Ordens de Serviço', 'Abertura e evidências', Icons.assignment, AppRoutes.ordensServico),
      _Module('Relatórios', 'Métricas do sistema', Icons.bar_chart, AppRoutes.relatorios),
      _Module('Laboratório', 'Testes de hardware', Icons.science, AppRoutes.laboratorio),
      _Module('Estoque', 'Produtos e materiais', Icons.inventory, AppRoutes.estoque),
      _Module('Configurações', 'Administração local', Icons.settings, AppRoutes.configuracoes),
    ];

    return Scaffold(
      drawer: const CustomAppDrawer(),
      appBar: const CustomGradientAppBar(title: 'ServiceFlow'),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final crossAxisCount = constraints.maxWidth >= 980 ? 3 : 2;
          final logoHeight = constraints.maxWidth < 420 ? 78.0 : 104.0;

          return Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
                  decoration: BoxDecoration(
                    color: AppColors.adaptiveSurface(context),
                    borderRadius: BorderRadius.circular(24),
                    boxShadow: [BoxShadow(color: Colors.black.withOpacity(.04), blurRadius: 18, offset: const Offset(0, 8))],
                  ),
                  child: Wrap(
                    alignment: WrapAlignment.center,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    spacing: 18,
                    runSpacing: 12,
                    children: [
                      Image.asset('assets/images/serviceflow_logo.png', height: logoHeight, fit: BoxFit.contain),
                      ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 420),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Gestão inteligente de O.S.',
                              style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800, color: AppColors.adaptiveText(context)),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              'Cadastre clientes, registre evidências, acompanhe estoque e opere mesmo sem conexão.',
                              style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: AppColors.adaptiveMuted(context)),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                Expanded(
                  child: GridView.builder(
                    itemCount: modules.length,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: crossAxisCount,
                      crossAxisSpacing: 12,
                      mainAxisSpacing: 12,
                      childAspectRatio: constraints.maxWidth < 420 ? .95 : 1.15,
                    ),
                    itemBuilder: (context, index) {
                      final module = modules[index];
                      return CustomMenuCard(
                        title: module.title,
                        subtitle: module.subtitle,
                        icon: module.icon,
                        onTap: () => Navigator.pushNamed(context, module.route),
                      );
                    },
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _Module {
  final String title;
  final String subtitle;
  final IconData icon;
  final String route;

  const _Module(this.title, this.subtitle, this.icon, this.route);
}
