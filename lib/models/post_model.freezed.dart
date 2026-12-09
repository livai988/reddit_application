// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'post_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PostModel {

 String get id; String get title; String? get link; String? get description; String get communityName; String get communityProfilePic; List<String> get upVotes; List<String> get downVotes; int get commentCount; String get username; String get uid; String get type; DateTime get createdAt; List<String> get awards;
/// Create a copy of PostModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PostModelCopyWith<PostModel> get copyWith => _$PostModelCopyWithImpl<PostModel>(this as PostModel, _$identity);

  /// Serializes this PostModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PostModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PostModel&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.link, _this.link) || other.link == _this.link)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.communityName, _this.communityName) || other.communityName == _this.communityName)&&(identical(other.communityProfilePic, _this.communityProfilePic) || other.communityProfilePic == _this.communityProfilePic)&&const DeepCollectionEquality().equals(other.upVotes, _this.upVotes)&&const DeepCollectionEquality().equals(other.downVotes, _this.downVotes)&&(identical(other.commentCount, _this.commentCount) || other.commentCount == _this.commentCount)&&(identical(other.username, _this.username) || other.username == _this.username)&&(identical(other.uid, _this.uid) || other.uid == _this.uid)&&(identical(other.type, _this.type) || other.type == _this.type)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&const DeepCollectionEquality().equals(other.awards, _this.awards));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PostModel;
  return Object.hash(runtimeType,_this.id,_this.title,_this.link,_this.description,_this.communityName,_this.communityProfilePic,const DeepCollectionEquality().hash(_this.upVotes),const DeepCollectionEquality().hash(_this.downVotes),_this.commentCount,_this.username,_this.uid,_this.type,_this.createdAt,const DeepCollectionEquality().hash(_this.awards));
}

@override
String toString() {
  final _this = this as PostModel;
  return 'PostModel(id: ${_this.id}, title: ${_this.title}, link: ${_this.link}, description: ${_this.description}, communityName: ${_this.communityName}, communityProfilePic: ${_this.communityProfilePic}, upVotes: ${_this.upVotes}, downVotes: ${_this.downVotes}, commentCount: ${_this.commentCount}, username: ${_this.username}, uid: ${_this.uid}, type: ${_this.type}, createdAt: ${_this.createdAt}, awards: ${_this.awards})';
}


}

/// @nodoc
abstract mixin class $PostModelCopyWith<$Res>  {
  factory $PostModelCopyWith(PostModel value, $Res Function(PostModel) _then) = _$PostModelCopyWithImpl;
@useResult
$Res call({
 String id, String title, String? link, String? description, String communityName, String communityProfilePic, List<String> upVotes, List<String> downVotes, int commentCount, String username, String uid, String type, DateTime createdAt, List<String> awards
});




}
/// @nodoc
class _$PostModelCopyWithImpl<$Res>
    implements $PostModelCopyWith<$Res> {
  _$PostModelCopyWithImpl(this._self, this._then);

  final PostModel _self;
  final $Res Function(PostModel) _then;

/// Create a copy of PostModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? link = freezed,Object? description = freezed,Object? communityName = null,Object? communityProfilePic = null,Object? upVotes = null,Object? downVotes = null,Object? commentCount = null,Object? username = null,Object? uid = null,Object? type = null,Object? createdAt = null,Object? awards = null,}) {
  return _then(PostModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,link: freezed == link ? _self.link : link // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,communityName: null == communityName ? _self.communityName : communityName // ignore: cast_nullable_to_non_nullable
as String,communityProfilePic: null == communityProfilePic ? _self.communityProfilePic : communityProfilePic // ignore: cast_nullable_to_non_nullable
as String,upVotes: null == upVotes ? _self.upVotes : upVotes // ignore: cast_nullable_to_non_nullable
as List<String>,downVotes: null == downVotes ? _self.downVotes : downVotes // ignore: cast_nullable_to_non_nullable
as List<String>,commentCount: null == commentCount ? _self.commentCount : commentCount // ignore: cast_nullable_to_non_nullable
as int,username: null == username ? _self.username : username // ignore: cast_nullable_to_non_nullable
as String,uid: null == uid ? _self.uid : uid // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,awards: null == awards ? _self.awards : awards // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [PostModel].
extension PostModelPatterns on PostModel {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PostModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PostModel() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PostModel value)  $default,){
final _that = this;
switch (_that) {
case _PostModel():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PostModel value)?  $default,){
final _that = this;
switch (_that) {
case _PostModel() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String title,  String? link,  String? description,  String communityName,  String communityProfilePic,  List<String> upVotes,  List<String> downVotes,  int commentCount,  String username,  String uid,  String type,  DateTime createdAt,  List<String> awards)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PostModel() when $default != null:
return $default(_that.id,_that.title,_that.link,_that.description,_that.communityName,_that.communityProfilePic,_that.upVotes,_that.downVotes,_that.commentCount,_that.username,_that.uid,_that.type,_that.createdAt,_that.awards);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String title,  String? link,  String? description,  String communityName,  String communityProfilePic,  List<String> upVotes,  List<String> downVotes,  int commentCount,  String username,  String uid,  String type,  DateTime createdAt,  List<String> awards)  $default,) {final _that = this;
switch (_that) {
case _PostModel():
return $default(_that.id,_that.title,_that.link,_that.description,_that.communityName,_that.communityProfilePic,_that.upVotes,_that.downVotes,_that.commentCount,_that.username,_that.uid,_that.type,_that.createdAt,_that.awards);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String title,  String? link,  String? description,  String communityName,  String communityProfilePic,  List<String> upVotes,  List<String> downVotes,  int commentCount,  String username,  String uid,  String type,  DateTime createdAt,  List<String> awards)?  $default,) {final _that = this;
switch (_that) {
case _PostModel() when $default != null:
return $default(_that.id,_that.title,_that.link,_that.description,_that.communityName,_that.communityProfilePic,_that.upVotes,_that.downVotes,_that.commentCount,_that.username,_that.uid,_that.type,_that.createdAt,_that.awards);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PostModel implements PostModel {
  const _PostModel({required this.id, required this.title, required this.link, required this.description, required this.communityName, required this.communityProfilePic, required  List<String> upVotes, required  List<String> downVotes, required this.commentCount, required this.username, required this.uid, required this.type, required this.createdAt, required  List<String> awards}): _upVotes = upVotes,_downVotes = downVotes,_awards = awards;
  factory _PostModel.fromJson(Map<String, dynamic> json) => _$PostModelFromJson(json);

@override final  String id;
@override final  String title;
@override final  String? link;
@override final  String? description;
@override final  String communityName;
@override final  String communityProfilePic;
 final  List<String> _upVotes;
@override List<String> get upVotes {
  if (_upVotes is EqualUnmodifiableListView) return _upVotes;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_upVotes);
}

 final  List<String> _downVotes;
@override List<String> get downVotes {
  if (_downVotes is EqualUnmodifiableListView) return _downVotes;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_downVotes);
}

@override final  int commentCount;
@override final  String username;
@override final  String uid;
@override final  String type;
@override final  DateTime createdAt;
 final  List<String> _awards;
@override List<String> get awards {
  if (_awards is EqualUnmodifiableListView) return _awards;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_awards);
}


