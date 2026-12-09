// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'easy_wins_view.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$EasyWinsView {

 DuplicateList? get duplicates; bool get scanning; bool get busy; ScanProgress? get progress; EasyWinsFailure? get notice; String? get traySessionId; Map<String, Set<String>> get choices;
/// Create a copy of EasyWinsView
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EasyWinsViewCopyWith<EasyWinsView> get copyWith => _$EasyWinsViewCopyWithImpl<EasyWinsView>(this as EasyWinsView, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as EasyWinsView;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EasyWinsView&&(identical(other.duplicates, _this.duplicates) || other.duplicates == _this.duplicates)&&(identical(other.scanning, _this.scanning) || other.scanning == _this.scanning)&&(identical(other.busy, _this.busy) || other.busy == _this.busy)&&(identical(other.progress, _this.progress) || other.progress == _this.progress)&&(identical(other.notice, _this.notice) || other.notice == _this.notice)&&(identical(other.traySessionId, _this.traySessionId) || other.traySessionId == _this.traySessionId)&&const DeepCollectionEquality().equals(other.choices, _this.choices));
}


@override
int get hashCode {
  final _this = this as EasyWinsView;
  return Object.hash(runtimeType,_this.duplicates,_this.scanning,_this.busy,_this.progress,_this.notice,_this.traySessionId,const DeepCollectionEquality().hash(_this.choices));
}

@override
String toString() {
  final _this = this as EasyWinsView;
  return 'EasyWinsView(duplicates: ${_this.duplicates}, scanning: ${_this.scanning}, busy: ${_this.busy}, progress: ${_this.progress}, notice: ${_this.notice}, traySessionId: ${_this.traySessionId}, choices: ${_this.choices})';
}


}

/// @nodoc
abstract mixin class $EasyWinsViewCopyWith<$Res>  {
  factory $EasyWinsViewCopyWith(EasyWinsView value, $Res Function(EasyWinsView) _then) = _$EasyWinsViewCopyWithImpl;
@useResult
$Res call({
 DuplicateList? duplicates, bool scanning, bool busy, ScanProgress? progress, EasyWinsFailure? notice, String? traySessionId, Map<String, Set<String>> choices
});


$DuplicateListCopyWith<$Res>? get duplicates;$ScanProgressCopyWith<$Res>? get progress;

}
/// @nodoc
class _$EasyWinsViewCopyWithImpl<$Res>
    implements $EasyWinsViewCopyWith<$Res> {
  _$EasyWinsViewCopyWithImpl(this._self, this._then);

  final EasyWinsView _self;
  final $Res Function(EasyWinsView) _then;

/// Create a copy of EasyWinsView
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? duplicates = freezed,Object? scanning = null,Object? busy = null,Object? progress = freezed,Object? notice = freezed,Object? traySessionId = freezed,Object? choices = null,}) {
  return _then(EasyWinsView(
duplicates: freezed == duplicates ? _self.duplicates : duplicates // ignore: cast_nullable_to_non_nullable
as DuplicateList?,scanning: null == scanning ? _self.scanning : scanning // ignore: cast_nullable_to_non_nullable
as bool,busy: null == busy ? _self.busy : busy // ignore: cast_nullable_to_non_nullable
as bool,progress: freezed == progress ? _self.progress : progress // ignore: cast_nullable_to_non_nullable
as ScanProgress?,notice: freezed == notice ? _self.notice : notice // ignore: cast_nullable_to_non_nullable
as EasyWinsFailure?,traySessionId: freezed == traySessionId ? _self.traySessionId : traySessionId // ignore: cast_nullable_to_non_nullable
as String?,choices: null == choices ? _self.choices : choices // ignore: cast_nullable_to_non_nullable
as Map<String, Set<String>>,
  ));
}
/// Create a copy of EasyWinsView
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DuplicateListCopyWith<$Res>? get duplicates {
    if (_self.duplicates == null) {
    return null;
  }

  return $DuplicateListCopyWith<$Res>(_self.duplicates!, (value) {
    return _then(_self.copyWith(duplicates: value));
  });
}/// Create a copy of EasyWinsView
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ScanProgressCopyWith<$Res>? get progress {
    if (_self.progress == null) {
    return null;
  }

  return $ScanProgressCopyWith<$Res>(_self.progress!, (value) {
    return _then(_self.copyWith(progress: value));
  });
}
}


