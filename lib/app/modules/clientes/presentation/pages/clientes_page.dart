import 'package:flutter/material.dart';

import '../../../../shared/widgets/buttons/custom_primary_button.dart';
import '../../../../shared/widgets/cards/custom_list_card.dart';
import '../../../../shared/widgets/empty_state.dart';
import '../../../../shared/widgets/forms/custom_text_field.dart';
import '../../../../shared/widgets/home/custom_gradient_app_bar.dart';
import '../../data/cliente.model.dart';
import '../controllers/cliente.controller.dart';

class ClientesPage extends StatefulWidget {
  const ClientesPage({super.key});

  @override
  State<ClientesPage> createState() => _ClientesPageState();
}

class _ClientesPageState extends State<ClientesPage> {
  final ClienteController _controller = ClienteController();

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

  Future<void> _openForm([Cliente? cliente]) async {
    final result = await showDialog<Cliente>(
      context: context,
      builder: (_) => _ClienteFormDialog(cliente: cliente),
    );

    if (result == null || !mounted) return;
    await _controller.save(result);
    _showControllerErrorIfNeeded();
  }

  Future<void> _remove(Cliente cliente) async {
    if (cliente.id == null) return;
    await _controller.remove(cliente.id!);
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
      appBar: const CustomGradientAppBar(title: 'Clientes'),
      body: _controller.isLoading
          ? const Center(child: CircularProgressIndicator())
          : _controller.items.isEmpty
              ? const EmptyState(title: 'Nenhum cliente', message: 'Cadastre o primeiro cliente para operar offline.')
              : ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: _controller.items.length,
                  itemBuilder: (context, index) {
                    final item = _controller.items[index];
                    return CustomListCard(
                      title: item.nome,
                      subtitle: '${item.email} • ${item.telefone} • ${item.isSync == 1 ? 'Sync OK' : 'Pendente'}',
                      icon: Icons.person,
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
        child: CustomPrimaryButton(text: 'Novo Cliente', icon: Icons.add, onPressed: () => _openForm()),
      ),
    );
  }
}

class _ClienteFormDialog extends StatefulWidget {
  final Cliente? cliente;

  const _ClienteFormDialog({this.cliente});

  @override
  State<_ClienteFormDialog> createState() => _ClienteFormDialogState();
}

class _ClienteFormDialogState extends State<_ClienteFormDialog> {
  late final TextEditingController _nomeController;
  late final TextEditingController _emailController;
  late final TextEditingController _telefoneController;
  late final TextEditingController _documentoController;

  @override
  void initState() {
    super.initState();
    final cliente = widget.cliente;
    _nomeController = TextEditingController(text: cliente?.nome ?? '');
    _emailController = TextEditingController(text: cliente?.email ?? '');
    _telefoneController = TextEditingController(text: cliente?.telefone ?? '');
    _documentoController = TextEditingController(text: cliente?.documento ?? '');
  }

  @override
  void dispose() {
    _nomeController.dispose();
    _emailController.dispose();
    _telefoneController.dispose();
    _documentoController.dispose();
    super.dispose();
  }

  void _submit() {
    final cliente = widget.cliente;
    Navigator.of(context).pop(
      Cliente(
        id: cliente?.id,
        nome: _nomeController.text.trim(),
        email: _emailController.text.trim(),
        telefone: _telefoneController.text.trim(),
        documento: _documentoController.text.trim(),
        isSync: 0,
        createdAt: cliente?.createdAt ?? DateTime.now(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(widget.cliente == null ? 'Novo Cliente' : 'Editar Cliente'),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CustomTextField(controller: _nomeController, label: 'Nome', icon: Icons.person),
            const SizedBox(height: 12),
            CustomTextField(controller: _emailController, label: 'E-mail', icon: Icons.email, keyboardType: TextInputType.emailAddress),
            const SizedBox(height: 12),
            CustomTextField(controller: _telefoneController, label: 'Telefone', icon: Icons.phone, keyboardType: TextInputType.phone),
            const SizedBox(height: 12),
            CustomTextField(controller: _documentoController, label: 'CPF/CNPJ', icon: Icons.badge),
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
