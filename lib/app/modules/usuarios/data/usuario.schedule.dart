import '../../../core/base/base_schedule.dart';
import 'usuario.model.dart';
import 'usuario.provider.dart';
import 'usuario.repository.dart';

class UsuarioSchedule extends BaseSchedule<Usuario, UsuarioRepository, UsuarioProvider> {
  UsuarioSchedule(super.repository, super.provider);
  @override
  String get featureName => 'usuarios';
}
