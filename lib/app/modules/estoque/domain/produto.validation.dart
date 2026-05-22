import '../../../core/base/base_validation.dart';
import '../data/produto.model.dart';
import '../data/produto.repository.dart';

class ProdutoValidation extends BaseValidation<Produto, ProdutoRepository> {
  const ProdutoValidation(super.repository);
  @override
  Future<void> validateFieldCreate(Produto entity) async {
    if (entity.nome.trim().length < 2) throw Exception('Informe o nome do produto.');
    if (entity.quantidade < 0) throw Exception('Quantidade não pode ser negativa.');
    if (entity.valorUnitario < 0) throw Exception('Valor unitário não pode ser negativo.');
  }
  @override
  Future<void> validateFieldUpdate(Produto entity) => validateFieldCreate(entity);
}
