// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'character_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CharacterModel _$CharacterModelFromJson(Map<String, dynamic> json) =>
    _CharacterModel(
      name: json['character_name'] as String,
      level: (json['char_level'] as num).toInt(),
      race: json['race'] as String,
      characterClass: json['class'] as String,
    );

Map<String, dynamic> _$CharacterModelToJson(_CharacterModel instance) =>
    <String, dynamic>{
      'character_name': instance.name,
      'char_level': instance.level,
      'race': instance.race,
      'class': instance.characterClass,
    };
