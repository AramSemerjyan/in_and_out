import 'package:json_annotation/json_annotation.dart';

part 'result_page.g.dart';

@JsonSerializable()
class PageInfo {
  const PageInfo({this.count = 0, this.pages = 0, this.next, this.prev});

  @JsonKey(fromJson: _intFromJson, defaultValue: 0)
  final int count;

  @JsonKey(fromJson: _intFromJson, defaultValue: 0)
  final int pages;

  final String? next;
  final String? prev;

  factory PageInfo.fromJson(Map<String, dynamic> json) =>
      _$PageInfoFromJson(json);

  Map<String, dynamic> toJson() => _$PageInfoToJson(this);

  static int _intFromJson(Object? value) => (value as num?)?.toInt() ?? 0;
}

@JsonSerializable(genericArgumentFactories: true)
class ResultPage<T> {
  const ResultPage({required this.info, required this.results});

  final PageInfo info;
  final List<T> results;

  factory ResultPage.fromJson(
    Map<String, dynamic> json,
    T Function(Object? json) fromJsonT,
  ) => _$ResultPageFromJson(json, fromJsonT);

  Map<String, dynamic> toJson(Object? Function(T value) toJsonT) =>
      _$ResultPageToJson(this, toJsonT);
}
