// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'burst_controller.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$BurstTarget {

 String get sessionId; String get assetId; String get platformId;
/// Create a copy of BurstTarget
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BurstTargetCopyWith<BurstTarget> get copyWith => _$BurstTargetCopyWithImpl<BurstTarget>(this as BurstTarget, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as BurstTarget;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BurstTarget&&(identical(other.sessionId, _this.sessionId) || other.sessionId == _this.sessionId)&&(identical(other.assetId, _this.assetId) || other.assetId == _this.assetId)&&(identical(other.platformId, _this.platformId) || other.platformId == _this.platformId));
}


@override
int get hashCode {
  final _this = this as BurstTarget;
  return Object.hash(runtimeType,_this.sessionId,_this.assetId,_this.platformId);
}

@override
String toString() {
  final _this = this as BurstTarget;
  return 'BurstTarget(sessionId: ${_this.sessionId}, assetId: ${_this.assetId}, platformId: ${_this.platformId})';
}


}

/// @nodoc
abstract mixin class $BurstTargetCopyWith<$Res>  {
  factory $BurstTargetCopyWith(BurstTarget value, $Res Function(BurstTarget) _then) = _$BurstTargetCopyWithImpl;
@useResult
$Res call({
 String sessionId, String assetId, String platformId
});




}
/// @nodoc
class _$BurstTargetCopyWithImpl<$Res>
    implements $BurstTargetCopyWith<$Res> {
  _$BurstTargetCopyWithImpl(this._self, this._then);

  final BurstTarget _self;
  final $Res Function(BurstTarget) _then;

/// Create a copy of BurstTarget
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? sessionId = null,Object? assetId = null,Object? platformId = null,}) {
  return _then(BurstTarget(
sessionId: null == sessionId ? _self.sessionId : sessionId // ignore: cast_nullable_to_non_nullable
as String,assetId: null == assetId ? _self.assetId : assetId // ignore: cast_nullable_to_non_nullable
as String,platformId: null == platformId ? _self.platformId : platformId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [BurstTarget].
extension BurstTargetPatterns on BurstTarget {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BurstTarget value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BurstTarget() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BurstTarget value)  $default,){
final _that = this;
switch (_that) {
case _BurstTarget():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BurstTarget value)?  $default,){
final _that = this;
switch (_that) {
case _BurstTarget() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String sessionId,  String assetId,  String platformId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BurstTarget() when $default != null:
return $default(_that.sessionId,_that.assetId,_that.platformId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String sessionId,  String assetId,  String platformId)  $default,) {final _that = this;
switch (_that) {
case _BurstTarget():
return $default(_that.sessionId,_that.assetId,_that.platformId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String sessionId,  String assetId,  String platformId)?  $default,) {final _that = this;
switch (_that) {
case _BurstTarget() when $default != null:
return $default(_that.sessionId,_that.assetId,_that.platformId);case _:
  return null;

}
}

}

/// @nodoc


class _BurstTarget implements BurstTarget {
  const _BurstTarget({required this.sessionId, required this.assetId, required this.platformId});
  

@override final  String sessionId;
@override final  String assetId;
@override final  String platformId;

/// Create a copy of BurstTarget
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BurstTargetCopyWith<_BurstTarget> get copyWith => __$BurstTargetCopyWithImpl<_BurstTarget>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BurstTarget&&(identical(other.sessionId, sessionId) || other.sessionId == sessionId)&&(identical(other.assetId, assetId) || other.assetId == assetId)&&(identical(other.platformId, platformId) || other.platformId == platformId));
}


@override
int get hashCode {
    return Object.hash(runtimeType,sessionId,assetId,platformId);
}

@override
String toString() {
    return 'BurstTarget(sessionId: $sessionId, assetId: $assetId, platformId: $platformId)';
}


}

/// @nodoc
abstract mixin class _$BurstTargetCopyWith<$Res> implements $BurstTargetCopyWith<$Res> {
  factory _$BurstTargetCopyWith(_BurstTarget value, $Res Function(_BurstTarget) _then) = __$BurstTargetCopyWithImpl;
@override @useResult
$Res call({
 String sessionId, String assetId, String platformId
});




}
/// @nodoc
class __$BurstTargetCopyWithImpl<$Res>
    implements _$BurstTargetCopyWith<$Res> {
  __$BurstTargetCopyWithImpl(this._self, this._then);

  final _BurstTarget _self;
  final $Res Function(_BurstTarget) _then;

/// Create a copy of BurstTarget
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? sessionId = null,Object? assetId = null,Object? platformId = null,}) {
  return _then(_BurstTarget(
sessionId: null == sessionId ? _self.sessionId : sessionId // ignore: cast_nullable_to_non_nullable
as String,assetId: null == assetId ? _self.assetId : assetId // ignore: cast_nullable_to_non_nullable
as String,platformId: null == platformId ? _self.platformId : platformId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
mixin _$BurstView {

 BurstPickerData get data; Set<String> get remove; bool get busy; bool get saved; BurstFailure? get notice;
/// Create a copy of BurstView
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BurstViewCopyWith<BurstView> get copyWith => _$BurstViewCopyWithImpl<BurstView>(this as BurstView, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as BurstView;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BurstView&&(identical(other.data, _this.data) || other.data == _this.data)&&const DeepCollectionEquality().equals(other.remove, _this.remove)&&(identical(other.busy, _this.busy) || other.busy == _this.busy)&&(identical(other.saved, _this.saved) || other.saved == _this.saved)&&(identical(other.notice, _this.notice) || other.notice == _this.notice));
}


@override
int get hashCode {
  final _this = this as BurstView;
  return Object.hash(runtimeType,_this.data,const DeepCollectionEquality().hash(_this.remove),_this.busy,_this.saved,_this.notice);
}

@override
String toString() {
  final _this = this as BurstView;
  return 'BurstView(data: ${_this.data}, remove: ${_this.remove}, busy: ${_this.busy}, saved: ${_this.saved}, notice: ${_this.notice})';
}


}

/// @nodoc
abstract mixin class $BurstViewCopyWith<$Res>  {
  factory $BurstViewCopyWith(BurstView value, $Res Function(BurstView) _then) = _$BurstViewCopyWithImpl;
@useResult
$Res call({
 BurstPickerData data, Set<String> remove, bool busy, bool saved, BurstFailure? notice
});


$BurstPickerDataCopyWith<$Res> get data;

}
/// @nodoc
class _$BurstViewCopyWithImpl<$Res>
    implements $BurstViewCopyWith<$Res> {
  _$BurstViewCopyWithImpl(this._self, this._then);

  final BurstView _self;
  final $Res Function(BurstView) _then;

/// Create a copy of BurstView
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? data = null,Object? remove = null,Object? busy = null,Object? saved = null,Object? notice = freezed,}) {
  return _then(BurstView(
data: null == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as BurstPickerData,remove: null == remove ? _self.remove : remove // ignore: cast_nullable_to_non_nullable
as Set<String>,busy: null == busy ? _self.busy : busy // ignore: cast_nullable_to_non_nullable
as bool,saved: null == saved ? _self.saved : saved // ignore: cast_nullable_to_non_nullable
as bool,notice: freezed == notice ? _self.notice : notice // ignore: cast_nullable_to_non_nullable
as BurstFailure?,
  ));
}
/// Create a copy of BurstView
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BurstPickerDataCopyWith<$Res> get data {
  
  return $BurstPickerDataCopyWith<$Res>(_self.data, (value) {
    return _then(_self.copyWith(data: value));
  });
}
}


