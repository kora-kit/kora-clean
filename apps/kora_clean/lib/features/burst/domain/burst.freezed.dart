// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'burst.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$BurstFrameInfo {

 String get platformId; bool get userPicked; DateTime get capturedAt; int get width; int get height;
/// Create a copy of BurstFrameInfo
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BurstFrameInfoCopyWith<BurstFrameInfo> get copyWith => _$BurstFrameInfoCopyWithImpl<BurstFrameInfo>(this as BurstFrameInfo, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as BurstFrameInfo;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BurstFrameInfo&&(identical(other.platformId, _this.platformId) || other.platformId == _this.platformId)&&(identical(other.userPicked, _this.userPicked) || other.userPicked == _this.userPicked)&&(identical(other.capturedAt, _this.capturedAt) || other.capturedAt == _this.capturedAt)&&(identical(other.width, _this.width) || other.width == _this.width)&&(identical(other.height, _this.height) || other.height == _this.height));
}


@override
int get hashCode {
  final _this = this as BurstFrameInfo;
  return Object.hash(runtimeType,_this.platformId,_this.userPicked,_this.capturedAt,_this.width,_this.height);
}

@override
String toString() {
  final _this = this as BurstFrameInfo;
  return 'BurstFrameInfo(platformId: ${_this.platformId}, userPicked: ${_this.userPicked}, capturedAt: ${_this.capturedAt}, width: ${_this.width}, height: ${_this.height})';
}


}

/// @nodoc
abstract mixin class $BurstFrameInfoCopyWith<$Res>  {
  factory $BurstFrameInfoCopyWith(BurstFrameInfo value, $Res Function(BurstFrameInfo) _then) = _$BurstFrameInfoCopyWithImpl;
@useResult
$Res call({
 String platformId, bool userPicked, DateTime capturedAt, int width, int height
});




}
/// @nodoc
class _$BurstFrameInfoCopyWithImpl<$Res>
    implements $BurstFrameInfoCopyWith<$Res> {
  _$BurstFrameInfoCopyWithImpl(this._self, this._then);

  final BurstFrameInfo _self;
  final $Res Function(BurstFrameInfo) _then;

/// Create a copy of BurstFrameInfo
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? platformId = null,Object? userPicked = null,Object? capturedAt = null,Object? width = null,Object? height = null,}) {
  return _then(BurstFrameInfo(
platformId: null == platformId ? _self.platformId : platformId // ignore: cast_nullable_to_non_nullable
as String,userPicked: null == userPicked ? _self.userPicked : userPicked // ignore: cast_nullable_to_non_nullable
as bool,capturedAt: null == capturedAt ? _self.capturedAt : capturedAt // ignore: cast_nullable_to_non_nullable
as DateTime,width: null == width ? _self.width : width // ignore: cast_nullable_to_non_nullable
as int,height: null == height ? _self.height : height // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [BurstFrameInfo].
extension BurstFrameInfoPatterns on BurstFrameInfo {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BurstFrameInfo value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BurstFrameInfo() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BurstFrameInfo value)  $default,){
final _that = this;
switch (_that) {
case _BurstFrameInfo():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BurstFrameInfo value)?  $default,){
final _that = this;
switch (_that) {
case _BurstFrameInfo() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String platformId,  bool userPicked,  DateTime capturedAt,  int width,  int height)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BurstFrameInfo() when $default != null:
return $default(_that.platformId,_that.userPicked,_that.capturedAt,_that.width,_that.height);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String platformId,  bool userPicked,  DateTime capturedAt,  int width,  int height)  $default,) {final _that = this;
switch (_that) {
case _BurstFrameInfo():
return $default(_that.platformId,_that.userPicked,_that.capturedAt,_that.width,_that.height);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String platformId,  bool userPicked,  DateTime capturedAt,  int width,  int height)?  $default,) {final _that = this;
switch (_that) {
case _BurstFrameInfo() when $default != null:
return $default(_that.platformId,_that.userPicked,_that.capturedAt,_that.width,_that.height);case _:
  return null;

}
}

}

/// @nodoc


class _BurstFrameInfo implements BurstFrameInfo {
  const _BurstFrameInfo({required this.platformId, required this.userPicked, required this.capturedAt, required this.width, required this.height});
  

@override final  String platformId;
@override final  bool userPicked;
@override final  DateTime capturedAt;
@override final  int width;
@override final  int height;

/// Create a copy of BurstFrameInfo
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BurstFrameInfoCopyWith<_BurstFrameInfo> get copyWith => __$BurstFrameInfoCopyWithImpl<_BurstFrameInfo>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BurstFrameInfo&&(identical(other.platformId, platformId) || other.platformId == platformId)&&(identical(other.userPicked, userPicked) || other.userPicked == userPicked)&&(identical(other.capturedAt, capturedAt) || other.capturedAt == capturedAt)&&(identical(other.width, width) || other.width == width)&&(identical(other.height, height) || other.height == height));
}


