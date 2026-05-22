import 'base_model.dart';
import 'base_repository.dart';

abstract class BaseValidation<E extends BaseModel<E>, R extends BaseRepository<E>> {
  final R repository;
  const BaseValidation(this.repository);

  Future<void> validateFieldCreate(E entity) async {}
  Future<void> validateRulesCreate(E entity) async {}
  Future<void> validateFieldUpdate(E entity) async {}
  Future<void> validateRulesUpdate(E entity) async {}

  Future<void> validateCreate(E entity) async {
    await validateFieldCreate(entity);
    await validateRulesCreate(entity);
  }

  Future<void> validateUpdate(E entity) async {
    await validateFieldUpdate(entity);
    await validateRulesUpdate(entity);
  }
}
