import 'package:flutter/foundation.dart';

import '../../../core/base/base_repository.dart';
import 'cliente.model.dart';

class ClienteRepository extends BaseRepository<Cliente> {
  @override
  String get tableName => 'clientes';

  @override
  Cliente fromMap(Map<String, dynamic> map) => Cliente.fromMap(map);

  Future<Cliente?> getByDocumento(String documento) async {
    if (kIsWeb) {
      final clientes = await findAll();
      final encontrados = clientes.where((cliente) => cliente.documento == documento).toList();
      return encontrados.isEmpty ? null : encontrados.first;
    }

    final database = await db;
    final result = await database.query(tableName, where: 'documento = ?', whereArgs: [documento], limit: 1);
    if (result.isEmpty) return null;
    return Cliente.fromMap(result.first);
  }
}
