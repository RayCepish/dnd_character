import 'package:freezed_annotation/freezed_annotation.dart';

part 'character_model.freezed.dart';
part 'character_model.g.dart';

@freezed
sealed class CharacterModel with _$CharacterModel {
  const factory CharacterModel({
    required String id,
    @JsonKey(name: 'user_id') required String userId,
    required String name,
    required int level,
    @JsonKey(name: 'created_at') required DateTime createdAt,
  }) = _CharacterModel;

  factory CharacterModel.fromJson(Map<String, dynamic> json) =>
      _$CharacterModelFromJson(json);
}
