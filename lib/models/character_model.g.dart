// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'character_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CharacterPlace _$CharacterPlaceFromJson(Map<String, dynamic> json) =>
    CharacterPlace(
      name: json['name'] as String? ?? '',
      url: json['url'] as String? ?? '',
    );

Map<String, dynamic> _$CharacterPlaceToJson(CharacterPlace instance) =>
    <String, dynamic>{'name': instance.name, 'url': instance.url};

CharacterModel _$CharacterModelFromJson(Map<String, dynamic> json) =>
    CharacterModel(
      id: json['id'] == null ? 0 : CharacterModel._intFromJson(json['id']),
      name: json['name'] as String? ?? '',
      status: json['status'] as String? ?? '',
      species: json['species'] as String? ?? '',
      type: json['type'] as String? ?? '',
      gender: json['gender'] as String? ?? '',
      origin: json['origin'] == null
          ? const CharacterPlace()
          : CharacterModel._characterPlaceFromJson(json['origin']),
      location: json['location'] == null
          ? const CharacterPlace()
          : CharacterModel._characterPlaceFromJson(json['location']),
      image: json['image'] as String? ?? '',
      episode: json['episode'] == null
          ? const <String>[]
          : CharacterModel._episodeFromJson(json['episode']),
      url: json['url'] as String? ?? '',
      created: CharacterModel._createdFromJson(json['created']),
    );

Map<String, dynamic> _$CharacterModelToJson(CharacterModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'status': instance.status,
      'species': instance.species,
      'type': instance.type,
      'gender': instance.gender,
      'origin': CharacterModel._characterPlaceToJson(instance.origin),
      'location': CharacterModel._characterPlaceToJson(instance.location),
      'image': instance.image,
      'episode': instance.episode,
      'url': instance.url,
      'created': CharacterModel._createdToJson(instance.created),
    };
