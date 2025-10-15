import 'package:freezed_annotation/freezed_annotation.dart';

part 'character_model.freezed.dart';
part 'character_model.g.dart';

@freezed
sealed class CharacterModel with _$CharacterModel {
  const factory CharacterModel({
    @JsonKey(name: 'name') required String name,
    @JsonKey(name: 'level') required int level,

    @JsonKey(name: 'char_class') required String charClass,
    @JsonKey(name: 'race') required String race,
  }) = _CharacterModel;

  factory CharacterModel.fromJson(Map<String, dynamic> json) =>
      _$CharacterModelFromJson(json);
}
