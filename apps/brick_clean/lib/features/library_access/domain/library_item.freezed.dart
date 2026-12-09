// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'library_item.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$LibraryItem {

 String get platformId; MediaKind get kind; DateTime get capturedAt; int get pixelWidth; int get pixelHeight; bool get onDevice; CompoundKind get compound; int get partCount; Duration? get duration; int? get byteSize; bool get screenCapture; String? get burstKey; bool get favourite;
/// Create a copy of LibraryItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LibraryItemCopyWith<LibraryItem> get copyWith => _$LibraryItemCopyWithImpl<LibraryItem>(this as LibraryItem, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as LibraryItem;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LibraryItem&&(identical(other.platformId, _this.platformId) || other.platformId == _this.platformId)&&(identical(other.kind, _this.kind) || other.kind == _this.kind)&&(identical(other.capturedAt, _this.capturedAt) || other.capturedAt == _this.capturedAt)&&(identical(other.pixelWidth, _this.pixelWidth) || other.pixelWidth == _this.pixelWidth)&&(identical(other.pixelHeight, _this.pixelHeight) || other.pixelHeight == _this.pixelHeight)&&(identical(other.onDevice, _this.onDevice) || other.onDevice == _this.onDevice)&&(identical(other.compound, _this.compound) || other.compound == _this.compound)&&(identical(other.partCount, _this.partCount) || other.partCount == _this.partCount)&&(identical(other.duration, _this.duration) || other.duration == _this.duration)&&(identical(other.byteSize, _this.byteSize) || other.byteSize == _this.byteSize)&&(identical(other.screenCapture, _this.screenCapture) || other.screenCapture == _this.screenCapture)&&(identical(other.burstKey, _this.burstKey) || other.burstKey == _this.burstKey)&&(identical(other.favourite, _this.favourite) || other.favourite == _this.favourite));
}


@override
int get hashCode {
  final _this = this as LibraryItem;
  return Object.hash(runtimeType,_this.platformId,_this.kind,_this.capturedAt,_this.pixelWidth,_this.pixelHeight,_this.onDevice,_this.compound,_this.partCount,_this.duration,_this.byteSize,_this.screenCapture,_this.burstKey,_this.favourite);
}

@override
String toString() {
  final _this = this as LibraryItem;
  return 'LibraryItem(platformId: ${_this.platformId}, kind: ${_this.kind}, capturedAt: ${_this.capturedAt}, pixelWidth: ${_this.pixelWidth}, pixelHeight: ${_this.pixelHeight}, onDevice: ${_this.onDevice}, compound: ${_this.compound}, partCount: ${_this.partCount}, duration: ${_this.duration}, byteSize: ${_this.byteSize}, screenCapture: ${_this.screenCapture}, burstKey: ${_this.burstKey}, favourite: ${_this.favourite})';
}


}

