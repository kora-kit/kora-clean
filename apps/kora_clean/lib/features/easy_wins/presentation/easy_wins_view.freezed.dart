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

 Map<SuggestionKind, DuplicateList> get lists; SuggestionKind? get scanning; bool get busy; ScanProgress? get progress; EasyWinsFailure? get notice; SuggestionKind? get noticeKind; String? get traySessionId; SuggestionKind? get trayKind; Map<String, Set<String>> get choices;
/// Create a copy of EasyWinsView
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EasyWinsViewCopyWith<EasyWinsView> get copyWith => _$EasyWinsViewCopyWithImpl<EasyWinsView>(this as EasyWinsView, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as EasyWinsView;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EasyWinsView&&const DeepCollectionEquality().equals(other.lists, _this.lists)&&(identical(other.scanning, _this.scanning) || other.scanning == _this.scanning)&&(identical(other.busy, _this.busy) || other.busy == _this.busy)&&(identical(other.progress, _this.progress) || other.progress == _this.progress)&&(identical(other.notice, _this.notice) || other.notice == _this.notice)&&(identical(other.noticeKind, _this.noticeKind) || other.noticeKind == _this.noticeKind)&&(identical(other.traySessionId, _this.traySessionId) || other.traySessionId == _this.traySessionId)&&(identical(other.trayKind, _this.trayKind) || other.trayKind == _this.trayKind)&&const DeepCollectionEquality().equals(other.choices, _this.choices));
}


@override
int get hashCode {
  final _this = this as EasyWinsView;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.lists),_this.scanning,_this.busy,_this.progress,_this.notice,_this.noticeKind,_this.traySessionId,_this.trayKind,const DeepCollectionEquality().hash(_this.choices));
}

@override
String toString() {
  final _this = this as EasyWinsView;
  return 'EasyWinsView(lists: ${_this.lists}, scanning: ${_this.scanning}, busy: ${_this.busy}, progress: ${_this.progress}, notice: ${_this.notice}, noticeKind: ${_this.noticeKind}, traySessionId: ${_this.traySessionId}, trayKind: ${_this.trayKind}, choices: ${_this.choices})';
}


}

/// @nodoc
abstract mixin class $EasyWinsViewCopyWith<$Res>  {
  factory $EasyWinsViewCopyWith(EasyWinsView value, $Res Function(EasyWinsView) _then) = _$EasyWinsViewCopyWithImpl;
@useResult
$Res call({
 Map<SuggestionKind, DuplicateList> lists, SuggestionKind? scanning, bool busy, ScanProgress? progress, EasyWinsFailure? notice, SuggestionKind? noticeKind, String? traySessionId, SuggestionKind? trayKind, Map<String, Set<String>> choices
});


$ScanProgressCopyWith<$Res>? get progress;

}
/// @nodoc
class _$EasyWinsViewCopyWithImpl<$Res>
    implements $EasyWinsViewCopyWith<$Res> {
  _$EasyWinsViewCopyWithImpl(this._self, this._then);

  final EasyWinsView _self;
  final $Res Function(EasyWinsView) _then;

/// Create a copy of EasyWinsView
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? lists = null,Object? scanning = freezed,Object? busy = null,Object? progress = freezed,Object? notice = freezed,Object? noticeKind = freezed,Object? traySessionId = freezed,Object? trayKind = freezed,Object? choices = null,}) {
  return _then(EasyWinsView(
lists: null == lists ? _self.lists : lists // ignore: cast_nullable_to_non_nullable
as Map<SuggestionKind, DuplicateList>,scanning: freezed == scanning ? _self.scanning : scanning // ignore: cast_nullable_to_non_nullable
as SuggestionKind?,busy: null == busy ? _self.busy : busy // ignore: cast_nullable_to_non_nullable
as bool,progress: freezed == progress ? _self.progress : progress // ignore: cast_nullable_to_non_nullable
as ScanProgress?,notice: freezed == notice ? _self.notice : notice // ignore: cast_nullable_to_non_nullable
as EasyWinsFailure?,noticeKind: freezed == noticeKind ? _self.noticeKind : noticeKind // ignore: cast_nullable_to_non_nullable
as SuggestionKind?,traySessionId: freezed == traySessionId ? _self.traySessionId : traySessionId // ignore: cast_nullable_to_non_nullable
as String?,trayKind: freezed == trayKind ? _self.trayKind : trayKind // ignore: cast_nullable_to_non_nullable
as SuggestionKind?,choices: null == choices ? _self.choices : choices // ignore: cast_nullable_to_non_nullable
as Map<String, Set<String>>,
  ));
}
/// Create a copy of EasyWinsView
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Map<SuggestionKind, DuplicateList> lists,  SuggestionKind? scanning,  bool busy,  ScanProgress? progress,  EasyWinsFailure? notice,  SuggestionKind? noticeKind,  String? traySessionId,  SuggestionKind? trayKind,  Map<String, Set<String>> choices)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EasyWinsView() when $default != null:
return $default(_that.lists,_that.scanning,_that.busy,_that.progress,_that.notice,_that.noticeKind,_that.traySessionId,_that.trayKind,_that.choices);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Map<SuggestionKind, DuplicateList> lists,  SuggestionKind? scanning,  bool busy,  ScanProgress? progress,  EasyWinsFailure? notice,  SuggestionKind? noticeKind,  String? traySessionId,  SuggestionKind? trayKind,  Map<String, Set<String>> choices)  $default,) {final _that = this;
switch (_that) {
case _EasyWinsView():
return $default(_that.lists,_that.scanning,_that.busy,_that.progress,_that.notice,_that.noticeKind,_that.traySessionId,_that.trayKind,_that.choices);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Map<SuggestionKind, DuplicateList> lists,  SuggestionKind? scanning,  bool busy,  ScanProgress? progress,  EasyWinsFailure? notice,  SuggestionKind? noticeKind,  String? traySessionId,  SuggestionKind? trayKind,  Map<String, Set<String>> choices)?  $default,) {final _that = this;
switch (_that) {
case _EasyWinsView() when $default != null:
return $default(_that.lists,_that.scanning,_that.busy,_that.progress,_that.notice,_that.noticeKind,_that.traySessionId,_that.trayKind,_that.choices);case _:
  return null;

}
}

}

