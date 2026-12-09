// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'notice_board.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$NoticeBoard {

 List<Notice> get notices;/// The server's clock at load time; reference for "2 h ago".
 DateTime get serverTime;/// Notices with a read/unread save on its way to the server.
 Set<String> get savingIds;/// True while "Mark all read" is on its way to the server.
 bool get savingAll;
/// Create a copy of NoticeBoard
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NoticeBoardCopyWith<NoticeBoard> get copyWith => _$NoticeBoardCopyWithImpl<NoticeBoard>(this as NoticeBoard, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as NoticeBoard;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NoticeBoard&&const DeepCollectionEquality().equals(other.notices, _this.notices)&&(identical(other.serverTime, _this.serverTime) || other.serverTime == _this.serverTime)&&const DeepCollectionEquality().equals(other.savingIds, _this.savingIds)&&(identical(other.savingAll, _this.savingAll) || other.savingAll == _this.savingAll));
}


@override
int get hashCode {
  final _this = this as NoticeBoard;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.notices),_this.serverTime,const DeepCollectionEquality().hash(_this.savingIds),_this.savingAll);
}

@override
String toString() {
  final _this = this as NoticeBoard;
  return 'NoticeBoard(notices: ${_this.notices}, serverTime: ${_this.serverTime}, savingIds: ${_this.savingIds}, savingAll: ${_this.savingAll})';
}


}

/// @nodoc
abstract mixin class $NoticeBoardCopyWith<$Res>  {
  factory $NoticeBoardCopyWith(NoticeBoard value, $Res Function(NoticeBoard) _then) = _$NoticeBoardCopyWithImpl;
@useResult
$Res call({
 List<Notice> notices, DateTime serverTime, Set<String> savingIds, bool savingAll
});




}
/// @nodoc
class _$NoticeBoardCopyWithImpl<$Res>
    implements $NoticeBoardCopyWith<$Res> {
  _$NoticeBoardCopyWithImpl(this._self, this._then);

  final NoticeBoard _self;
  final $Res Function(NoticeBoard) _then;

/// Create a copy of NoticeBoard
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? notices = null,Object? serverTime = null,Object? savingIds = null,Object? savingAll = null,}) {
  return _then(NoticeBoard(
notices: null == notices ? _self.notices : notices // ignore: cast_nullable_to_non_nullable
as List<Notice>,serverTime: null == serverTime ? _self.serverTime : serverTime // ignore: cast_nullable_to_non_nullable
as DateTime,savingIds: null == savingIds ? _self.savingIds : savingIds // ignore: cast_nullable_to_non_nullable
as Set<String>,savingAll: null == savingAll ? _self.savingAll : savingAll // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [NoticeBoard].
extension NoticeBoardPatterns on NoticeBoard {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NoticeBoard value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NoticeBoard() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NoticeBoard value)  $default,){
final _that = this;
switch (_that) {
case _NoticeBoard():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NoticeBoard value)?  $default,){
final _that = this;
switch (_that) {
case _NoticeBoard() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<Notice> notices,  DateTime serverTime,  Set<String> savingIds,  bool savingAll)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NoticeBoard() when $default != null:
return $default(_that.notices,_that.serverTime,_that.savingIds,_that.savingAll);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<Notice> notices,  DateTime serverTime,  Set<String> savingIds,  bool savingAll)  $default,) {final _that = this;
switch (_that) {
case _NoticeBoard():
return $default(_that.notices,_that.serverTime,_that.savingIds,_that.savingAll);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<Notice> notices,  DateTime serverTime,  Set<String> savingIds,  bool savingAll)?  $default,) {final _that = this;
switch (_that) {
case _NoticeBoard() when $default != null:
return $default(_that.notices,_that.serverTime,_that.savingIds,_that.savingAll);case _:
  return null;

}
}

}

/// @nodoc


class _NoticeBoard extends NoticeBoard {
  const _NoticeBoard({required  List<Notice> notices, required this.serverTime,  Set<String> savingIds = const <String>{}, this.savingAll = false}): _notices = notices,_savingIds = savingIds,super._();
  

 final  List<Notice> _notices;
@override List<Notice> get notices {
  if (_notices is EqualUnmodifiableListView) return _notices;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_notices);
}

/// The server's clock at load time; reference for "2 h ago".
@override final  DateTime serverTime;
/// Notices with a read/unread save on its way to the server.
 final  Set<String> _savingIds;
/// Notices with a read/unread save on its way to the server.
@override@JsonKey() Set<String> get savingIds {
  if (_savingIds is EqualUnmodifiableSetView) return _savingIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_savingIds);
}

/// True while "Mark all read" is on its way to the server.
@override@JsonKey() final  bool savingAll;

/// Create a copy of NoticeBoard
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NoticeBoardCopyWith<_NoticeBoard> get copyWith => __$NoticeBoardCopyWithImpl<_NoticeBoard>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _NoticeBoard&&const DeepCollectionEquality().equals(other.notices, _notices)&&(identical(other.serverTime, serverTime) || other.serverTime == serverTime)&&const DeepCollectionEquality().equals(other.savingIds, _savingIds)&&(identical(other.savingAll, savingAll) || other.savingAll == savingAll));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_notices),serverTime,const DeepCollectionEquality().hash(_savingIds),savingAll);
}

@override
String toString() {
    return 'NoticeBoard(notices: $notices, serverTime: $serverTime, savingIds: $savingIds, savingAll: $savingAll)';
}


}

/// @nodoc
abstract mixin class _$NoticeBoardCopyWith<$Res> implements $NoticeBoardCopyWith<$Res> {
  factory _$NoticeBoardCopyWith(_NoticeBoard value, $Res Function(_NoticeBoard) _then) = __$NoticeBoardCopyWithImpl;
@override @useResult
$Res call({
 List<Notice> notices, DateTime serverTime, Set<String> savingIds, bool savingAll
});




}
/// @nodoc
class __$NoticeBoardCopyWithImpl<$Res>
    implements _$NoticeBoardCopyWith<$Res> {
  __$NoticeBoardCopyWithImpl(this._self, this._then);

  final _NoticeBoard _self;
  final $Res Function(_NoticeBoard) _then;

/// Create a copy of NoticeBoard
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? notices = null,Object? serverTime = null,Object? savingIds = null,Object? savingAll = null,}) {
  return _then(_NoticeBoard(
notices: null == notices ? _self._notices : notices // ignore: cast_nullable_to_non_nullable
as List<Notice>,serverTime: null == serverTime ? _self.serverTime : serverTime // ignore: cast_nullable_to_non_nullable
as DateTime,savingIds: null == savingIds ? _self._savingIds : savingIds // ignore: cast_nullable_to_non_nullable
as Set<String>,savingAll: null == savingAll ? _self.savingAll : savingAll // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
