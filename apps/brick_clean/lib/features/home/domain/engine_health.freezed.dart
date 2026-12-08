// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'engine_health.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$EngineHealth {

 String get version; int get schemaVersion;
/// Create a copy of EngineHealth
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EngineHealthCopyWith<EngineHealth> get copyWith => _$EngineHealthCopyWithImpl<EngineHealth>(this as EngineHealth, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as EngineHealth;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EngineHealth&&(identical(other.version, _this.version) || other.version == _this.version)&&(identical(other.schemaVersion, _this.schemaVersion) || other.schemaVersion == _this.schemaVersion));
}


@override
int get hashCode {
  final _this = this as EngineHealth;
  return Object.hash(runtimeType,_this.version,_this.schemaVersion);
}

@override
String toString() {
  final _this = this as EngineHealth;
  return 'EngineHealth(version: ${_this.version}, schemaVersion: ${_this.schemaVersion})';
}


}

/// @nodoc
abstract mixin class $EngineHealthCopyWith<$Res>  {
  factory $EngineHealthCopyWith(EngineHealth value, $Res Function(EngineHealth) _then) = _$EngineHealthCopyWithImpl;
@useResult
$Res call({
 String version, int schemaVersion
});




}
/// @nodoc
class _$EngineHealthCopyWithImpl<$Res>
    implements $EngineHealthCopyWith<$Res> {
  _$EngineHealthCopyWithImpl(this._self, this._then);

  final EngineHealth _self;
  final $Res Function(EngineHealth) _then;

/// Create a copy of EngineHealth
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? version = null,Object? schemaVersion = null,}) {
  return _then(EngineHealth(
version: null == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as String,schemaVersion: null == schemaVersion ? _self.schemaVersion : schemaVersion // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [EngineHealth].
extension EngineHealthPatterns on EngineHealth {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EngineHealth value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EngineHealth() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EngineHealth value)  $default,){
final _that = this;
switch (_that) {
case _EngineHealth():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EngineHealth value)?  $default,){
final _that = this;
switch (_that) {
case _EngineHealth() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String version,  int schemaVersion)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EngineHealth() when $default != null:
return $default(_that.version,_that.schemaVersion);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String version,  int schemaVersion)  $default,) {final _that = this;
switch (_that) {
case _EngineHealth():
return $default(_that.version,_that.schemaVersion);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String version,  int schemaVersion)?  $default,) {final _that = this;
switch (_that) {
case _EngineHealth() when $default != null:
return $default(_that.version,_that.schemaVersion);case _:
  return null;

}
}

}

/// @nodoc


class _EngineHealth implements EngineHealth {
  const _EngineHealth({required this.version, required this.schemaVersion});
  

@override final  String version;
@override final  int schemaVersion;

/// Create a copy of EngineHealth
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EngineHealthCopyWith<_EngineHealth> get copyWith => __$EngineHealthCopyWithImpl<_EngineHealth>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _EngineHealth&&(identical(other.version, version) || other.version == version)&&(identical(other.schemaVersion, schemaVersion) || other.schemaVersion == schemaVersion));
}


@override
int get hashCode {
    return Object.hash(runtimeType,version,schemaVersion);
}

@override
String toString() {
    return 'EngineHealth(version: $version, schemaVersion: $schemaVersion)';
}


}

/// @nodoc
abstract mixin class _$EngineHealthCopyWith<$Res> implements $EngineHealthCopyWith<$Res> {
  factory _$EngineHealthCopyWith(_EngineHealth value, $Res Function(_EngineHealth) _then) = __$EngineHealthCopyWithImpl;
@override @useResult
$Res call({
 String version, int schemaVersion
});




}
/// @nodoc
class __$EngineHealthCopyWithImpl<$Res>
    implements _$EngineHealthCopyWith<$Res> {
  __$EngineHealthCopyWithImpl(this._self, this._then);

  final _EngineHealth _self;
  final $Res Function(_EngineHealth) _then;

/// Create a copy of EngineHealth
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? version = null,Object? schemaVersion = null,}) {
  return _then(_EngineHealth(
version: null == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as String,schemaVersion: null == schemaVersion ? _self.schemaVersion : schemaVersion // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
