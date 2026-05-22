import 'base_model.dart';
import 'base_repository.dart';
import 'base_validation.dart';

abstract class BaseService<E extends BaseModel<E>, R extends BaseRepository<E>, V extends BaseValidation<E, R>> {
  final R repository;
  final V validation;
  const BaseService(this.repository, this.validation);

  Future<int> create(E entity) async {
    await validation.validateCreate(entity);
    return repository.insert(entity);
  }

  Future<int> update(E entity) async {
    await validation.validateUpdate(entity);
    return repository.update(entity);
  }

  Future<int> save(E entity) => entity.id == null ? create(entity) : update(entity);
  Future<int> delete(int id) => repository.delete(id);
  Future<List<E>> findAllActive() => repository.findAllActive();
  Future<E?> findById(int id) => repository.findById(id);
}
