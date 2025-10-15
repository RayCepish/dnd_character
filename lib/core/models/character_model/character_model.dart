import 'package:freezed_annotation/freezed_annotation.dart';

part 'character_model.freezed.dart';
part 'character_model.g.dart';

@freezed
sealed class CharacterModel with _$CharacterModel {
  const factory CharacterModel({
    @JsonKey(name: 'character_name') required String name,
    @JsonKey(name: 'char_level') required int level,
    required String race,
    @JsonKey(name: 'class') required String characterClass,
  }) = _CharacterModel;

  factory CharacterModel.fromJson(Map<String, dynamic> json) =>
      _$CharacterModelFromJson(json);
}
