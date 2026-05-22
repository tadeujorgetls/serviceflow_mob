import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:signature/signature.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../shared/widgets/buttons/custom_primary_button.dart';
import '../../../../shared/widgets/cards/custom_list_card.dart';
import '../../../../shared/widgets/empty_state.dart';
import '../../../../shared/widgets/forms/custom_text_field.dart';
import '../../../../shared/widgets/home/custom_gradient_app_bar.dart';
import '../../data/ordem_servico.model.dart';
import '../controllers/ordem_servico.controller.dart';

class OrdensServicoPage extends StatefulWidget {
  const OrdensServicoPage({super.key});

  @override
  State<OrdensServicoPage> createState() => _OrdensServicoPageState();
}

class _OrdensServicoPageState extends State<OrdensServicoPage> {
  final OrdemServicoController _controller = OrdemServicoController();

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

  Future<void> _openForm([OrdemServico? os]) async {
    final result = await showDialog<OrdemServico>(
      context: context,
      builder: (_) => _OrdemServicoFormDialog(ordemServico: os),
    );

    if (result == null || !mounted) return;
    await _controller.save(result);
    _showControllerErrorIfNeeded();
  }

  Future<void> _remove(OrdemServico os) async {
    if (os.id == null) return;
    await _controller.remove(os.id!);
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
      appBar: const CustomGradientAppBar(title: 'Ordens de Serviço'),
      body: _controller.isLoading
          ? const Center(child: CircularProgressIndicator())
          : _controller.items.isEmpty
              ? const EmptyState(title: 'Nenhuma O.S.', message: 'Crie uma ordem de serviço com evidências digitais.', icon: Icons.assignment)
              : ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: _controller.items.length,
                  itemBuilder: (context, index) {
                    final item = _controller.items[index];
                    final evidencias = [
                      if (item.fotoAntes != null) 'foto antes',
                      if (item.fotoDepois != null) 'foto depois',
                      if (item.assinatura != null) 'assinatura',
                    ].join(', ');

                    return CustomListCard(
                      title: 'O.S. #${item.id ?? '-'}',
                      subtitle: 'Cliente ${item.clienteId} • Técnico ${item.tecnicoId} • R\$ ${item.valorPecas.toStringAsFixed(2)} • ${item.isSync == 1 ? 'Sync OK' : 'Pendente'}${evidencias.isEmpty ? '' : ' • $evidencias'}',
                      icon: Icons.assignment,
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
        child: CustomPrimaryButton(text: 'Nova O.S.', icon: Icons.add, onPressed: () => _openForm()),
      ),
    );
  }
}

class _OrdemServicoFormDialog extends StatefulWidget {
  final OrdemServico? ordemServico;

  const _OrdemServicoFormDialog({this.ordemServico});

  @override
  State<_OrdemServicoFormDialog> createState() => _OrdemServicoFormDialogState();
}

class _OrdemServicoFormDialogState extends State<_OrdemServicoFormDialog> {
  final ImagePicker _imagePicker = ImagePicker();

  late final TextEditingController _clienteIdController;
  late final TextEditingController _tecnicoIdController;
  late final TextEditingController _observacaoController;
  late final TextEditingController _pecasController;
  late final TextEditingController _valorController;

  String? _fotoAntes;
  String? _fotoDepois;
  String? _assinatura;

  @override
  void initState() {
    super.initState();
    final os = widget.ordemServico;
    _clienteIdController = TextEditingController(text: os?.clienteId.toString() ?? '1');
    _tecnicoIdController = TextEditingController(text: os?.tecnicoId.toString() ?? '1');
    _observacaoController = TextEditingController(text: os?.observacao ?? '');
    _pecasController = TextEditingController(text: os?.pecasAplicadas ?? '');
    _valorController = TextEditingController(text: os?.valorPecas.toString() ?? '0');
    _fotoAntes = os?.fotoAntes;
    _fotoDepois = os?.fotoDepois;
    _assinatura = os?.assinatura;
  }

  @override
  void dispose() {
    _clienteIdController.dispose();
    _tecnicoIdController.dispose();
    _observacaoController.dispose();
    _pecasController.dispose();
    _valorController.dispose();
    super.dispose();
  }

