// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'review_item.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ReviewItem {

 String get assetId; String get platformId; MediaKind get kind; DateTime get capturedAt; bool get onDevice; CompoundKind get compound; int get partCount; int? get byteSize; Duration? get duration; bool get favourite; bool get protected;
/// Create a copy of ReviewItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ReviewItemCopyWith<ReviewItem> get copyWith => _$ReviewItemCopyWithImpl<ReviewItem>(this as ReviewItem, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ReviewItem;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ReviewItem&&(identical(other.assetId, _this.assetId) || other.assetId == _this.assetId)&&(identical(other.platformId, _this.platformId) || other.platformId == _this.platformId)&&(identical(other.kind, _this.kind) || other.kind == _this.kind)&&(identical(other.capturedAt, _this.capturedAt) || other.capturedAt == _this.capturedAt)&&(identical(other.onDevice, _this.onDevice) || other.onDevice == _this.onDevice)&&(identical(other.compound, _this.compound) || other.compound == _this.compound)&&(identical(other.partCount, _this.partCount) || other.partCount == _this.partCount)&&(identical(other.byteSize, _this.byteSize) || other.byteSize == _this.byteSize)&&(identical(other.duration, _this.duration) || other.duration == _this.duration)&&(identical(other.favourite, _this.favourite) || other.favourite == _this.favourite)&&(identical(other.protected, _this.protected) || other.protected == _this.protected));
}


@override
int get hashCode {
  final _this = this as ReviewItem;
  return Object.hash(runtimeType,_this.assetId,_this.platformId,_this.kind,_this.capturedAt,_this.onDevice,_this.compound,_this.partCount,_this.byteSize,_this.duration,_this.favourite,_this.protected);
}

@override
String toString() {
  final _this = this as ReviewItem;
  return 'ReviewItem(assetId: ${_this.assetId}, platformId: ${_this.platformId}, kind: ${_this.kind}, capturedAt: ${_this.capturedAt}, onDevice: ${_this.onDevice}, compound: ${_this.compound}, partCount: ${_this.partCount}, byteSize: ${_this.byteSize}, duration: ${_this.duration}, favourite: ${_this.favourite}, protected: ${_this.protected})';
}


}

/// @nodoc
abstract mixin class $ReviewItemCopyWith<$Res>  {
  factory $ReviewItemCopyWith(ReviewItem value, $Res Function(ReviewItem) _then) = _$ReviewItemCopyWithImpl;
@useResult
$Res call({
 String assetId, String platformId, MediaKind kind, DateTime capturedAt, bool onDevice, CompoundKind compound, int partCount, int? byteSize, Duration? duration, bool favourite, bool protected
});




}
/// @nodoc
class _$ReviewItemCopyWithImpl<$Res>
    implements $ReviewItemCopyWith<$Res> {
  _$ReviewItemCopyWithImpl(this._self, this._then);

  final ReviewItem _self;
  final $Res Function(ReviewItem) _then;

/// Create a copy of ReviewItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? assetId = null,Object? platformId = null,Object? kind = null,Object? capturedAt = null,Object? onDevice = null,Object? compound = null,Object? partCount = null,Object? byteSize = freezed,Object? duration = freezed,Object? favourite = null,Object? protected = null,}) {
  return _then(ReviewItem(
assetId: null == assetId ? _self.assetId : assetId // ignore: cast_nullable_to_non_nullable
as String,platformId: null == platformId ? _self.platformId : platformId // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as MediaKind,capturedAt: null == capturedAt ? _self.capturedAt : capturedAt // ignore: cast_nullable_to_non_nullable
as DateTime,onDevice: null == onDevice ? _self.onDevice : onDevice // ignore: cast_nullable_to_non_nullable
as bool,compound: null == compound ? _self.compound : compound // ignore: cast_nullable_to_non_nullable
as CompoundKind,partCount: null == partCount ? _self.partCount : partCount // ignore: cast_nullable_to_non_nullable
as int,byteSize: freezed == byteSize ? _self.byteSize : byteSize // ignore: cast_nullable_to_non_nullable
as int?,duration: freezed == duration ? _self.duration : duration // ignore: cast_nullable_to_non_nullable
as Duration?,favourite: null == favourite ? _self.favourite : favourite // ignore: cast_nullable_to_non_nullable
as bool,protected: null == protected ? _self.protected : protected // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [ReviewItem].
extension ReviewItemPatterns on ReviewItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ReviewItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ReviewItem() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ReviewItem value)  $default,){
final _that = this;
switch (_that) {
case _ReviewItem():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ReviewItem value)?  $default,){
final _that = this;
switch (_that) {
case _ReviewItem() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String assetId,  String platformId,  MediaKind kind,  DateTime capturedAt,  bool onDevice,  CompoundKind compound,  int partCount,  int? byteSize,  Duration? duration,  bool favourite,  bool protected)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ReviewItem() when $default != null:
return $default(_that.assetId,_that.platformId,_that.kind,_that.capturedAt,_that.onDevice,_that.compound,_that.partCount,_that.byteSize,_that.duration,_that.favourite,_that.protected);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String assetId,  String platformId,  MediaKind kind,  DateTime capturedAt,  bool onDevice,  CompoundKind compound,  int partCount,  int? byteSize,  Duration? duration,  bool favourite,  bool protected)  $default,) {final _that = this;
switch (_that) {
case _ReviewItem():
return $default(_that.assetId,_that.platformId,_that.kind,_that.capturedAt,_that.onDevice,_that.compound,_that.partCount,_that.byteSize,_that.duration,_that.favourite,_that.protected);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String assetId,  String platformId,  MediaKind kind,  DateTime capturedAt,  bool onDevice,  CompoundKind compound,  int partCount,  int? byteSize,  Duration? duration,  bool favourite,  bool protected)?  $default,) {final _that = this;
switch (_that) {
case _ReviewItem() when $default != null:
return $default(_that.assetId,_that.platformId,_that.kind,_that.capturedAt,_that.onDevice,_that.compound,_that.partCount,_that.byteSize,_that.duration,_that.favourite,_that.protected);case _:
  return null;

}
}

}

