// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'community_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Community _$CommunityFromJson(Map<String, dynamic> json) => _Community(
  name: json['name'] as String,
  id: json['id'] as String,
  banner: json['banner'] as String,
  avatar: json['avatar'] as String,
  members: (json['members'] as List<dynamic>).map((e) => e as String).toList(),
  mods: (json['mods'] as List<dynamic>).map((e) => e as String).toList(),
);

Map<String, dynamic> _$CommunityToJson(_Community instance) =>
    <String, dynamic>{
      'name': instance.name,
      'id': instance.id,
      'banner': instance.banner,
      'avatar': instance.avatar,
      'members': instance.members,
      'mods': instance.mods,
    };
