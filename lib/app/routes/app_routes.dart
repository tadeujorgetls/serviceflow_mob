import 'package:flutter/material.dart';

import '../modules/auth/login_page.dart';
import '../modules/clientes/presentation/pages/clientes_page.dart';
import '../modules/configuracoes/configuracoes_page.dart';
import '../modules/estoque/presentation/pages/estoque_page.dart';
import '../modules/home/home_page.dart';
import '../modules/laboratorio/laboratorio_page.dart';
import '../modules/ordens_servico/presentation/pages/ordens_servico_page.dart';
import '../modules/relatorios/relatorios_page.dart';

class AppRoutes {
  static const String login = '/';
  static const String home = '/home';
  static const String clientes = '/clientes';
  static const String ordensServico = '/ordens-servico';
  static const String relatorios = '/relatorios';
  static const String laboratorio = '/laboratorio';
  static const String estoque = '/estoque';
  static const String configuracoes = '/configuracoes';

  static Map<String, WidgetBuilder> get routes => {
        login: (_) => const LoginPage(),
        home: (_) => const HomePage(),
        clientes: (_) => const ClientesPage(),
        ordensServico: (_) => const OrdensServicoPage(),
        relatorios: (_) => const RelatoriosPage(),
        laboratorio: (_) => const LaboratorioPage(),
        estoque: (_) => const EstoquePage(),
        configuracoes: (_) => const ConfiguracoesPage(),
      };
}
