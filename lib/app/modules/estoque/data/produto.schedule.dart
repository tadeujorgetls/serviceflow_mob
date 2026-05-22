import '../../../core/base/base_schedule.dart';
import 'produto.model.dart';
import 'produto.provider.dart';
import 'produto.repository.dart';

class ProdutoSchedule extends BaseSchedule<Produto, ProdutoRepository, ProdutoProvider> {
  ProdutoSchedule(super.repository, super.provider);
  @override
  String get featureName => 'produtos';
}
