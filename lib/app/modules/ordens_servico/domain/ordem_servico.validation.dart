import '../../../core/base/base_validation.dart';
import '../data/ordem_servico.model.dart';
import '../data/ordem_servico.repository.dart';

class OrdemServicoValidation extends BaseValidation<OrdemServico, OrdemServicoRepository> {
  const OrdemServicoValidation(super.repository);
  @override
  Future<void> validateFieldCreate(OrdemServico entity) async {
    if (entity.clienteId <= 0) throw Exception('Informe um cliente válido.');
    if (entity.tecnicoId <= 0) throw Exception('Informe um técnico válido.');
    if (entity.valorPecas < 0) throw Exception('O valor das peças não pode ser negativo.');
  }
  @override
  Future<void> validateFieldUpdate(OrdemServico entity) => validateFieldCreate(entity);
}