@override
int get hashCode {
    return Object.hash(runtimeType,platformId,userPicked,capturedAt,width,height);
}

@override
String toString() {
    return 'BurstFrameInfo(platformId: $platformId, userPicked: $userPicked, capturedAt: $capturedAt, width: $width, height: $height)';
}


}

/// @nodoc
abstract mixin class _$BurstFrameInfoCopyWith<$Res> implements $BurstFrameInfoCopyWith<$Res> {
  factory _$BurstFrameInfoCopyWith(_BurstFrameInfo value, $Res Function(_BurstFrameInfo) _then) = __$BurstFrameInfoCopyWithImpl;
@override @useResult
$Res call({
 String platformId, bool userPicked, DateTime capturedAt, int width, int height
});




}
/// @nodoc
class __$BurstFrameInfoCopyWithImpl<$Res>
    implements _$BurstFrameInfoCopyWith<$Res> {
  __$BurstFrameInfoCopyWithImpl(this._self, this._then);

  final _BurstFrameInfo _self;
  final $Res Function(_BurstFrameInfo) _then;

/// Create a copy of BurstFrameInfo
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? platformId = null,Object? userPicked = null,Object? capturedAt = null,Object? width = null,Object? height = null,}) {
  return _then(_BurstFrameInfo(
platformId: null == platformId ? _self.platformId : platformId // ignore: cast_nullable_to_non_nullable
as String,userPicked: null == userPicked ? _self.userPicked : userPicked // ignore: cast_nullable_to_non_nullable
as bool,capturedAt: null == capturedAt ? _self.capturedAt : capturedAt // ignore: cast_nullable_to_non_nullable
as DateTime,width: null == width ? _self.width : width // ignore: cast_nullable_to_non_nullable
as int,height: null == height ? _self.height : height // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
mixin _$BurstChoice {

 ReviewItem get item; bool get userPicked; bool get suggestKeep;
/// Create a copy of BurstChoice
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BurstChoiceCopyWith<BurstChoice> get copyWith => _$BurstChoiceCopyWithImpl<BurstChoice>(this as BurstChoice, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as BurstChoice;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BurstChoice&&(identical(other.item, _this.item) || other.item == _this.item)&&(identical(other.userPicked, _this.userPicked) || other.userPicked == _this.userPicked)&&(identical(other.suggestKeep, _this.suggestKeep) || other.suggestKeep == _this.suggestKeep));
}


@override
int get hashCode {
  final _this = this as BurstChoice;
  return Object.hash(runtimeType,_this.item,_this.userPicked,_this.suggestKeep);
}

@override
String toString() {
  final _this = this as BurstChoice;
  return 'BurstChoice(item: ${_this.item}, userPicked: ${_this.userPicked}, suggestKeep: ${_this.suggestKeep})';
}


}

/// @nodoc
abstract mixin class $BurstChoiceCopyWith<$Res>  {
  factory $BurstChoiceCopyWith(BurstChoice value, $Res Function(BurstChoice) _then) = _$BurstChoiceCopyWithImpl;
@useResult
$Res call({
 ReviewItem item, bool userPicked, bool suggestKeep
});


$ReviewItemCopyWith<$Res> get item;

}
/// @nodoc
class _$BurstChoiceCopyWithImpl<$Res>
    implements $BurstChoiceCopyWith<$Res> {
  _$BurstChoiceCopyWithImpl(this._self, this._then);

  final BurstChoice _self;
  final $Res Function(BurstChoice) _then;

/// Create a copy of BurstChoice
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? item = null,Object? userPicked = null,Object? suggestKeep = null,}) {
  return _then(BurstChoice(
item: null == item ? _self.item : item // ignore: cast_nullable_to_non_nullable
as ReviewItem,userPicked: null == userPicked ? _self.userPicked : userPicked // ignore: cast_nullable_to_non_nullable
as bool,suggestKeep: null == suggestKeep ? _self.suggestKeep : suggestKeep // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}
/// Create a copy of BurstChoice
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ReviewItemCopyWith<$Res> get item {
  
  return $ReviewItemCopyWith<$Res>(_self.item, (value) {
    return _then(_self.copyWith(item: value));
  });
}
}


/// Adds pattern-matching-related methods to [BurstChoice].
extension BurstChoicePatterns on BurstChoice {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BurstChoice value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BurstChoice() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BurstChoice value)  $default,){
final _that = this;
switch (_that) {
case _BurstChoice():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BurstChoice value)?  $default,){
final _that = this;
switch (_that) {
case _BurstChoice() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( ReviewItem item,  bool userPicked,  bool suggestKeep)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BurstChoice() when $default != null:
return $default(_that.item,_that.userPicked,_that.suggestKeep);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( ReviewItem item,  bool userPicked,  bool suggestKeep)  $default,) {final _that = this;
switch (_that) {
case _BurstChoice():
return $default(_that.item,_that.userPicked,_that.suggestKeep);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( ReviewItem item,  bool userPicked,  bool suggestKeep)?  $default,) {final _that = this;
switch (_that) {
case _BurstChoice() when $default != null:
return $default(_that.item,_that.userPicked,_that.suggestKeep);case _:
  return null;

}
}

}

/// @nodoc


class _BurstChoice implements BurstChoice {
  const _BurstChoice({required this.item, required this.userPicked, required this.suggestKeep});
  

@override final  ReviewItem item;
@override final  bool userPicked;
@override final  bool suggestKeep;

/// Create a copy of BurstChoice
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BurstChoiceCopyWith<_BurstChoice> get copyWith => __$BurstChoiceCopyWithImpl<_BurstChoice>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BurstChoice&&(identical(other.item, item) || other.item == item)&&(identical(other.userPicked, userPicked) || other.userPicked == userPicked)&&(identical(other.suggestKeep, suggestKeep) || other.suggestKeep == suggestKeep));
}


@override
int get hashCode {
    return Object.hash(runtimeType,item,userPicked,suggestKeep);
}

@override
String toString() {
    return 'BurstChoice(item: $item, userPicked: $userPicked, suggestKeep: $suggestKeep)';
}


}

/// @nodoc
abstract mixin class _$BurstChoiceCopyWith<$Res> implements $BurstChoiceCopyWith<$Res> {
  factory _$BurstChoiceCopyWith(_BurstChoice value, $Res Function(_BurstChoice) _then) = __$BurstChoiceCopyWithImpl;
@override @useResult
$Res call({
 ReviewItem item, bool userPicked, bool suggestKeep
});


@override $ReviewItemCopyWith<$Res> get item;

}
/// @nodoc
class __$BurstChoiceCopyWithImpl<$Res>
    implements _$BurstChoiceCopyWith<$Res> {
  __$BurstChoiceCopyWithImpl(this._self, this._then);

  final _BurstChoice _self;
  final $Res Function(_BurstChoice) _then;

/// Create a copy of BurstChoice
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? item = null,Object? userPicked = null,Object? suggestKeep = null,}) {
  return _then(_BurstChoice(
item: null == item ? _self.item : item // ignore: cast_nullable_to_non_nullable
as ReviewItem,userPicked: null == userPicked ? _self.userPicked : userPicked // ignore: cast_nullable_to_non_nullable
as bool,suggestKeep: null == suggestKeep ? _self.suggestKeep : suggestKeep // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

/// Create a copy of BurstChoice
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ReviewItemCopyWith<$Res> get item {
  
  return $ReviewItemCopyWith<$Res>(_self.item, (value) {
    return _then(_self.copyWith(item: value));
  });
}
}

/// @nodoc
mixin _$BurstPickerData {

 ReviewItem get representative; List<BurstChoice> get frames; String? get bestShot;
/// Create a copy of BurstPickerData
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BurstPickerDataCopyWith<BurstPickerData> get copyWith => _$BurstPickerDataCopyWithImpl<BurstPickerData>(this as BurstPickerData, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as BurstPickerData;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BurstPickerData&&(identical(other.representative, _this.representative) || other.representative == _this.representative)&&const DeepCollectionEquality().equals(other.frames, _this.frames)&&(identical(other.bestShot, _this.bestShot) || other.bestShot == _this.bestShot));
}


@override
int get hashCode {
  final _this = this as BurstPickerData;
  return Object.hash(runtimeType,_this.representative,const DeepCollectionEquality().hash(_this.frames),_this.bestShot);
}

@override
String toString() {
  final _this = this as BurstPickerData;
  return 'BurstPickerData(representative: ${_this.representative}, frames: ${_this.frames}, bestShot: ${_this.bestShot})';
}


}

/// @nodoc
abstract mixin class $BurstPickerDataCopyWith<$Res>  {
  factory $BurstPickerDataCopyWith(BurstPickerData value, $Res Function(BurstPickerData) _then) = _$BurstPickerDataCopyWithImpl;
@useResult
$Res call({
 ReviewItem representative, List<BurstChoice> frames, String? bestShot
});


$ReviewItemCopyWith<$Res> get representative;

}
/// @nodoc
class _$BurstPickerDataCopyWithImpl<$Res>
    implements $BurstPickerDataCopyWith<$Res> {
  _$BurstPickerDataCopyWithImpl(this._self, this._then);

  final BurstPickerData _self;
  final $Res Function(BurstPickerData) _then;

/// Create a copy of BurstPickerData
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? representative = null,Object? frames = null,Object? bestShot = freezed,}) {
  return _then(BurstPickerData(
representative: null == representative ? _self.representative : representative // ignore: cast_nullable_to_non_nullable
as ReviewItem,frames: null == frames ? _self.frames : frames // ignore: cast_nullable_to_non_nullable
as List<BurstChoice>,bestShot: freezed == bestShot ? _self.bestShot : bestShot // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of BurstPickerData
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ReviewItemCopyWith<$Res> get representative {
  
  return $ReviewItemCopyWith<$Res>(_self.representative, (value) {
    return _then(_self.copyWith(representative: value));
  });
}
}


/// Adds pattern-matching-related methods to [BurstPickerData].
extension BurstPickerDataPatterns on BurstPickerData {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BurstPickerData value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BurstPickerData() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BurstPickerData value)  $default,){
final _that = this;
switch (_that) {
case _BurstPickerData():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BurstPickerData value)?  $default,){
final _that = this;
switch (_that) {
case _BurstPickerData() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( ReviewItem representative,  List<BurstChoice> frames,  String? bestShot)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BurstPickerData() when $default != null:
return $default(_that.representative,_that.frames,_that.bestShot);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( ReviewItem representative,  List<BurstChoice> frames,  String? bestShot)  $default,) {final _that = this;
switch (_that) {
case _BurstPickerData():
return $default(_that.representative,_that.frames,_that.bestShot);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( ReviewItem representative,  List<BurstChoice> frames,  String? bestShot)?  $default,) {final _that = this;
switch (_that) {
case _BurstPickerData() when $default != null:
return $default(_that.representative,_that.frames,_that.bestShot);case _:
  return null;

}
}

}

/// @nodoc


class _BurstPickerData implements BurstPickerData {
  const _BurstPickerData({required this.representative, required  List<BurstChoice> frames, this.bestShot}): _frames = frames;
  

@override final  ReviewItem representative;
 final  List<BurstChoice> _frames;
@override List<BurstChoice> get frames {
  if (_frames is EqualUnmodifiableListView) return _frames;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_frames);
}

@override final  String? bestShot;

/// Create a copy of BurstPickerData
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BurstPickerDataCopyWith<_BurstPickerData> get copyWith => __$BurstPickerDataCopyWithImpl<_BurstPickerData>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BurstPickerData&&(identical(other.representative, representative) || other.representative == representative)&&const DeepCollectionEquality().equals(other.frames, _frames)&&(identical(other.bestShot, bestShot) || other.bestShot == bestShot));
}


