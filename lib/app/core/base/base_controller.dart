import 'package:flutter/material.dart';

import '../mixins/loader_mixin.dart';
import '../mixins/messages_mixin.dart';
import 'base_model.dart';
import 'base_repository.dart';
import 'base_service.dart';
import 'base_validation.dart';

abstract class BaseController<E extends BaseModel<E>, R extends BaseRepository<E>, V extends BaseValidation<E, R>, S extends BaseService<E, R, V>> extends ChangeNotifier with LoaderMixin, MessagesMixin {
  final S service;
  BaseController(this.service);

  List<E> items = [];
  String? errorMessage;

  Future<void> load() async {
    await executeOperation(() async {
      items = await service.findAllActive();
    });
  }

  Future<void> save(E entity) async {
    await executeOperation(() async {
      await service.save(entity);
      items = await service.findAllActive();
    });
  }

  Future<void> remove(int id) async {
    await executeOperation(() async {
      await service.delete(id);
      items = await service.findAllActive();
    });
  }

  Future<T?> executeOperation<T>(Future<T> Function() operation) async {
    try {
      showLoading();
      errorMessage = null;
      notifyListeners();
      final result = await operation();
      return result;
    } catch (error) {
      errorMessage = error.toString().replaceFirst('Exception: ', '');
      return null;
    } finally {
      hideLoading();
      notifyListeners();
    }
  }
}
