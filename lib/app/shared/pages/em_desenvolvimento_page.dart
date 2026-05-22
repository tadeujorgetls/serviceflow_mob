import 'package:flutter/material.dart';

import '../widgets/home/custom_gradient_app_bar.dart';

class EmDesenvolvimentoPage extends StatelessWidget {
  final String title;
  const EmDesenvolvimentoPage({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomGradientAppBar(title: title),
      body: const Center(
        child: Padding(
          padding: EdgeInsets.all(24),
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            Icon(Icons.construction, size: 72),
            SizedBox(height: 16),
            Text('Funcionalidade em desenvolvimento', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            SizedBox(height: 8),
            Text('Esta tela utiliza o padrão ServiceFlow para módulos ainda não finalizados.'),
          ]),
        ),
      ),
    );
  }
}
