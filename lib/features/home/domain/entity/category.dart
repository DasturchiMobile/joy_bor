import 'package:freezed_annotation/freezed_annotation.dart';
import 'dart:convert';

part 'category.freezed.dart';
part 'category.g.dart';

@freezed
class Category with _$Category {
  const factory Category({
    @JsonKey(name: "icon")
    String? icon,
    @JsonKey(name: "name_en")
    String? nameEn,
    @JsonKey(name: "name_ru")
    String? nameRu,
    @JsonKey(name: "name_uz")
    String? nameUz,
  }) = _Category;

  factory Category.fromJson(Map<String, dynamic> json) => _$CategoryFromJson(json);

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}