/// Create a copy of PostModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PostModelCopyWith<_PostModel> get copyWith => __$PostModelCopyWithImpl<_PostModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PostModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PostModel&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.link, link) || other.link == link)&&(identical(other.description, description) || other.description == description)&&(identical(other.communityName, communityName) || other.communityName == communityName)&&(identical(other.communityProfilePic, communityProfilePic) || other.communityProfilePic == communityProfilePic)&&const DeepCollectionEquality().equals(other.upVotes, _upVotes)&&const DeepCollectionEquality().equals(other.downVotes, _downVotes)&&(identical(other.commentCount, commentCount) || other.commentCount == commentCount)&&(identical(other.username, username) || other.username == username)&&(identical(other.uid, uid) || other.uid == uid)&&(identical(other.type, type) || other.type == type)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&const DeepCollectionEquality().equals(other.awards, _awards));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,title,link,description,communityName,communityProfilePic,const DeepCollectionEquality().hash(_upVotes),const DeepCollectionEquality().hash(_downVotes),commentCount,username,uid,type,createdAt,const DeepCollectionEquality().hash(_awards));
}

@override
String toString() {
    return 'PostModel(id: $id, title: $title, link: $link, description: $description, communityName: $communityName, communityProfilePic: $communityProfilePic, upVotes: $upVotes, downVotes: $downVotes, commentCount: $commentCount, username: $username, uid: $uid, type: $type, createdAt: $createdAt, awards: $awards)';
}


}

/// @nodoc
abstract mixin class _$PostModelCopyWith<$Res> implements $PostModelCopyWith<$Res> {
  factory _$PostModelCopyWith(_PostModel value, $Res Function(_PostModel) _then) = __$PostModelCopyWithImpl;
@override @useResult
$Res call({
 String id, String title, String? link, String? description, String communityName, String communityProfilePic, List<String> upVotes, List<String> downVotes, int commentCount, String username, String uid, String type, DateTime createdAt, List<String> awards
});




}
/// @nodoc
class __$PostModelCopyWithImpl<$Res>
    implements _$PostModelCopyWith<$Res> {
  __$PostModelCopyWithImpl(this._self, this._then);

  final _PostModel _self;
  final $Res Function(_PostModel) _then;

/// Create a copy of PostModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? link = freezed,Object? description = freezed,Object? communityName = null,Object? communityProfilePic = null,Object? upVotes = null,Object? downVotes = null,Object? commentCount = null,Object? username = null,Object? uid = null,Object? type = null,Object? createdAt = null,Object? awards = null,}) {
  return _then(_PostModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,link: freezed == link ? _self.link : link // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,communityName: null == communityName ? _self.communityName : communityName // ignore: cast_nullable_to_non_nullable
as String,communityProfilePic: null == communityProfilePic ? _self.communityProfilePic : communityProfilePic // ignore: cast_nullable_to_non_nullable
as String,upVotes: null == upVotes ? _self._upVotes : upVotes // ignore: cast_nullable_to_non_nullable
as List<String>,downVotes: null == downVotes ? _self._downVotes : downVotes // ignore: cast_nullable_to_non_nullable
as List<String>,commentCount: null == commentCount ? _self.commentCount : commentCount // ignore: cast_nullable_to_non_nullable
as int,username: null == username ? _self.username : username // ignore: cast_nullable_to_non_nullable
as String,uid: null == uid ? _self.uid : uid // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,awards: null == awards ? _self._awards : awards // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}

// dart format on
