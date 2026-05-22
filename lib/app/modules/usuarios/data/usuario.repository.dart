import '../../../core/base/base_repository.dart';
import 'usuario.model.dart';

class UsuarioRepository extends BaseRepository<Usuario> {
  @override
  String get tableName => 'usuarios';

  @override
  Usuario fromMap(Map<String, dynamic> map) => Usuario.fromMap(map);

  Future<Usuario?> findByEmail(String email) async {
    final normalized = email.trim().toLowerCase();

    if (useMemoryDatabase) {
      final users = await findAll();
      final matches = users.where((user) => user.email.toLowerCase() == normalized).toList();
      return matches.isEmpty ? null : matches.first;
    }

    final database = await db;
    final result = await database.query(
      tableName,
      where: 'LOWER(email) = ?',
      whereArgs: [normalized],
      limit: 1,
    );
    if (result.isEmpty) return null;
    return fromMap(result.first);
  }
}
