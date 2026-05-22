import '../../../core/base/base_provider.dart';
import 'cliente.model.dart';

class ClienteProvider extends BaseProvider<Cliente> {
  @override
  String get endpoint => '/clientes';

  @override
  Cliente fromExternalFormat(Map<String, dynamic> data) => Cliente.fromMap(data);
}
