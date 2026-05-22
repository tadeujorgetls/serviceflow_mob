import '../../../../core/base/base_controller.dart';
import '../../data/produto.model.dart';
import '../../data/produto.repository.dart';
import '../../domain/produto.service.dart';
import '../../domain/produto.validation.dart';

class ProdutoController extends BaseController<Produto, ProdutoRepository, ProdutoValidation, ProdutoService> {
  ProdutoController() : super(ProdutoService(ProdutoRepository(), ProdutoValidation(ProdutoRepository())));
}