/// @nodoc
abstract mixin class $LibraryItemCopyWith<$Res>  {
  factory $LibraryItemCopyWith(LibraryItem value, $Res Function(LibraryItem) _then) = _$LibraryItemCopyWithImpl;
@useResult
$Res call({
 String platformId, MediaKind kind, DateTime capturedAt, int pixelWidth, int pixelHeight, bool onDevice, CompoundKind compound, int partCount, Duration? duration, int? byteSize, bool screenCapture, String? burstKey, bool favourite
});




}
/// @nodoc
class _$LibraryItemCopyWithImpl<$Res>
    implements $LibraryItemCopyWith<$Res> {
  _$LibraryItemCopyWithImpl(this._self, this._then);

  final LibraryItem _self;
  final $Res Function(LibraryItem) _then;

/// Create a copy of LibraryItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? platformId = null,Object? kind = null,Object? capturedAt = null,Object? pixelWidth = null,Object? pixelHeight = null,Object? onDevice = null,Object? compound = null,Object? partCount = null,Object? duration = freezed,Object? byteSize = freezed,Object? screenCapture = null,Object? burstKey = freezed,Object? favourite = null,}) {
  return _then(LibraryItem(
platformId: null == platformId ? _self.platformId : platformId // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as MediaKind,capturedAt: null == capturedAt ? _self.capturedAt : capturedAt // ignore: cast_nullable_to_non_nullable
as DateTime,pixelWidth: null == pixelWidth ? _self.pixelWidth : pixelWidth // ignore: cast_nullable_to_non_nullable
as int,pixelHeight: null == pixelHeight ? _self.pixelHeight : pixelHeight // ignore: cast_nullable_to_non_nullable
as int,onDevice: null == onDevice ? _self.onDevice : onDevice // ignore: cast_nullable_to_non_nullable
as bool,compound: null == compound ? _self.compound : compound // ignore: cast_nullable_to_non_nullable
as CompoundKind,partCount: null == partCount ? _self.partCount : partCount // ignore: cast_nullable_to_non_nullable
as int,duration: freezed == duration ? _self.duration : duration // ignore: cast_nullable_to_non_nullable
as Duration?,byteSize: freezed == byteSize ? _self.byteSize : byteSize // ignore: cast_nullable_to_non_nullable
as int?,screenCapture: null == screenCapture ? _self.screenCapture : screenCapture // ignore: cast_nullable_to_non_nullable
as bool,burstKey: freezed == burstKey ? _self.burstKey : burstKey // ignore: cast_nullable_to_non_nullable
as String?,favourite: null == favourite ? _self.favourite : favourite // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [LibraryItem].
extension LibraryItemPatterns on LibraryItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LibraryItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LibraryItem() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LibraryItem value)  $default,){
final _that = this;
switch (_that) {
case _LibraryItem():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LibraryItem value)?  $default,){
final _that = this;
switch (_that) {
case _LibraryItem() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String platformId,  MediaKind kind,  DateTime capturedAt,  int pixelWidth,  int pixelHeight,  bool onDevice,  CompoundKind compound,  int partCount,  Duration? duration,  int? byteSize,  bool screenCapture,  String? burstKey,  bool favourite)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LibraryItem() when $default != null:
return $default(_that.platformId,_that.kind,_that.capturedAt,_that.pixelWidth,_that.pixelHeight,_that.onDevice,_that.compound,_that.partCount,_that.duration,_that.byteSize,_that.screenCapture,_that.burstKey,_that.favourite);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String platformId,  MediaKind kind,  DateTime capturedAt,  int pixelWidth,  int pixelHeight,  bool onDevice,  CompoundKind compound,  int partCount,  Duration? duration,  int? byteSize,  bool screenCapture,  String? burstKey,  bool favourite)  $default,) {final _that = this;
switch (_that) {
case _LibraryItem():
return $default(_that.platformId,_that.kind,_that.capturedAt,_that.pixelWidth,_that.pixelHeight,_that.onDevice,_that.compound,_that.partCount,_that.duration,_that.byteSize,_that.screenCapture,_that.burstKey,_that.favourite);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String platformId,  MediaKind kind,  DateTime capturedAt,  int pixelWidth,  int pixelHeight,  bool onDevice,  CompoundKind compound,  int partCount,  Duration? duration,  int? byteSize,  bool screenCapture,  String? burstKey,  bool favourite)?  $default,) {final _that = this;
switch (_that) {
case _LibraryItem() when $default != null:
return $default(_that.platformId,_that.kind,_that.capturedAt,_that.pixelWidth,_that.pixelHeight,_that.onDevice,_that.compound,_that.partCount,_that.duration,_that.byteSize,_that.screenCapture,_that.burstKey,_that.favourite);case _:
  return null;

}
}

}

/// @nodoc