/// Adds pattern-matching-related methods to [EasyWinsView].
extension EasyWinsViewPatterns on EasyWinsView {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EasyWinsView value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EasyWinsView() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EasyWinsView value)  $default,){
final _that = this;
switch (_that) {
case _EasyWinsView():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EasyWinsView value)?  $default,){
final _that = this;
switch (_that) {
case _EasyWinsView() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( DuplicateList? duplicates,  bool scanning,  bool busy,  ScanProgress? progress,  EasyWinsFailure? notice,  String? traySessionId,  Map<String, Set<String>> choices)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EasyWinsView() when $default != null:
return $default(_that.duplicates,_that.scanning,_that.busy,_that.progress,_that.notice,_that.traySessionId,_that.choices);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( DuplicateList? duplicates,  bool scanning,  bool busy,  ScanProgress? progress,  EasyWinsFailure? notice,  String? traySessionId,  Map<String, Set<String>> choices)  $default,) {final _that = this;
switch (_that) {
case _EasyWinsView():
return $default(_that.duplicates,_that.scanning,_that.busy,_that.progress,_that.notice,_that.traySessionId,_that.choices);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( DuplicateList? duplicates,  bool scanning,  bool busy,  ScanProgress? progress,  EasyWinsFailure? notice,  String? traySessionId,  Map<String, Set<String>> choices)?  $default,) {final _that = this;
switch (_that) {
case _EasyWinsView() when $default != null:
return $default(_that.duplicates,_that.scanning,_that.busy,_that.progress,_that.notice,_that.traySessionId,_that.choices);case _:
  return null;

}
}

}

/// @nodoc


class _EasyWinsView implements EasyWinsView {
  const _EasyWinsView({this.duplicates, this.scanning = false, this.busy = false, this.progress, this.notice, this.traySessionId,  Map<String, Set<String>> choices = const {}}): _choices = choices;
  

@override final  DuplicateList? duplicates;
@override@JsonKey() final  bool scanning;
@override@JsonKey() final  bool busy;
@override final  ScanProgress? progress;
@override final  EasyWinsFailure? notice;
@override final  String? traySessionId;
 final  Map<String, Set<String>> _choices;
@override@JsonKey() Map<String, Set<String>> get choices {
  if (_choices is EqualUnmodifiableMapView) return _choices;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_choices);
}


/// Create a copy of EasyWinsView
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EasyWinsViewCopyWith<_EasyWinsView> get copyWith => __$EasyWinsViewCopyWithImpl<_EasyWinsView>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _EasyWinsView&&(identical(other.duplicates, duplicates) || other.duplicates == duplicates)&&(identical(other.scanning, scanning) || other.scanning == scanning)&&(identical(other.busy, busy) || other.busy == busy)&&(identical(other.progress, progress) || other.progress == progress)&&(identical(other.notice, notice) || other.notice == notice)&&(identical(other.traySessionId, traySessionId) || other.traySessionId == traySessionId)&&const DeepCollectionEquality().equals(other.choices, _choices));
}


@override
int get hashCode {
    return Object.hash(runtimeType,duplicates,scanning,busy,progress,notice,traySessionId,const DeepCollectionEquality().hash(_choices));
}

@override
String toString() {
    return 'EasyWinsView(duplicates: $duplicates, scanning: $scanning, busy: $busy, progress: $progress, notice: $notice, traySessionId: $traySessionId, choices: $choices)';
}


}

/// @nodoc
abstract mixin class _$EasyWinsViewCopyWith<$Res> implements $EasyWinsViewCopyWith<$Res> {
  factory _$EasyWinsViewCopyWith(_EasyWinsView value, $Res Function(_EasyWinsView) _then) = __$EasyWinsViewCopyWithImpl;
@override @useResult
$Res call({
 DuplicateList? duplicates, bool scanning, bool busy, ScanProgress? progress, EasyWinsFailure? notice, String? traySessionId, Map<String, Set<String>> choices
});


@override $DuplicateListCopyWith<$Res>? get duplicates;@override $ScanProgressCopyWith<$Res>? get progress;

}
/// @nodoc
class __$EasyWinsViewCopyWithImpl<$Res>
    implements _$EasyWinsViewCopyWith<$Res> {
  __$EasyWinsViewCopyWithImpl(this._self, this._then);

  final _EasyWinsView _self;
  final $Res Function(_EasyWinsView) _then;

/// Create a copy of EasyWinsView
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? duplicates = freezed,Object? scanning = null,Object? busy = null,Object? progress = freezed,Object? notice = freezed,Object? traySessionId = freezed,Object? choices = null,}) {
  return _then(_EasyWinsView(
duplicates: freezed == duplicates ? _self.duplicates : duplicates // ignore: cast_nullable_to_non_nullable
as DuplicateList?,scanning: null == scanning ? _self.scanning : scanning // ignore: cast_nullable_to_non_nullable
as bool,busy: null == busy ? _self.busy : busy // ignore: cast_nullable_to_non_nullable
as bool,progress: freezed == progress ? _self.progress : progress // ignore: cast_nullable_to_non_nullable
as ScanProgress?,notice: freezed == notice ? _self.notice : notice // ignore: cast_nullable_to_non_nullable
as EasyWinsFailure?,traySessionId: freezed == traySessionId ? _self.traySessionId : traySessionId // ignore: cast_nullable_to_non_nullable
as String?,choices: null == choices ? _self._choices : choices // ignore: cast_nullable_to_non_nullable
as Map<String, Set<String>>,
  ));
}

/// Create a copy of EasyWinsView
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DuplicateListCopyWith<$Res>? get duplicates {
    if (_self.duplicates == null) {
    return null;
  }

  return $DuplicateListCopyWith<$Res>(_self.duplicates!, (value) {
    return _then(_self.copyWith(duplicates: value));
  });
}/// Create a copy of EasyWinsView
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ScanProgressCopyWith<$Res>? get progress {
    if (_self.progress == null) {
    return null;
  }

  return $ScanProgressCopyWith<$Res>(_self.progress!, (value) {
    return _then(_self.copyWith(progress: value));
  });
}
}

// dart format on