  Future<void> _pickImage({required bool before}) async {
    try {
      final image = await _imagePicker.pickImage(source: ImageSource.camera, imageQuality: 75, maxWidth: 1280);
      if (image == null || !mounted) return;
      final bytes = await image.readAsBytes();
      setState(() {
        final encoded = base64Encode(bytes);
        if (before) {
          _fotoAntes = encoded;
        } else {
          _fotoDepois = encoded;
        }
      });
    } catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Não foi possível capturar a imagem: $error')));
    }
  }

  Future<void> _captureSignature() async {
    final result = await showDialog<String>(
      context: context,
      builder: (_) => const _SignatureDialog(),
    );
    if (result != null && mounted) {
      setState(() => _assinatura = result);
    }
  }

  void _submit() {
    final os = widget.ordemServico;
    Navigator.of(context).pop(
      OrdemServico(
        id: os?.id,
        clienteId: int.tryParse(_clienteIdController.text.trim()) ?? 0,
        tecnicoId: int.tryParse(_tecnicoIdController.text.trim()) ?? 0,
        observacao: _observacaoController.text.trim(),
        pecasAplicadas: _pecasController.text.trim(),
        valorPecas: double.tryParse(_valorController.text.trim().replaceAll(',', '.')) ?? 0,
        fotoAntes: _fotoAntes,
        fotoDepois: _fotoDepois,
        assinatura: _assinatura,
        isSync: 0,
        createdAt: os?.createdAt ?? DateTime.now(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(widget.ordemServico == null ? 'Nova O.S.' : 'Editar O.S. #${widget.ordemServico?.id ?? '-'}'),
      content: SizedBox(
        width: 560,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              CustomTextField(controller: _clienteIdController, label: 'ID do Cliente', icon: Icons.person, keyboardType: TextInputType.number),
              const SizedBox(height: 12),
              CustomTextField(controller: _tecnicoIdController, label: 'ID do Técnico', icon: Icons.engineering, keyboardType: TextInputType.number),
              const SizedBox(height: 12),
              CustomTextField(controller: _observacaoController, label: 'Observação', icon: Icons.notes, maxLines: 3),
              const SizedBox(height: 12),
              CustomTextField(controller: _pecasController, label: 'Peças aplicadas', icon: Icons.build),
              const SizedBox(height: 12),
              CustomTextField(controller: _valorController, label: 'Valor das peças', icon: Icons.attach_money, keyboardType: TextInputType.number),
              const SizedBox(height: 16),
              LayoutBuilder(
                builder: (context, constraints) {
                  final compact = constraints.maxWidth < 460;
                  final beforeButton = OutlinedButton.icon(
                    onPressed: () => _pickImage(before: true),
                    icon: const Icon(Icons.camera_alt),
                    label: Text(_fotoAntes == null ? 'Foto antes' : 'Trocar foto antes'),
                  );
                  final afterButton = OutlinedButton.icon(
                    onPressed: () => _pickImage(before: false),
                    icon: const Icon(Icons.camera),
                    label: Text(_fotoDepois == null ? 'Foto depois' : 'Trocar foto depois'),
                  );

                  if (compact) {
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [beforeButton, const SizedBox(height: 8), afterButton],
                    );
                  }
                  return Row(children: [Expanded(child: beforeButton), const SizedBox(width: 8), Expanded(child: afterButton)]);
                },
              ),
              const SizedBox(height: 8),
              OutlinedButton.icon(
                onPressed: _captureSignature,
                icon: const Icon(Icons.draw),
                label: Text(_assinatura == null ? 'Coletar assinatura' : 'Trocar assinatura'),
              ),
              const SizedBox(height: 16),
              _EvidenceSection(fotoAntes: _fotoAntes, fotoDepois: _fotoDepois, assinatura: _assinatura),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(onPressed: () => Navigator.of(context).pop(), child: const Text('Cancelar')),
        FilledButton(onPressed: _submit, child: const Text('Salvar')),
      ],
    );
  }
}

class _SignatureDialog extends StatefulWidget {
  const _SignatureDialog();

