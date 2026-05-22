import '../../../core/base/base_service.dart';
import '../data/cliente.model.dart';
import '../data/cliente.repository.dart';
import 'cliente.validation.dart';

class ClienteService extends BaseService<Cliente, ClienteRepository, ClienteValidation> {
  const ClienteService(super.repository, super.validation);
}
