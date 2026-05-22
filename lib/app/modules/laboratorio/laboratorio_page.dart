import 'dart:convert';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:signature/signature.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../shared/widgets/home/custom_gradient_app_bar.dart';

class LaboratorioPage extends StatefulWidget {
  const LaboratorioPage({super.key});

  @override
  State<LaboratorioPage> createState() => _LaboratorioPageState();
}

class _LaboratorioPageState extends State<LaboratorioPage> {
  String status = 'Aguardando teste.';

  Future<void> _connectivity() async {
    final result = await Connectivity().checkConnectivity();
    if (!mounted) return;
    setState(() => status = 'Conectividade: ${result.map((e) => e.name).join(', ')}');
  }

  Future<void> _camera() async {
    final image = await ImagePicker().pickImage(source: ImageSource.camera);
    if (!mounted) return;
    setState(() => status = image == null ? 'Câmera cancelada.' : 'Imagem capturada: ${image.path}');
  }

  Future<void> _signature() async {
    final result = await showDialog<String>(
      context: context,
      builder: (_) => const _LaboratorioSignatureDialog(),
    );
    if (!mounted) return;
    setState(() => status = result == null ? 'Assinatura cancelada.' : 'Assinatura capturada em Base64.');
  }

  Future<void> _whatsapp() async {
    final uri = Uri.parse('https://wa.me/5500000000000?text=Suporte%20ServiceFlow');
    await launchUrl(uri, mode: LaunchMode.externalApplication);
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: const CustomGradientAppBar(title: 'Laboratório'),
        body: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Card(elevation: 0, child: Padding(padding: const EdgeInsets.all(16), child: Text(status))),
            FilledButton.icon(onPressed: _connectivity, icon: const Icon(Icons.wifi), label: const Text('Testar conectividade')),
            FilledButton.icon(onPressed: _camera, icon: const Icon(Icons.camera), label: const Text('Testar câmera')),
            FilledButton.icon(onPressed: _signature, icon: const Icon(Icons.draw), label: const Text('Testar assinatura')),
            FilledButton.icon(onPressed: _whatsapp, icon: const Icon(Icons.support_agent), label: const Text('Abrir WhatsApp de suporte')),
          ],
        ),
      );
}

class _LaboratorioSignatureDialog extends StatefulWidget {
  const _LaboratorioSignatureDialog();

  @override
  State<_LaboratorioSignatureDialog> createState() => _LaboratorioSignatureDialogState();
}

class _LaboratorioSignatureDialogState extends State<_LaboratorioSignatureDialog> {
  late final SignatureController _controller;

  @override
  void initState() {
    super.initState();
    _controller = SignatureController(penStrokeWidth: 3, penColor: Colors.black);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    final bytes = await _controller.toPngBytes();
    if (!mounted) return;
    Navigator.of(context).pop(bytes == null ? null : base64Encode(bytes));
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Teste de assinatura'),
      content: SizedBox(
        height: 220,
        width: 320,
        child: Signature(controller: _controller, backgroundColor: Colors.white),
      ),
      actions: [
        TextButton(onPressed: _controller.clear, child: const Text('Limpar')),
        FilledButton(onPressed: _submit, child: const Text('Salvar')),
      ],
    );
  }
}
