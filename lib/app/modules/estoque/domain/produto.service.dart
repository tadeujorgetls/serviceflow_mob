import '../../../core/base/base_service.dart';
import '../data/produto.model.dart';
import '../data/produto.repository.dart';
import 'produto.validation.dart';

class ProdutoService extends BaseService<Produto, ProdutoRepository, ProdutoValidation> {
  const ProdutoService(super.repository, super.validation);
}
