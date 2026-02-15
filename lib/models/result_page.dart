import 'package:json_annotation/json_annotation.dart';

part 'result_page.g.dart';

@JsonSerializable()
class PageInfo {
  @JsonKey(fromJson: _intFromJson, defaultValue: 0)
  final int count;

  @JsonKey(fromJson: _intFromJson, defaultValue: 0)
  final int pages;
  final int currentPage;

  bool get canLoadMore => currentPage < pages;

  const PageInfo({this.count = 0, this.pages = 0, this.currentPage = 1});

  factory PageInfo.fromJson(Map<String, dynamic> json) =>
      _$PageInfoFromJson(json);

  Map<String, dynamic> toJson() => _$PageInfoToJson(this);

  static int _intFromJson(Object? value) => (value as num?)?.toInt() ?? 0;

  PageInfo copy({int? count, int? pages, int? currentPage}) {
    return PageInfo(
      count: count ?? this.count,
      pages: pages ?? this.pages,
      currentPage: currentPage ?? this.currentPage,
    );
  }
}

@JsonSerializable(genericArgumentFactories: true)
class ResultPage<T> {
  final PageInfo info;
  final List<T> results;

  const ResultPage({required this.info, required this.results});

  factory ResultPage.fromJson(
    Map<String, dynamic> json,
    T Function(Object? json) fromJsonT,
  ) => _$ResultPageFromJson(json, fromJsonT);

  Map<String, dynamic> toJson(Object? Function(T value) toJsonT) =>
      _$ResultPageToJson(this, toJsonT);

  ResultPage<T> copy({PageInfo? info, List<T>? results}) {
    return ResultPage<T>(
      info: info ?? this.info,
      results: results ?? this.results,
    );
  }
}