/// @nodoc


class _EasyWinsView implements EasyWinsView {
  const _EasyWinsView({ Map<SuggestionKind, DuplicateList> lists = const {}, this.scanning, this.busy = false, this.progress, this.notice, this.noticeKind, this.traySessionId, this.trayKind,  Map<String, Set<String>> choices = const {}}): _lists = lists,_choices = choices;
  

 final  Map<SuggestionKind, DuplicateList> _lists;
@override@JsonKey() Map<SuggestionKind, DuplicateList> get lists {
  if (_lists is EqualUnmodifiableMapView) return _lists;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_lists);
}

@override final  SuggestionKind? scanning;
@override@JsonKey() final  bool busy;
@override final  ScanProgress? progress;
@override final  EasyWinsFailure? notice;
@override final  SuggestionKind? noticeKind;
@override final  String? traySessionId;
@override final  SuggestionKind? trayKind;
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
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _EasyWinsView&&const DeepCollectionEquality().equals(other.lists, _lists)&&(identical(other.scanning, scanning) || other.scanning == scanning)&&(identical(other.busy, busy) || other.busy == busy)&&(identical(other.progress, progress) || other.progress == progress)&&(identical(other.notice, notice) || other.notice == notice)&&(identical(other.noticeKind, noticeKind) || other.noticeKind == noticeKind)&&(identical(other.traySessionId, traySessionId) || other.traySessionId == traySessionId)&&(identical(other.trayKind, trayKind) || other.trayKind == trayKind)&&const DeepCollectionEquality().equals(other.choices, _choices));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_lists),scanning,busy,progress,notice,noticeKind,traySessionId,trayKind,const DeepCollectionEquality().hash(_choices));
}

@override
String toString() {
    return 'EasyWinsView(lists: $lists, scanning: $scanning, busy: $busy, progress: $progress, notice: $notice, noticeKind: $noticeKind, traySessionId: $traySessionId, trayKind: $trayKind, choices: $choices)';
}


}

/// @nodoc
abstract mixin class _$EasyWinsViewCopyWith<$Res> implements $EasyWinsViewCopyWith<$Res> {
  factory _$EasyWinsViewCopyWith(_EasyWinsView value, $Res Function(_EasyWinsView) _then) = __$EasyWinsViewCopyWithImpl;
@override @useResult
$Res call({
 Map<SuggestionKind, DuplicateList> lists, SuggestionKind? scanning, bool busy, ScanProgress? progress, EasyWinsFailure? notice, SuggestionKind? noticeKind, String? traySessionId, SuggestionKind? trayKind, Map<String, Set<String>> choices
});


@override $ScanProgressCopyWith<$Res>? get progress;

}
/// @nodoc
class __$EasyWinsViewCopyWithImpl<$Res>
    implements _$EasyWinsViewCopyWith<$Res> {
  __$EasyWinsViewCopyWithImpl(this._self, this._then);

  final _EasyWinsView _self;
  final $Res Function(_EasyWinsView) _then;

/// Create a copy of EasyWinsView
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? lists = null,Object? scanning = freezed,Object? busy = null,Object? progress = freezed,Object? notice = freezed,Object? noticeKind = freezed,Object? traySessionId = freezed,Object? trayKind = freezed,Object? choices = null,}) {
  return _then(_EasyWinsView(
lists: null == lists ? _self._lists : lists // ignore: cast_nullable_to_non_nullable
as Map<SuggestionKind, DuplicateList>,scanning: freezed == scanning ? _self.scanning : scanning // ignore: cast_nullable_to_non_nullable
as SuggestionKind?,busy: null == busy ? _self.busy : busy // ignore: cast_nullable_to_non_nullable
as bool,progress: freezed == progress ? _self.progress : progress // ignore: cast_nullable_to_non_nullable
as ScanProgress?,notice: freezed == notice ? _self.notice : notice // ignore: cast_nullable_to_non_nullable
as EasyWinsFailure?,noticeKind: freezed == noticeKind ? _self.noticeKind : noticeKind // ignore: cast_nullable_to_non_nullable
as SuggestionKind?,traySessionId: freezed == traySessionId ? _self.traySessionId : traySessionId // ignore: cast_nullable_to_non_nullable
as String?,trayKind: freezed == trayKind ? _self.trayKind : trayKind // ignore: cast_nullable_to_non_nullable
as SuggestionKind?,choices: null == choices ? _self._choices : choices // ignore: cast_nullable_to_non_nullable
as Map<String, Set<String>>,
  ));
}

/// Create a copy of EasyWinsView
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
