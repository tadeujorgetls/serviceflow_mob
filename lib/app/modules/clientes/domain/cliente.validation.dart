import '../../../core/base/base_validation.dart';
import '../data/cliente.model.dart';
import '../data/cliente.repository.dart';

class ClienteValidation extends BaseValidation<Cliente, ClienteRepository> {
  const ClienteValidation(super.repository);

  @override
  Future<void> validateFieldCreate(Cliente entity) async {
    if (entity.nome.trim().length < 3) throw Exception('O nome deve ter pelo menos 3 caracteres.');
    if (!entity.email.contains('@')) throw Exception('Informe um e-mail válido.');
    if (entity.telefone.trim().length < 8) throw Exception('Informe um telefone válido.');
  }

  @override
  Future<void> validateFieldUpdate(Cliente entity) => validateFieldCreate(entity);
}
