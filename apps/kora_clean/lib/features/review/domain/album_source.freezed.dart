// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'album_source.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AlbumSummary {

 String get albumId; String get name; int get count;
/// Create a copy of AlbumSummary
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AlbumSummaryCopyWith<AlbumSummary> get copyWith => _$AlbumSummaryCopyWithImpl<AlbumSummary>(this as AlbumSummary, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as AlbumSummary;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AlbumSummary&&(identical(other.albumId, _this.albumId) || other.albumId == _this.albumId)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.count, _this.count) || other.count == _this.count));
}


@override
int get hashCode {
  final _this = this as AlbumSummary;
  return Object.hash(runtimeType,_this.albumId,_this.name,_this.count);
}

@override
String toString() {
  final _this = this as AlbumSummary;
  return 'AlbumSummary(albumId: ${_this.albumId}, name: ${_this.name}, count: ${_this.count})';
}


}

/// @nodoc
abstract mixin class $AlbumSummaryCopyWith<$Res>  {
  factory $AlbumSummaryCopyWith(AlbumSummary value, $Res Function(AlbumSummary) _then) = _$AlbumSummaryCopyWithImpl;
@useResult
$Res call({
 String albumId, String name, int count
});




}
/// @nodoc
class _$AlbumSummaryCopyWithImpl<$Res>
    implements $AlbumSummaryCopyWith<$Res> {
  _$AlbumSummaryCopyWithImpl(this._self, this._then);

  final AlbumSummary _self;
  final $Res Function(AlbumSummary) _then;

/// Create a copy of AlbumSummary
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? albumId = null,Object? name = null,Object? count = null,}) {
  return _then(AlbumSummary(
albumId: null == albumId ? _self.albumId : albumId // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,count: null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [AlbumSummary].
extension AlbumSummaryPatterns on AlbumSummary {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AlbumSummary value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AlbumSummary() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AlbumSummary value)  $default,){
final _that = this;
switch (_that) {
case _AlbumSummary():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AlbumSummary value)?  $default,){
final _that = this;
switch (_that) {
case _AlbumSummary() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String albumId,  String name,  int count)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AlbumSummary() when $default != null:
return $default(_that.albumId,_that.name,_that.count);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String albumId,  String name,  int count)  $default,) {final _that = this;
switch (_that) {
case _AlbumSummary():
return $default(_that.albumId,_that.name,_that.count);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String albumId,  String name,  int count)?  $default,) {final _that = this;
switch (_that) {
case _AlbumSummary() when $default != null:
return $default(_that.albumId,_that.name,_that.count);case _:
  return null;

}
}

}

/// @nodoc


class _AlbumSummary implements AlbumSummary {
  const _AlbumSummary({required this.albumId, required this.name, required this.count});
  

@override final  String albumId;
@override final  String name;
@override final  int count;

/// Create a copy of AlbumSummary
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AlbumSummaryCopyWith<_AlbumSummary> get copyWith => __$AlbumSummaryCopyWithImpl<_AlbumSummary>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AlbumSummary&&(identical(other.albumId, albumId) || other.albumId == albumId)&&(identical(other.name, name) || other.name == name)&&(identical(other.count, count) || other.count == count));
}


@override
int get hashCode {
    return Object.hash(runtimeType,albumId,name,count);
}

@override
String toString() {
    return 'AlbumSummary(albumId: $albumId, name: $name, count: $count)';
}


}

/// @nodoc
abstract mixin class _$AlbumSummaryCopyWith<$Res> implements $AlbumSummaryCopyWith<$Res> {
  factory _$AlbumSummaryCopyWith(_AlbumSummary value, $Res Function(_AlbumSummary) _then) = __$AlbumSummaryCopyWithImpl;
@override @useResult
$Res call({
 String albumId, String name, int count
});




}
/// @nodoc
class __$AlbumSummaryCopyWithImpl<$Res>
    implements _$AlbumSummaryCopyWith<$Res> {
  __$AlbumSummaryCopyWithImpl(this._self, this._then);

  final _AlbumSummary _self;
  final $Res Function(_AlbumSummary) _then;

/// Create a copy of AlbumSummary
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? albumId = null,Object? name = null,Object? count = null,}) {
  return _then(_AlbumSummary(
albumId: null == albumId ? _self.albumId : albumId // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,count: null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
