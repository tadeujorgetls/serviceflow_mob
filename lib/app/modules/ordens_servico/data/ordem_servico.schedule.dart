import '../../../core/base/base_schedule.dart';
import 'ordem_servico.model.dart';
import 'ordem_servico.provider.dart';
import 'ordem_servico.repository.dart';

class OrdemServicoSchedule extends BaseSchedule<OrdemServico, OrdemServicoRepository, OrdemServicoProvider> {
  OrdemServicoSchedule(super.repository, super.provider);
  @override
  String get featureName => 'ordens_servico';
}