/// Adds pattern-matching-related methods to [BurstView].
extension BurstViewPatterns on BurstView {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BurstView value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BurstView() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BurstView value)  $default,){
final _that = this;
switch (_that) {
case _BurstView():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BurstView value)?  $default,){
final _that = this;
switch (_that) {
case _BurstView() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( BurstPickerData data,  Set<String> remove,  bool busy,  bool saved,  BurstFailure? notice)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BurstView() when $default != null:
return $default(_that.data,_that.remove,_that.busy,_that.saved,_that.notice);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( BurstPickerData data,  Set<String> remove,  bool busy,  bool saved,  BurstFailure? notice)  $default,) {final _that = this;
switch (_that) {
case _BurstView():
return $default(_that.data,_that.remove,_that.busy,_that.saved,_that.notice);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( BurstPickerData data,  Set<String> remove,  bool busy,  bool saved,  BurstFailure? notice)?  $default,) {final _that = this;
switch (_that) {
case _BurstView() when $default != null:
return $default(_that.data,_that.remove,_that.busy,_that.saved,_that.notice);case _:
  return null;

}
}

}

/// @nodoc


class _BurstView implements BurstView {
  const _BurstView({required this.data, required  Set<String> remove, this.busy = false, this.saved = false, this.notice}): _remove = remove;
  

@override final  BurstPickerData data;
 final  Set<String> _remove;
@override Set<String> get remove {
  if (_remove is EqualUnmodifiableSetView) return _remove;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_remove);
}

@override@JsonKey() final  bool busy;
@override@JsonKey() final  bool saved;
@override final  BurstFailure? notice;

/// Create a copy of BurstView
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BurstViewCopyWith<_BurstView> get copyWith => __$BurstViewCopyWithImpl<_BurstView>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BurstView&&(identical(other.data, data) || other.data == data)&&const DeepCollectionEquality().equals(other.remove, _remove)&&(identical(other.busy, busy) || other.busy == busy)&&(identical(other.saved, saved) || other.saved == saved)&&(identical(other.notice, notice) || other.notice == notice));
}


