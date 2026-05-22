import '../../../../core/base/base_controller.dart';
import '../../data/ordem_servico.model.dart';
import '../../data/ordem_servico.repository.dart';
import '../../domain/ordem_servico.service.dart';
import '../../domain/ordem_servico.validation.dart';

class OrdemServicoController extends BaseController<OrdemServico, OrdemServicoRepository, OrdemServicoValidation, OrdemServicoService> {
  OrdemServicoController() : super(OrdemServicoService(OrdemServicoRepository(), OrdemServicoValidation(OrdemServicoRepository())));
}
