import '../../../core/base/base_provider.dart';
import 'usuario.model.dart';

class UsuarioProvider extends BaseProvider<Usuario> {
  @override
  String get endpoint => '/usuarios';
  @override
  Usuario fromExternalFormat(Map<String, dynamic> data) => Usuario.fromMap(data);
}