/// @nodoc


class _ReviewItem implements ReviewItem {
  const _ReviewItem({required this.assetId, required this.platformId, required this.kind, required this.capturedAt, required this.onDevice, this.compound = CompoundKind.single, this.partCount = 1, this.byteSize, this.duration, this.favourite = false, this.protected = false});
  

@override final  String assetId;
@override final  String platformId;
@override final  MediaKind kind;
@override final  DateTime capturedAt;
@override final  bool onDevice;
@override@JsonKey() final  CompoundKind compound;
@override@JsonKey() final  int partCount;
@override final  int? byteSize;
@override final  Duration? duration;
@override@JsonKey() final  bool favourite;
@override@JsonKey() final  bool protected;

/// Create a copy of ReviewItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ReviewItemCopyWith<_ReviewItem> get copyWith => __$ReviewItemCopyWithImpl<_ReviewItem>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ReviewItem&&(identical(other.assetId, assetId) || other.assetId == assetId)&&(identical(other.platformId, platformId) || other.platformId == platformId)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.capturedAt, capturedAt) || other.capturedAt == capturedAt)&&(identical(other.onDevice, onDevice) || other.onDevice == onDevice)&&(identical(other.compound, compound) || other.compound == compound)&&(identical(other.partCount, partCount) || other.partCount == partCount)&&(identical(other.byteSize, byteSize) || other.byteSize == byteSize)&&(identical(other.duration, duration) || other.duration == duration)&&(identical(other.favourite, favourite) || other.favourite == favourite)&&(identical(other.protected, protected) || other.protected == protected));
}


@override
int get hashCode {
    return Object.hash(runtimeType,assetId,platformId,kind,capturedAt,onDevice,compound,partCount,byteSize,duration,favourite,protected);
}

@override
String toString() {
    return 'ReviewItem(assetId: $assetId, platformId: $platformId, kind: $kind, capturedAt: $capturedAt, onDevice: $onDevice, compound: $compound, partCount: $partCount, byteSize: $byteSize, duration: $duration, favourite: $favourite, protected: $protected)';
}


}

/// @nodoc
abstract mixin class _$ReviewItemCopyWith<$Res> implements $ReviewItemCopyWith<$Res> {
  factory _$ReviewItemCopyWith(_ReviewItem value, $Res Function(_ReviewItem) _then) = __$ReviewItemCopyWithImpl;
@override @useResult
$Res call({
 String assetId, String platformId, MediaKind kind, DateTime capturedAt, bool onDevice, CompoundKind compound, int partCount, int? byteSize, Duration? duration, bool favourite, bool protected
});




}
/// @nodoc
class __$ReviewItemCopyWithImpl<$Res>
    implements _$ReviewItemCopyWith<$Res> {
  __$ReviewItemCopyWithImpl(this._self, this._then);

  final _ReviewItem _self;
  final $Res Function(_ReviewItem) _then;

/// Create a copy of ReviewItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? assetId = null,Object? platformId = null,Object? kind = null,Object? capturedAt = null,Object? onDevice = null,Object? compound = null,Object? partCount = null,Object? byteSize = freezed,Object? duration = freezed,Object? favourite = null,Object? protected = null,}) {
  return _then(_ReviewItem(
assetId: null == assetId ? _self.assetId : assetId // ignore: cast_nullable_to_non_nullable
as String,platformId: null == platformId ? _self.platformId : platformId // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as MediaKind,capturedAt: null == capturedAt ? _self.capturedAt : capturedAt // ignore: cast_nullable_to_non_nullable
as DateTime,onDevice: null == onDevice ? _self.onDevice : onDevice // ignore: cast_nullable_to_non_nullable
as bool,compound: null == compound ? _self.compound : compound // ignore: cast_nullable_to_non_nullable
as CompoundKind,partCount: null == partCount ? _self.partCount : partCount // ignore: cast_nullable_to_non_nullable
as int,byteSize: freezed == byteSize ? _self.byteSize : byteSize // ignore: cast_nullable_to_non_nullable
as int?,duration: freezed == duration ? _self.duration : duration // ignore: cast_nullable_to_non_nullable
as Duration?,favourite: null == favourite ? _self.favourite : favourite // ignore: cast_nullable_to_non_nullable
as bool,protected: null == protected ? _self.protected : protected // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