@override
int get hashCode {
    return Object.hash(runtimeType,data,const DeepCollectionEquality().hash(_remove),busy,saved,notice);
}

@override
String toString() {
    return 'BurstView(data: $data, remove: $remove, busy: $busy, saved: $saved, notice: $notice)';
}


}

/// @nodoc
abstract mixin class _$BurstViewCopyWith<$Res> implements $BurstViewCopyWith<$Res> {
  factory _$BurstViewCopyWith(_BurstView value, $Res Function(_BurstView) _then) = __$BurstViewCopyWithImpl;
@override @useResult
$Res call({
 BurstPickerData data, Set<String> remove, bool busy, bool saved, BurstFailure? notice
});


@override $BurstPickerDataCopyWith<$Res> get data;

}
/// @nodoc
class __$BurstViewCopyWithImpl<$Res>
    implements _$BurstViewCopyWith<$Res> {
  __$BurstViewCopyWithImpl(this._self, this._then);

  final _BurstView _self;
  final $Res Function(_BurstView) _then;

/// Create a copy of BurstView
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? data = null,Object? remove = null,Object? busy = null,Object? saved = null,Object? notice = freezed,}) {
  return _then(_BurstView(
data: null == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as BurstPickerData,remove: null == remove ? _self._remove : remove // ignore: cast_nullable_to_non_nullable
as Set<String>,busy: null == busy ? _self.busy : busy // ignore: cast_nullable_to_non_nullable
as bool,saved: null == saved ? _self.saved : saved // ignore: cast_nullable_to_non_nullable
as bool,notice: freezed == notice ? _self.notice : notice // ignore: cast_nullable_to_non_nullable
as BurstFailure?,
  ));
}

/// Create a copy of BurstView
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BurstPickerDataCopyWith<$Res> get data {
  
  return $BurstPickerDataCopyWith<$Res>(_self.data, (value) {
    return _then(_self.copyWith(data: value));
  });
}
}

// dart format on
