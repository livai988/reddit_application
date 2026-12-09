// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_UserModel _$UserModelFromJson(Map<String, dynamic> json) => _UserModel(
  name: json['name'] as String,
  profilePic: json['profilePic'] as String,
  banner: json['banner'] as String,
  uid: json['uid'] as String,
  karma: (json['karma'] as num).toInt(),
  awards: _awardsFromJson(json['awards']),
  isAuthenticated: _isAuthenticatedFromJson(json['isAuthenticated']),
);

Map<String, dynamic> _$UserModelToJson(_UserModel instance) =>
    <String, dynamic>{
      'name': instance.name,
      'profilePic': instance.profilePic,
      'banner': instance.banner,
      'uid': instance.uid,
      'karma': instance.karma,
      'awards': instance.awards,
      'isAuthenticated': instance.isAuthenticated,
    };