  @override
  State<_SignatureDialog> createState() => _SignatureDialogState();
}

class _SignatureDialogState extends State<_SignatureDialog> {
  late final SignatureController _signatureController;

  @override
  void initState() {
    super.initState();
    _signatureController = SignatureController(penStrokeWidth: 3, penColor: Colors.black);
  }

  @override
  void dispose() {
    _signatureController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (_signatureController.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Registre a assinatura antes de salvar.')));
      return;
    }
    final bytes = await _signatureController.toPngBytes();
    if (!mounted) return;
    Navigator.of(context).pop(bytes == null ? null : base64Encode(bytes));
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Assinatura digital'),
      content: SizedBox(
        height: 240,
        width: 360,
        child: DecoratedBox(
          decoration: BoxDecoration(border: Border.all(color: Colors.grey.shade400), borderRadius: BorderRadius.circular(12)),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Signature(controller: _signatureController, backgroundColor: Colors.white),
          ),
        ),
      ),
      actions: [
        TextButton(onPressed: _signatureController.clear, child: const Text('Limpar')),
        TextButton(onPressed: () => Navigator.of(context).pop(), child: const Text('Cancelar')),
        FilledButton(onPressed: _submit, child: const Text('Salvar')),
      ],
    );
  }
}

class _EvidenceSection extends StatelessWidget {
  final String? fotoAntes;
  final String? fotoDepois;
  final String? assinatura;

  const _EvidenceSection({required this.fotoAntes, required this.fotoDepois, required this.assinatura});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final compact = constraints.maxWidth < 520;
        final previews = [
          _EvidencePreview(title: 'Foto antes', data: fotoAntes, icon: Icons.photo_camera),
          _EvidencePreview(title: 'Foto depois', data: fotoDepois, icon: Icons.photo),
          _EvidencePreview(title: 'Assinatura', data: assinatura, icon: Icons.draw, signature: true),
        ];

        if (compact) {
          return Column(children: previews.map((preview) => Padding(padding: const EdgeInsets.only(bottom: 12), child: preview)).toList());
        }

        return Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: previews.map((preview) => Expanded(child: Padding(padding: const EdgeInsets.symmetric(horizontal: 4), child: preview))).toList(),
        );
      },
    );
  }
}

class _EvidencePreview extends StatelessWidget {
  final String title;
  final String? data;
  final IconData icon;
  final bool signature;

  const _EvidencePreview({required this.title, required this.data, required this.icon, this.signature = false});

  @override
  Widget build(BuildContext context) {
    final bytes = _decodeEvidence(data);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      height: signature ? 128 : 150,
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkSurface : Colors.white,
        border: Border.all(color: isDark ? Colors.white24 : Colors.black12),
        borderRadius: BorderRadius.circular(16),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
            color: AppColors.primary.withOpacity(isDark ? .22 : .08),
            child: Row(
              children: [
                Icon(icon, size: 16, color: isDark ? Colors.white : AppColors.primaryDark),
                const SizedBox(width: 6),
                Expanded(child: Text(title, style: TextStyle(fontWeight: FontWeight.w700, color: AppColors.adaptiveText(context), fontSize: 12))),
              ],
            ),
          ),
          Expanded(
            child: bytes == null
                ? Center(
                    child: Padding(
                      padding: const EdgeInsets.all(12),
                      child: Text(
                        data == null ? 'Não cadastrada' : 'Evidência salva em formato legado.',
                        textAlign: TextAlign.center,
                        style: TextStyle(color: AppColors.adaptiveMuted(context), fontSize: 12),
                      ),
                    ),
                  )
                : Container(
                    color: signature ? Colors.white : Colors.transparent,
                    child: Image.memory(bytes, fit: signature ? BoxFit.contain : BoxFit.cover),
                  ),
          ),
        ],
      ),
    );
  }
}

Uint8List? _decodeEvidence(String? value) {
  if (value == null || value.trim().isEmpty) return null;
  try {
    final cleaned = value.contains(',') ? value.split(',').last : value;
    return base64Decode(cleaned);
  } catch (_) {
    return null;
  }
}
