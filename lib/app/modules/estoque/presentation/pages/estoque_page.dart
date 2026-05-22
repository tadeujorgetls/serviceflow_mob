import 'package:flutter/material.dart';

import '../../../../shared/widgets/buttons/custom_primary_button.dart';
import '../../../../shared/widgets/cards/custom_list_card.dart';
import '../../../../shared/widgets/empty_state.dart';
import '../../../../shared/widgets/forms/custom_text_field.dart';
import '../../../../shared/widgets/home/custom_gradient_app_bar.dart';
import '../../data/produto.model.dart';
import '../controllers/produto.controller.dart';

class EstoquePage extends StatefulWidget {
  const EstoquePage({super.key});

  @override
  State<EstoquePage> createState() => _EstoquePageState();
}

class _EstoquePageState extends State<EstoquePage> {
  final ProdutoController _controller = ProdutoController();

  @override
  void initState() {
    super.initState();
    _controller.addListener(_onChanged);
    _controller.load();
  }

  @override
  void dispose() {
    _controller.removeListener(_onChanged);
    _controller.dispose();
    super.dispose();
  }

  void _onChanged() {
    if (mounted) setState(() {});
  }

  Future<void> _openForm([Produto? produto]) async {
    final result = await showDialog<Produto>(
      context: context,
      builder: (_) => _ProdutoFormDialog(produto: produto),
    );

    if (result == null || !mounted) return;
    await _controller.save(result);
    _showControllerErrorIfNeeded();
  }

  Future<void> _remove(Produto produto) async {
    if (produto.id == null) return;
    await _controller.remove(produto.id!);
    _showControllerErrorIfNeeded();
  }

  void _showControllerErrorIfNeeded() {
    final error = _controller.errorMessage;
    if (!mounted || error == null || error.isEmpty) return;
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(error)));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomGradientAppBar(title: 'Estoque'),
      body: _controller.isLoading
          ? const Center(child: CircularProgressIndicator())
          : _controller.items.isEmpty
              ? const EmptyState(title: 'Estoque vazio', message: 'Cadastre produtos e materiais utilizados nas O.S.', icon: Icons.inventory)
              : ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: _controller.items.length,
                  itemBuilder: (context, index) {
                    final item = _controller.items[index];
                    return CustomListCard(
                      title: item.nome,
                      subtitle: 'Qtd: ${item.quantidade} • Mín: ${item.quantidadeMinima} • R\$ ${item.valorUnitario.toStringAsFixed(2)} • ${item.abaixoMinimo ? 'Baixo estoque' : 'OK'}',
                      icon: item.abaixoMinimo ? Icons.warning : Icons.inventory,
                      onTap: () => _openForm(item),
                      trailing: IconButton(
                        icon: const Icon(Icons.delete_outline),
                        onPressed: item.id == null ? null : () => _remove(item),
                      ),
                    );
                  },
                ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(16),
        child: CustomPrimaryButton(text: 'Novo Produto', icon: Icons.add, onPressed: () => _openForm()),
      ),
    );
  }
}

class _ProdutoFormDialog extends StatefulWidget {
  final Produto? produto;

  const _ProdutoFormDialog({this.produto});

  @override
  State<_ProdutoFormDialog> createState() => _ProdutoFormDialogState();
}

class _ProdutoFormDialogState extends State<_ProdutoFormDialog> {
  late final TextEditingController _nomeController;
  late final TextEditingController _descricaoController;
  late final TextEditingController _quantidadeController;
  late final TextEditingController _minimoController;
  late final TextEditingController _valorController;

  @override
  void initState() {
    super.initState();
    final produto = widget.produto;
    _nomeController = TextEditingController(text: produto?.nome ?? '');
    _descricaoController = TextEditingController(text: produto?.descricao ?? '');
    _quantidadeController = TextEditingController(text: produto?.quantidade.toString() ?? '0');
    _minimoController = TextEditingController(text: produto?.quantidadeMinima.toString() ?? '0');
    _valorController = TextEditingController(text: produto?.valorUnitario.toString() ?? '0');
  }

  @override
  void dispose() {
    _nomeController.dispose();
    _descricaoController.dispose();
    _quantidadeController.dispose();
    _minimoController.dispose();
    _valorController.dispose();
    super.dispose();
  }

  void _submit() {
    final produto = widget.produto;
    Navigator.of(context).pop(
      Produto(
        id: produto?.id,
        nome: _nomeController.text.trim(),
        descricao: _descricaoController.text.trim(),
        quantidade: int.tryParse(_quantidadeController.text.trim()) ?? 0,
        quantidadeMinima: int.tryParse(_minimoController.text.trim()) ?? 0,
        valorUnitario: double.tryParse(_valorController.text.trim().replaceAll(',', '.')) ?? 0,
        isSync: 0,
        createdAt: produto?.createdAt ?? DateTime.now(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(widget.produto == null ? 'Novo Produto' : 'Editar Produto'),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CustomTextField(controller: _nomeController, label: 'Nome', icon: Icons.inventory),
            const SizedBox(height: 12),
            CustomTextField(controller: _descricaoController, label: 'Descrição', icon: Icons.description),
            const SizedBox(height: 12),
            CustomTextField(controller: _quantidadeController, label: 'Quantidade', icon: Icons.numbers, keyboardType: TextInputType.number),
            const SizedBox(height: 12),
            CustomTextField(controller: _minimoController, label: 'Qtd. mínima', icon: Icons.warning, keyboardType: TextInputType.number),
            const SizedBox(height: 12),
            CustomTextField(controller: _valorController, label: 'Valor unitário', icon: Icons.attach_money, keyboardType: TextInputType.number),
          ],
        ),
      ),
      actions: [
        TextButton(onPressed: () => Navigator.of(context).pop(), child: const Text('Cancelar')),
        FilledButton(onPressed: _submit, child: const Text('Salvar')),
      ],
    );
  }
}
