// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'result_page.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PageInfo _$PageInfoFromJson(Map<String, dynamic> json) => PageInfo(
  count: json['count'] == null ? 0 : PageInfo._intFromJson(json['count']),
  pages: json['pages'] == null ? 0 : PageInfo._intFromJson(json['pages']),
  next: json['next'] as String?,
  prev: json['prev'] as String?,
);

Map<String, dynamic> _$PageInfoToJson(PageInfo instance) => <String, dynamic>{
  'count': instance.count,
  'pages': instance.pages,
  'next': instance.next,
  'prev': instance.prev,
};

ResultPage<T> _$ResultPageFromJson<T>(
  Map<String, dynamic> json,
  T Function(Object? json) fromJsonT,
) => ResultPage<T>(
  info: PageInfo.fromJson(json['info'] as Map<String, dynamic>),
  results: (json['results'] as List<dynamic>).map(fromJsonT).toList(),
);

Map<String, dynamic> _$ResultPageToJson<T>(
  ResultPage<T> instance,
  Object? Function(T value) toJsonT,
) => <String, dynamic>{
  'info': instance.info,
  'results': instance.results.map(toJsonT).toList(),
};
