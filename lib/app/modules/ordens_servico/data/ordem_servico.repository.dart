import 'package:flutter/foundation.dart';

import '../../../core/base/base_repository.dart';
import 'ordem_servico.model.dart';

class OrdemServicoRepository extends BaseRepository<OrdemServico> {
  @override
  String get tableName => 'ordens_servico';

  @override
  OrdemServico fromMap(Map<String, dynamic> map) => OrdemServico.fromMap(map);

  Future<int> countActive() async {
    if (kIsWeb) {
      final itens = await findAllActive();
      return itens.length;
    }

    final database = await db;
    final result = await database.rawQuery('SELECT COUNT(*) AS total FROM ordens_servico WHERE ativo = 1');
    return result.first['total'] as int? ?? 0;
  }

  Future<double> sumPartsValue() async {
    if (kIsWeb) {
      final itens = await findAllActive();
      return itens.fold<double>(0, (total, item) => total + item.valorPecas);
    }

    final database = await db;
    final result = await database.rawQuery('SELECT SUM(valor_pecas) AS total FROM ordens_servico WHERE ativo = 1');
    return (result.first['total'] as num?)?.toDouble() ?? 0;
  }
}
