import 'package:flutter/foundation.dart';

import '../../../core/base/base_repository.dart';
import 'produto.model.dart';

class ProdutoRepository extends BaseRepository<Produto> {
  @override
  String get tableName => 'produtos';

  @override
  Produto fromMap(Map<String, dynamic> map) => Produto.fromMap(map);

  Future<int> countLowStock() async {
    if (kIsWeb) {
      final produtos = await findAllActive();
      return produtos.where((produto) => produto.quantidade <= produto.quantidadeMinima).length;
    }

    final database = await db;
    final result = await database.rawQuery('SELECT COUNT(*) AS total FROM produtos WHERE ativo = 1 AND quantidade <= quantidade_minima');
    return result.first['total'] as int? ?? 0;
  }
}