@override
int get hashCode {
    return Object.hash(runtimeType,representative,const DeepCollectionEquality().hash(_frames),bestShot);
}

@override
String toString() {
    return 'BurstPickerData(representative: $representative, frames: $frames, bestShot: $bestShot)';
}


}

/// @nodoc
abstract mixin class _$BurstPickerDataCopyWith<$Res> implements $BurstPickerDataCopyWith<$Res> {
  factory _$BurstPickerDataCopyWith(_BurstPickerData value, $Res Function(_BurstPickerData) _then) = __$BurstPickerDataCopyWithImpl;
@override @useResult
$Res call({
 ReviewItem representative, List<BurstChoice> frames, String? bestShot
});


@override $ReviewItemCopyWith<$Res> get representative;

}
/// @nodoc
class __$BurstPickerDataCopyWithImpl<$Res>
    implements _$BurstPickerDataCopyWith<$Res> {
  __$BurstPickerDataCopyWithImpl(this._self, this._then);

  final _BurstPickerData _self;
  final $Res Function(_BurstPickerData) _then;

/// Create a copy of BurstPickerData
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? representative = null,Object? frames = null,Object? bestShot = freezed,}) {
  return _then(_BurstPickerData(
representative: null == representative ? _self.representative : representative // ignore: cast_nullable_to_non_nullable
as ReviewItem,frames: null == frames ? _self._frames : frames // ignore: cast_nullable_to_non_nullable
as List<BurstChoice>,bestShot: freezed == bestShot ? _self.bestShot : bestShot // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of BurstPickerData
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ReviewItemCopyWith<$Res> get representative {
  
  return $ReviewItemCopyWith<$Res>(_self.representative, (value) {
    return _then(_self.copyWith(representative: value));
  });
}
}

// dart format on
