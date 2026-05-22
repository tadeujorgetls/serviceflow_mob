import '../../modules/clientes/data/cliente.provider.dart';
import '../../modules/clientes/data/cliente.repository.dart';
import '../../modules/clientes/data/cliente.schedule.dart';
import '../../modules/estoque/data/produto.provider.dart';
import '../../modules/estoque/data/produto.repository.dart';
import '../../modules/estoque/data/produto.schedule.dart';
import '../../modules/ordens_servico/data/ordem_servico.provider.dart';
import '../../modules/ordens_servico/data/ordem_servico.repository.dart';
import '../../modules/ordens_servico/data/ordem_servico.schedule.dart';
import '../../modules/usuarios/data/usuario.provider.dart';
import '../../modules/usuarios/data/usuario.repository.dart';
import '../../modules/usuarios/data/usuario.schedule.dart';
import 'schedule_manager.dart';

class SyncSystemInitializer {
  static Future<void> initialize() async {
    final manager = ScheduleManager();
    manager.registerSchedule(ClienteSchedule(ClienteRepository(), ClienteProvider()));
    manager.registerSchedule(UsuarioSchedule(UsuarioRepository(), UsuarioProvider()));
    manager.registerSchedule(OrdemServicoSchedule(OrdemServicoRepository(), OrdemServicoProvider()));
    manager.registerSchedule(ProdutoSchedule(ProdutoRepository(), ProdutoProvider()));
    await manager.initialize();
  }

  static Future<void> forceSyncAll() => ScheduleManager().syncAll();
  static Future<void> syncFeature(String name) => ScheduleManager().syncFeature(name);
}
