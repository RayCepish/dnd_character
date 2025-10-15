// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'character_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CharacterModel _$CharacterModelFromJson(Map<String, dynamic> json) =>
    _CharacterModel(
      name: json['name'] as String,
      level: (json['level'] as num).toInt(),
      charClass: json['char_class'] as String,
      race: json['race'] as String,
    );

Map<String, dynamic> _$CharacterModelToJson(_CharacterModel instance) =>
    <String, dynamic>{
      'name': instance.name,
      'level': instance.level,
      'char_class': instance.charClass,
      'race': instance.race,
    };
