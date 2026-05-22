import '../../../../core/base/base_controller.dart';
import '../../data/cliente.model.dart';
import '../../data/cliente.repository.dart';
import '../../domain/cliente.service.dart';
import '../../domain/cliente.validation.dart';

class ClienteController extends BaseController<Cliente, ClienteRepository, ClienteValidation, ClienteService> {
  ClienteController() : super(ClienteService(ClienteRepository(), ClienteValidation(ClienteRepository())));
}
