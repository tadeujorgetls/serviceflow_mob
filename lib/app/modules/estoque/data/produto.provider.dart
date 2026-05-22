import '../../../core/base/base_provider.dart';
import 'produto.model.dart';

class ProdutoProvider extends BaseProvider<Produto> {
  @override
  String get endpoint => '/produtos';
  @override
  Produto fromExternalFormat(Map<String, dynamic> data) => Produto.fromMap(data);
}
