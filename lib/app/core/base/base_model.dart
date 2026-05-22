import 'dart:convert';

abstract class BaseModel<T extends BaseModel<T>> {
  final int? id;
  final int isSync;
  final DateTime? createdAt;

  const BaseModel({this.id, this.isSync = 0, this.createdAt});

  Map<String, dynamic> toMap();
  String toJson() => jsonEncode(toMap());
  T copyWith({int? id, int? isSync, DateTime? createdAt});
}
