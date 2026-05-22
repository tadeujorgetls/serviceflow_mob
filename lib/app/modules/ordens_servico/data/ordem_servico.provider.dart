import '../../../core/base/base_provider.dart';
import 'ordem_servico.model.dart';

class OrdemServicoProvider extends BaseProvider<OrdemServico> {
  @override
  String get endpoint => '/ordens-servico';
  @override
  OrdemServico fromExternalFormat(Map<String, dynamic> data) => OrdemServico.fromMap(data);
}
