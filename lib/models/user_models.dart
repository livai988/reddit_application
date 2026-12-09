import 'dart:convert';

import 'package:freezed_annotation/freezed_annotation.dart';

part 'user_models.freezed.dart';
part 'user_models.g.dart';

List<String> _awardsFromJson(Object? value) {
  if (value is List) {
    return value.map((award) {
      if (award is! String) {
        throw FormatException('User awards must contain only strings.');
      }
      return award;
    }).toList();
  }

  if (value is String) {
    final normalized = value.trim();
    if (normalized.isEmpty) return [];

    if (normalized.startsWith('[')) {
      final decoded = jsonDecode(normalized);
      if (decoded is! List) {
        throw FormatException('User awards JSON must be a list.');
      }
      return _awardsFromJson(decoded);
    }

    return normalized
        .split(',')
        .map((award) => award.trim())
        .where((award) => award.isNotEmpty)
        .toList();
  }

  throw FormatException('User awards must be a list or a string.');
}

@freezed
abstract class UserModel with _$UserModel {
  const factory UserModel({
    required String name,
    required String profilePic,
    required String banner,
    required String uid,
    required String isAuthenticated,
    required int karma,
    @JsonKey(fromJson: _awardsFromJson) required List<String> awards,
  }) = _UserModel;

  factory UserModel.fromJson(Map<String, dynamic> json) =>
      _$UserModelFromJson(json);
}
