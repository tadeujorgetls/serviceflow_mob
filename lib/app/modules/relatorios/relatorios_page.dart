import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../shared/widgets/home/custom_gradient_app_bar.dart';
import '../clientes/data/cliente.repository.dart';
import '../estoque/data/produto.repository.dart';
import '../ordens_servico/data/ordem_servico.repository.dart';

class RelatoriosPage extends StatefulWidget { const RelatoriosPage({super.key}); @override State<RelatoriosPage> createState() => _RelatoriosPageState(); }

class _RelatoriosPageState extends State<RelatoriosPage> {
  int clientes = 0; int ordens = 0; int baixoEstoque = 0; double valorPecas = 0; bool loading = true;
  @override void initState() { super.initState(); _load(); }
  Future<void> _load() async {
    final clienteList = await ClienteRepository().findAllActive();
    final ordemRepo = OrdemServicoRepository();
    clientes = clienteList.length; ordens = await ordemRepo.countActive(); valorPecas = await ordemRepo.sumPartsValue(); baixoEstoque = await ProdutoRepository().countLowStock();
    if (mounted) setState(() => loading = false);
  }
  @override Widget build(BuildContext context) {
    final currency = NumberFormat.currency(locale: 'pt_BR', symbol: 'R\$');
    return Scaffold(appBar: const CustomGradientAppBar(title: 'Relatórios'), body: loading ? const Center(child: CircularProgressIndicator()) : RefreshIndicator(onRefresh: _load, child: ListView(padding: const EdgeInsets.all(16), children: [
      _card(context, Icons.people, 'Clientes ativos', clientes.toString()),
      _card(context, Icons.assignment, 'Ordens de serviço', ordens.toString()),
      _card(context, Icons.attach_money, 'Valor de peças aplicado', currency.format(valorPecas)),
      _card(context, Icons.warning, 'Produtos em baixo estoque', baixoEstoque.toString()),
    ])));
  }
  Widget _card(BuildContext context, IconData icon, String title, String value) => Card(elevation: 0, child: ListTile(leading: Icon(icon), title: Text(title), trailing: Text(value, style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold))));
}
