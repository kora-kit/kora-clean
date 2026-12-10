// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'conversion.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ConversionPlan {

 String get planId; ConversionKind get kind; int get videoBitrate; int get shortSide; int? get originalSize; int? get estimatedSize;
/// Create a copy of ConversionPlan
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ConversionPlanCopyWith<ConversionPlan> get copyWith => _$ConversionPlanCopyWithImpl<ConversionPlan>(this as ConversionPlan, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ConversionPlan;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ConversionPlan&&(identical(other.planId, _this.planId) || other.planId == _this.planId)&&(identical(other.kind, _this.kind) || other.kind == _this.kind)&&(identical(other.videoBitrate, _this.videoBitrate) || other.videoBitrate == _this.videoBitrate)&&(identical(other.shortSide, _this.shortSide) || other.shortSide == _this.shortSide)&&(identical(other.originalSize, _this.originalSize) || other.originalSize == _this.originalSize)&&(identical(other.estimatedSize, _this.estimatedSize) || other.estimatedSize == _this.estimatedSize));
}


@override
int get hashCode {
  final _this = this as ConversionPlan;
  return Object.hash(runtimeType,_this.planId,_this.kind,_this.videoBitrate,_this.shortSide,_this.originalSize,_this.estimatedSize);
}

@override
String toString() {
  final _this = this as ConversionPlan;
  return 'ConversionPlan(planId: ${_this.planId}, kind: ${_this.kind}, videoBitrate: ${_this.videoBitrate}, shortSide: ${_this.shortSide}, originalSize: ${_this.originalSize}, estimatedSize: ${_this.estimatedSize})';
}


}

/// @nodoc
abstract mixin class $ConversionPlanCopyWith<$Res>  {
  factory $ConversionPlanCopyWith(ConversionPlan value, $Res Function(ConversionPlan) _then) = _$ConversionPlanCopyWithImpl;
@useResult
$Res call({
 String planId, ConversionKind kind, int videoBitrate, int shortSide, int? originalSize, int? estimatedSize
});




}
/// @nodoc
class _$ConversionPlanCopyWithImpl<$Res>
    implements $ConversionPlanCopyWith<$Res> {
  _$ConversionPlanCopyWithImpl(this._self, this._then);

  final ConversionPlan _self;
  final $Res Function(ConversionPlan) _then;

/// Create a copy of ConversionPlan
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? planId = null,Object? kind = null,Object? videoBitrate = null,Object? shortSide = null,Object? originalSize = freezed,Object? estimatedSize = freezed,}) {
  return _then(ConversionPlan(
planId: null == planId ? _self.planId : planId // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as ConversionKind,videoBitrate: null == videoBitrate ? _self.videoBitrate : videoBitrate // ignore: cast_nullable_to_non_nullable
as int,shortSide: null == shortSide ? _self.shortSide : shortSide // ignore: cast_nullable_to_non_nullable
as int,originalSize: freezed == originalSize ? _self.originalSize : originalSize // ignore: cast_nullable_to_non_nullable
as int?,estimatedSize: freezed == estimatedSize ? _self.estimatedSize : estimatedSize // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [ConversionPlan].
extension ConversionPlanPatterns on ConversionPlan {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ConversionPlan value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ConversionPlan() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ConversionPlan value)  $default,){
final _that = this;
switch (_that) {
case _ConversionPlan():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ConversionPlan value)?  $default,){
final _that = this;
switch (_that) {
case _ConversionPlan() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String planId,  ConversionKind kind,  int videoBitrate,  int shortSide,  int? originalSize,  int? estimatedSize)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ConversionPlan() when $default != null:
return $default(_that.planId,_that.kind,_that.videoBitrate,_that.shortSide,_that.originalSize,_that.estimatedSize);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String planId,  ConversionKind kind,  int videoBitrate,  int shortSide,  int? originalSize,  int? estimatedSize)  $default,) {final _that = this;
switch (_that) {
case _ConversionPlan():
return $default(_that.planId,_that.kind,_that.videoBitrate,_that.shortSide,_that.originalSize,_that.estimatedSize);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String planId,  ConversionKind kind,  int videoBitrate,  int shortSide,  int? originalSize,  int? estimatedSize)?  $default,) {final _that = this;
switch (_that) {
case _ConversionPlan() when $default != null:
return $default(_that.planId,_that.kind,_that.videoBitrate,_that.shortSide,_that.originalSize,_that.estimatedSize);case _:
  return null;

}
}

}

/// @nodoc


class _ConversionPlan implements ConversionPlan {
  const _ConversionPlan({required this.planId, required this.kind, required this.videoBitrate, required this.shortSide, this.originalSize, this.estimatedSize});
  

@override final  String planId;
@override final  ConversionKind kind;
@override final  int videoBitrate;
@override final  int shortSide;
@override final  int? originalSize;
@override final  int? estimatedSize;

/// Create a copy of ConversionPlan
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ConversionPlanCopyWith<_ConversionPlan> get copyWith => __$ConversionPlanCopyWithImpl<_ConversionPlan>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ConversionPlan&&(identical(other.planId, planId) || other.planId == planId)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.videoBitrate, videoBitrate) || other.videoBitrate == videoBitrate)&&(identical(other.shortSide, shortSide) || other.shortSide == shortSide)&&(identical(other.originalSize, originalSize) || other.originalSize == originalSize)&&(identical(other.estimatedSize, estimatedSize) || other.estimatedSize == estimatedSize));
}


@override
int get hashCode {
    return Object.hash(runtimeType,planId,kind,videoBitrate,shortSide,originalSize,estimatedSize);
}

@override
String toString() {
    return 'ConversionPlan(planId: $planId, kind: $kind, videoBitrate: $videoBitrate, shortSide: $shortSide, originalSize: $originalSize, estimatedSize: $estimatedSize)';
}


}

/// @nodoc
abstract mixin class _$ConversionPlanCopyWith<$Res> implements $ConversionPlanCopyWith<$Res> {
  factory _$ConversionPlanCopyWith(_ConversionPlan value, $Res Function(_ConversionPlan) _then) = __$ConversionPlanCopyWithImpl;
@override @useResult
$Res call({
 String planId, ConversionKind kind, int videoBitrate, int shortSide, int? originalSize, int? estimatedSize
});




}
/// @nodoc
class __$ConversionPlanCopyWithImpl<$Res>
    implements _$ConversionPlanCopyWith<$Res> {
  __$ConversionPlanCopyWithImpl(this._self, this._then);

  final _ConversionPlan _self;
  final $Res Function(_ConversionPlan) _then;

/// Create a copy of ConversionPlan
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? planId = null,Object? kind = null,Object? videoBitrate = null,Object? shortSide = null,Object? originalSize = freezed,Object? estimatedSize = freezed,}) {
  return _then(_ConversionPlan(
planId: null == planId ? _self.planId : planId // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as ConversionKind,videoBitrate: null == videoBitrate ? _self.videoBitrate : videoBitrate // ignore: cast_nullable_to_non_nullable
as int,shortSide: null == shortSide ? _self.shortSide : shortSide // ignore: cast_nullable_to_non_nullable
as int,originalSize: freezed == originalSize ? _self.originalSize : originalSize // ignore: cast_nullable_to_non_nullable
as int?,estimatedSize: freezed == estimatedSize ? _self.estimatedSize : estimatedSize // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

// dart format on
