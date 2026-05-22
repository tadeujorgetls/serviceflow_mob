import '../../../core/base/base_schedule.dart';
import 'cliente.model.dart';
import 'cliente.provider.dart';
import 'cliente.repository.dart';

class ClienteSchedule extends BaseSchedule<Cliente, ClienteRepository, ClienteProvider> {
  ClienteSchedule(super.repository, super.provider);
  @override
  String get featureName => 'clientes';
}
