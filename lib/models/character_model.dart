import 'package:json_annotation/json_annotation.dart';

part 'character_model.g.dart';

@JsonSerializable()
class CharacterPlace {
  const CharacterPlace({this.name = '', this.url = ''});

  @JsonKey(defaultValue: '')
  final String name;

  @JsonKey(defaultValue: '')
  final String url;

  factory CharacterPlace.fromJson(Map<String, dynamic> json) =>
      _$CharacterPlaceFromJson(json);

  Map<String, dynamic> toJson() => _$CharacterPlaceToJson(this);
}

@JsonSerializable()
class CharacterModel {
  const CharacterModel({
    this.id = 0,
    this.name = '',
    this.status = '',
    this.species = '',
    this.type = '',
    this.gender = '',
    this.origin = const CharacterPlace(),
    this.location = const CharacterPlace(),
    this.image = '',
    this.episode = const <String>[],
    this.url = '',
    required this.created,
  });

  @JsonKey(fromJson: _intFromJson, defaultValue: 0)
  final int id;

  @JsonKey(defaultValue: '')
  final String name;

  @JsonKey(defaultValue: '')
  final String status;

  @JsonKey(defaultValue: '')
  final String species;

  @JsonKey(defaultValue: '')
  final String type;

  @JsonKey(defaultValue: '')
  final String gender;

  @JsonKey(fromJson: _characterPlaceFromJson, toJson: _characterPlaceToJson)
  final CharacterPlace origin;

  @JsonKey(fromJson: _characterPlaceFromJson, toJson: _characterPlaceToJson)
  final CharacterPlace location;

  @JsonKey(defaultValue: '')
  final String image;

  @JsonKey(fromJson: _episodeFromJson)
  final List<String> episode;

  @JsonKey(defaultValue: '')
  final String url;

  @JsonKey(fromJson: _createdFromJson, toJson: _createdToJson)
  final DateTime created;

  factory CharacterModel.fromJson(Map<String, dynamic> json) =>
      _$CharacterModelFromJson(json);

  Map<String, dynamic> toJson() => _$CharacterModelToJson(this);

  static int _intFromJson(Object? value) => (value as num?)?.toInt() ?? 0;

  static CharacterPlace _characterPlaceFromJson(Object? json) {
    if (json is Map<String, dynamic>) {
      return CharacterPlace.fromJson(json);
    }
    if (json is Map) {
      return CharacterPlace.fromJson(Map<String, dynamic>.from(json));
    }
    return const CharacterPlace();
  }

  static Map<String, dynamic> _characterPlaceToJson(CharacterPlace value) =>
      value.toJson();

  static List<String> _episodeFromJson(Object? json) {
    if (json is List) {
      return json.map((item) => item.toString()).toList();
    }
    return const <String>[];
  }

  static DateTime _createdFromJson(Object? value) {
    if (value is String) {
      final parsed = DateTime.tryParse(value);
      if (parsed != null) {
        return parsed;
      }
    }
    return DateTime.fromMillisecondsSinceEpoch(0);
  }

  static String _createdToJson(DateTime value) => value.toIso8601String();
}