class _LibraryItem implements LibraryItem {
  const _LibraryItem({required this.platformId, required this.kind, required this.capturedAt, required this.pixelWidth, required this.pixelHeight, required this.onDevice, this.compound = CompoundKind.single, this.partCount = 1, this.duration, this.byteSize, this.screenCapture = false, this.burstKey, this.favourite = false});
  

@override final  String platformId;
@override final  MediaKind kind;
@override final  DateTime capturedAt;
@override final  int pixelWidth;
@override final  int pixelHeight;
@override final  bool onDevice;
@override@JsonKey() final  CompoundKind compound;
@override@JsonKey() final  int partCount;
@override final  Duration? duration;
@override final  int? byteSize;
@override@JsonKey() final  bool screenCapture;
@override final  String? burstKey;
@override@JsonKey() final  bool favourite;

/// Create a copy of LibraryItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LibraryItemCopyWith<_LibraryItem> get copyWith => __$LibraryItemCopyWithImpl<_LibraryItem>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LibraryItem&&(identical(other.platformId, platformId) || other.platformId == platformId)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.capturedAt, capturedAt) || other.capturedAt == capturedAt)&&(identical(other.pixelWidth, pixelWidth) || other.pixelWidth == pixelWidth)&&(identical(other.pixelHeight, pixelHeight) || other.pixelHeight == pixelHeight)&&(identical(other.onDevice, onDevice) || other.onDevice == onDevice)&&(identical(other.compound, compound) || other.compound == compound)&&(identical(other.partCount, partCount) || other.partCount == partCount)&&(identical(other.duration, duration) || other.duration == duration)&&(identical(other.byteSize, byteSize) || other.byteSize == byteSize)&&(identical(other.screenCapture, screenCapture) || other.screenCapture == screenCapture)&&(identical(other.burstKey, burstKey) || other.burstKey == burstKey)&&(identical(other.favourite, favourite) || other.favourite == favourite));
}


@override
int get hashCode {
    return Object.hash(runtimeType,platformId,kind,capturedAt,pixelWidth,pixelHeight,onDevice,compound,partCount,duration,byteSize,screenCapture,burstKey,favourite);
}

@override
String toString() {
    return 'LibraryItem(platformId: $platformId, kind: $kind, capturedAt: $capturedAt, pixelWidth: $pixelWidth, pixelHeight: $pixelHeight, onDevice: $onDevice, compound: $compound, partCount: $partCount, duration: $duration, byteSize: $byteSize, screenCapture: $screenCapture, burstKey: $burstKey, favourite: $favourite)';
}


}

/// @nodoc
abstract mixin class _$LibraryItemCopyWith<$Res> implements $LibraryItemCopyWith<$Res> {
  factory _$LibraryItemCopyWith(_LibraryItem value, $Res Function(_LibraryItem) _then) = __$LibraryItemCopyWithImpl;
@override @useResult
$Res call({
 String platformId, MediaKind kind, DateTime capturedAt, int pixelWidth, int pixelHeight, bool onDevice, CompoundKind compound, int partCount, Duration? duration, int? byteSize, bool screenCapture, String? burstKey, bool favourite
});




}
/// @nodoc
class __$LibraryItemCopyWithImpl<$Res>
    implements _$LibraryItemCopyWith<$Res> {
  __$LibraryItemCopyWithImpl(this._self, this._then);

  final _LibraryItem _self;
  final $Res Function(_LibraryItem) _then;

/// Create a copy of LibraryItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? platformId = null,Object? kind = null,Object? capturedAt = null,Object? pixelWidth = null,Object? pixelHeight = null,Object? onDevice = null,Object? compound = null,Object? partCount = null,Object? duration = freezed,Object? byteSize = freezed,Object? screenCapture = null,Object? burstKey = freezed,Object? favourite = null,}) {
  return _then(_LibraryItem(
platformId: null == platformId ? _self.platformId : platformId // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as MediaKind,capturedAt: null == capturedAt ? _self.capturedAt : capturedAt // ignore: cast_nullable_to_non_nullable
as DateTime,pixelWidth: null == pixelWidth ? _self.pixelWidth : pixelWidth // ignore: cast_nullable_to_non_nullable
as int,pixelHeight: null == pixelHeight ? _self.pixelHeight : pixelHeight // ignore: cast_nullable_to_non_nullable
as int,onDevice: null == onDevice ? _self.onDevice : onDevice // ignore: cast_nullable_to_non_nullable
as bool,compound: null == compound ? _self.compound : compound // ignore: cast_nullable_to_non_nullable
as CompoundKind,partCount: null == partCount ? _self.partCount : partCount // ignore: cast_nullable_to_non_nullable
as int,duration: freezed == duration ? _self.duration : duration // ignore: cast_nullable_to_non_nullable
as Duration?,byteSize: freezed == byteSize ? _self.byteSize : byteSize // ignore: cast_nullable_to_non_nullable
as int?,screenCapture: null == screenCapture ? _self.screenCapture : screenCapture // ignore: cast_nullable_to_non_nullable
as bool,burstKey: freezed == burstKey ? _self.burstKey : burstKey // ignore: cast_nullable_to_non_nullable
as String?,favourite: null == favourite ? _self.favourite : favourite // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
