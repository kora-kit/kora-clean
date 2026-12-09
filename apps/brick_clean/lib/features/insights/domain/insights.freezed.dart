// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'insights.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SessionFigures {

 String get sessionId; bool get open; int get reviewed; int get kept; int get skipped; int get removed; int get freedBytes; int get removedUnknownSize; int get convertedBytes;
/// Create a copy of SessionFigures
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SessionFiguresCopyWith<SessionFigures> get copyWith => _$SessionFiguresCopyWithImpl<SessionFigures>(this as SessionFigures, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as SessionFigures;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SessionFigures&&(identical(other.sessionId, _this.sessionId) || other.sessionId == _this.sessionId)&&(identical(other.open, _this.open) || other.open == _this.open)&&(identical(other.reviewed, _this.reviewed) || other.reviewed == _this.reviewed)&&(identical(other.kept, _this.kept) || other.kept == _this.kept)&&(identical(other.skipped, _this.skipped) || other.skipped == _this.skipped)&&(identical(other.removed, _this.removed) || other.removed == _this.removed)&&(identical(other.freedBytes, _this.freedBytes) || other.freedBytes == _this.freedBytes)&&(identical(other.removedUnknownSize, _this.removedUnknownSize) || other.removedUnknownSize == _this.removedUnknownSize)&&(identical(other.convertedBytes, _this.convertedBytes) || other.convertedBytes == _this.convertedBytes));
}


@override
int get hashCode {
  final _this = this as SessionFigures;
  return Object.hash(runtimeType,_this.sessionId,_this.open,_this.reviewed,_this.kept,_this.skipped,_this.removed,_this.freedBytes,_this.removedUnknownSize,_this.convertedBytes);
}

@override
String toString() {
  final _this = this as SessionFigures;
  return 'SessionFigures(sessionId: ${_this.sessionId}, open: ${_this.open}, reviewed: ${_this.reviewed}, kept: ${_this.kept}, skipped: ${_this.skipped}, removed: ${_this.removed}, freedBytes: ${_this.freedBytes}, removedUnknownSize: ${_this.removedUnknownSize}, convertedBytes: ${_this.convertedBytes})';
}


}

/// @nodoc
abstract mixin class $SessionFiguresCopyWith<$Res>  {
  factory $SessionFiguresCopyWith(SessionFigures value, $Res Function(SessionFigures) _then) = _$SessionFiguresCopyWithImpl;
@useResult
$Res call({
 String sessionId, bool open, int reviewed, int kept, int skipped, int removed, int freedBytes, int removedUnknownSize, int convertedBytes
});




}
/// @nodoc
class _$SessionFiguresCopyWithImpl<$Res>
    implements $SessionFiguresCopyWith<$Res> {
  _$SessionFiguresCopyWithImpl(this._self, this._then);

  final SessionFigures _self;
  final $Res Function(SessionFigures) _then;

/// Create a copy of SessionFigures
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? sessionId = null,Object? open = null,Object? reviewed = null,Object? kept = null,Object? skipped = null,Object? removed = null,Object? freedBytes = null,Object? removedUnknownSize = null,Object? convertedBytes = null,}) {
  return _then(SessionFigures(
sessionId: null == sessionId ? _self.sessionId : sessionId // ignore: cast_nullable_to_non_nullable
as String,open: null == open ? _self.open : open // ignore: cast_nullable_to_non_nullable
as bool,reviewed: null == reviewed ? _self.reviewed : reviewed // ignore: cast_nullable_to_non_nullable
as int,kept: null == kept ? _self.kept : kept // ignore: cast_nullable_to_non_nullable
as int,skipped: null == skipped ? _self.skipped : skipped // ignore: cast_nullable_to_non_nullable
as int,removed: null == removed ? _self.removed : removed // ignore: cast_nullable_to_non_nullable
as int,freedBytes: null == freedBytes ? _self.freedBytes : freedBytes // ignore: cast_nullable_to_non_nullable
as int,removedUnknownSize: null == removedUnknownSize ? _self.removedUnknownSize : removedUnknownSize // ignore: cast_nullable_to_non_nullable
as int,convertedBytes: null == convertedBytes ? _self.convertedBytes : convertedBytes // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [SessionFigures].
extension SessionFiguresPatterns on SessionFigures {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SessionFigures value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SessionFigures() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SessionFigures value)  $default,){
final _that = this;
switch (_that) {
case _SessionFigures():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SessionFigures value)?  $default,){
final _that = this;
switch (_that) {
case _SessionFigures() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String sessionId,  bool open,  int reviewed,  int kept,  int skipped,  int removed,  int freedBytes,  int removedUnknownSize,  int convertedBytes)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SessionFigures() when $default != null:
return $default(_that.sessionId,_that.open,_that.reviewed,_that.kept,_that.skipped,_that.removed,_that.freedBytes,_that.removedUnknownSize,_that.convertedBytes);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String sessionId,  bool open,  int reviewed,  int kept,  int skipped,  int removed,  int freedBytes,  int removedUnknownSize,  int convertedBytes)  $default,) {final _that = this;
switch (_that) {
case _SessionFigures():
return $default(_that.sessionId,_that.open,_that.reviewed,_that.kept,_that.skipped,_that.removed,_that.freedBytes,_that.removedUnknownSize,_that.convertedBytes);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String sessionId,  bool open,  int reviewed,  int kept,  int skipped,  int removed,  int freedBytes,  int removedUnknownSize,  int convertedBytes)?  $default,) {final _that = this;
switch (_that) {
case _SessionFigures() when $default != null:
return $default(_that.sessionId,_that.open,_that.reviewed,_that.kept,_that.skipped,_that.removed,_that.freedBytes,_that.removedUnknownSize,_that.convertedBytes);case _:
  return null;

}
}

}

/// @nodoc


class _SessionFigures implements SessionFigures {
  const _SessionFigures({required this.sessionId, required this.open, required this.reviewed, required this.kept, required this.skipped, required this.removed, required this.freedBytes, required this.removedUnknownSize, this.convertedBytes = 0});
  

@override final  String sessionId;
@override final  bool open;
@override final  int reviewed;
@override final  int kept;
@override final  int skipped;
@override final  int removed;
@override final  int freedBytes;
@override final  int removedUnknownSize;
@override@JsonKey() final  int convertedBytes;

/// Create a copy of SessionFigures
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SessionFiguresCopyWith<_SessionFigures> get copyWith => __$SessionFiguresCopyWithImpl<_SessionFigures>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SessionFigures&&(identical(other.sessionId, sessionId) || other.sessionId == sessionId)&&(identical(other.open, open) || other.open == open)&&(identical(other.reviewed, reviewed) || other.reviewed == reviewed)&&(identical(other.kept, kept) || other.kept == kept)&&(identical(other.skipped, skipped) || other.skipped == skipped)&&(identical(other.removed, removed) || other.removed == removed)&&(identical(other.freedBytes, freedBytes) || other.freedBytes == freedBytes)&&(identical(other.removedUnknownSize, removedUnknownSize) || other.removedUnknownSize == removedUnknownSize)&&(identical(other.convertedBytes, convertedBytes) || other.convertedBytes == convertedBytes));
}


@override
int get hashCode {
    return Object.hash(runtimeType,sessionId,open,reviewed,kept,skipped,removed,freedBytes,removedUnknownSize,convertedBytes);
}

@override
String toString() {
    return 'SessionFigures(sessionId: $sessionId, open: $open, reviewed: $reviewed, kept: $kept, skipped: $skipped, removed: $removed, freedBytes: $freedBytes, removedUnknownSize: $removedUnknownSize, convertedBytes: $convertedBytes)';
}


}

/// @nodoc
abstract mixin class _$SessionFiguresCopyWith<$Res> implements $SessionFiguresCopyWith<$Res> {
  factory _$SessionFiguresCopyWith(_SessionFigures value, $Res Function(_SessionFigures) _then) = __$SessionFiguresCopyWithImpl;
@override @useResult
$Res call({
 String sessionId, bool open, int reviewed, int kept, int skipped, int removed, int freedBytes, int removedUnknownSize, int convertedBytes
});




}
/// @nodoc
class __$SessionFiguresCopyWithImpl<$Res>
    implements _$SessionFiguresCopyWith<$Res> {
  __$SessionFiguresCopyWithImpl(this._self, this._then);

  final _SessionFigures _self;
  final $Res Function(_SessionFigures) _then;

/// Create a copy of SessionFigures
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? sessionId = null,Object? open = null,Object? reviewed = null,Object? kept = null,Object? skipped = null,Object? removed = null,Object? freedBytes = null,Object? removedUnknownSize = null,Object? convertedBytes = null,}) {
  return _then(_SessionFigures(
sessionId: null == sessionId ? _self.sessionId : sessionId // ignore: cast_nullable_to_non_nullable
as String,open: null == open ? _self.open : open // ignore: cast_nullable_to_non_nullable
as bool,reviewed: null == reviewed ? _self.reviewed : reviewed // ignore: cast_nullable_to_non_nullable
as int,kept: null == kept ? _self.kept : kept // ignore: cast_nullable_to_non_nullable
as int,skipped: null == skipped ? _self.skipped : skipped // ignore: cast_nullable_to_non_nullable
as int,removed: null == removed ? _self.removed : removed // ignore: cast_nullable_to_non_nullable
as int,freedBytes: null == freedBytes ? _self.freedBytes : freedBytes // ignore: cast_nullable_to_non_nullable
as int,removedUnknownSize: null == removedUnknownSize ? _self.removedUnknownSize : removedUnknownSize // ignore: cast_nullable_to_non_nullable
as int,convertedBytes: null == convertedBytes ? _self.convertedBytes : convertedBytes // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
mixin _$ReviewStats {

 int get reviewed; int get kept; int get skipped; int get removed; int get freedBytes; int get removedUnknownSize; int get currentStreak; int get longestStreak; List<SessionFigures> get sessions; int get convertedBytes;
/// Create a copy of ReviewStats
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ReviewStatsCopyWith<ReviewStats> get copyWith => _$ReviewStatsCopyWithImpl<ReviewStats>(this as ReviewStats, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ReviewStats;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ReviewStats&&(identical(other.reviewed, _this.reviewed) || other.reviewed == _this.reviewed)&&(identical(other.kept, _this.kept) || other.kept == _this.kept)&&(identical(other.skipped, _this.skipped) || other.skipped == _this.skipped)&&(identical(other.removed, _this.removed) || other.removed == _this.removed)&&(identical(other.freedBytes, _this.freedBytes) || other.freedBytes == _this.freedBytes)&&(identical(other.removedUnknownSize, _this.removedUnknownSize) || other.removedUnknownSize == _this.removedUnknownSize)&&(identical(other.currentStreak, _this.currentStreak) || other.currentStreak == _this.currentStreak)&&(identical(other.longestStreak, _this.longestStreak) || other.longestStreak == _this.longestStreak)&&const DeepCollectionEquality().equals(other.sessions, _this.sessions)&&(identical(other.convertedBytes, _this.convertedBytes) || other.convertedBytes == _this.convertedBytes));
}


@override
int get hashCode {
  final _this = this as ReviewStats;
  return Object.hash(runtimeType,_this.reviewed,_this.kept,_this.skipped,_this.removed,_this.freedBytes,_this.removedUnknownSize,_this.currentStreak,_this.longestStreak,const DeepCollectionEquality().hash(_this.sessions),_this.convertedBytes);
}

@override
String toString() {
  final _this = this as ReviewStats;
  return 'ReviewStats(reviewed: ${_this.reviewed}, kept: ${_this.kept}, skipped: ${_this.skipped}, removed: ${_this.removed}, freedBytes: ${_this.freedBytes}, removedUnknownSize: ${_this.removedUnknownSize}, currentStreak: ${_this.currentStreak}, longestStreak: ${_this.longestStreak}, sessions: ${_this.sessions}, convertedBytes: ${_this.convertedBytes})';
}


}

/// @nodoc
abstract mixin class $ReviewStatsCopyWith<$Res>  {
  factory $ReviewStatsCopyWith(ReviewStats value, $Res Function(ReviewStats) _then) = _$ReviewStatsCopyWithImpl;
@useResult
$Res call({
 int reviewed, int kept, int skipped, int removed, int freedBytes, int removedUnknownSize, int currentStreak, int longestStreak, List<SessionFigures> sessions, int convertedBytes
});




}
/// @nodoc
class _$ReviewStatsCopyWithImpl<$Res>
    implements $ReviewStatsCopyWith<$Res> {
  _$ReviewStatsCopyWithImpl(this._self, this._then);

  final ReviewStats _self;
  final $Res Function(ReviewStats) _then;

/// Create a copy of ReviewStats
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? reviewed = null,Object? kept = null,Object? skipped = null,Object? removed = null,Object? freedBytes = null,Object? removedUnknownSize = null,Object? currentStreak = null,Object? longestStreak = null,Object? sessions = null,Object? convertedBytes = null,}) {
  return _then(ReviewStats(
reviewed: null == reviewed ? _self.reviewed : reviewed // ignore: cast_nullable_to_non_nullable
as int,kept: null == kept ? _self.kept : kept // ignore: cast_nullable_to_non_nullable
as int,skipped: null == skipped ? _self.skipped : skipped // ignore: cast_nullable_to_non_nullable
as int,removed: null == removed ? _self.removed : removed // ignore: cast_nullable_to_non_nullable
as int,freedBytes: null == freedBytes ? _self.freedBytes : freedBytes // ignore: cast_nullable_to_non_nullable
as int,removedUnknownSize: null == removedUnknownSize ? _self.removedUnknownSize : removedUnknownSize // ignore: cast_nullable_to_non_nullable
as int,currentStreak: null == currentStreak ? _self.currentStreak : currentStreak // ignore: cast_nullable_to_non_nullable
as int,longestStreak: null == longestStreak ? _self.longestStreak : longestStreak // ignore: cast_nullable_to_non_nullable
as int,sessions: null == sessions ? _self.sessions : sessions // ignore: cast_nullable_to_non_nullable
as List<SessionFigures>,convertedBytes: null == convertedBytes ? _self.convertedBytes : convertedBytes // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [ReviewStats].
extension ReviewStatsPatterns on ReviewStats {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ReviewStats value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ReviewStats() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ReviewStats value)  $default,){
final _that = this;
switch (_that) {
case _ReviewStats():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ReviewStats value)?  $default,){
final _that = this;
switch (_that) {
case _ReviewStats() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int reviewed,  int kept,  int skipped,  int removed,  int freedBytes,  int removedUnknownSize,  int currentStreak,  int longestStreak,  List<SessionFigures> sessions,  int convertedBytes)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ReviewStats() when $default != null:
return $default(_that.reviewed,_that.kept,_that.skipped,_that.removed,_that.freedBytes,_that.removedUnknownSize,_that.currentStreak,_that.longestStreak,_that.sessions,_that.convertedBytes);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int reviewed,  int kept,  int skipped,  int removed,  int freedBytes,  int removedUnknownSize,  int currentStreak,  int longestStreak,  List<SessionFigures> sessions,  int convertedBytes)  $default,) {final _that = this;
switch (_that) {
case _ReviewStats():
return $default(_that.reviewed,_that.kept,_that.skipped,_that.removed,_that.freedBytes,_that.removedUnknownSize,_that.currentStreak,_that.longestStreak,_that.sessions,_that.convertedBytes);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int reviewed,  int kept,  int skipped,  int removed,  int freedBytes,  int removedUnknownSize,  int currentStreak,  int longestStreak,  List<SessionFigures> sessions,  int convertedBytes)?  $default,) {final _that = this;
switch (_that) {
case _ReviewStats() when $default != null:
return $default(_that.reviewed,_that.kept,_that.skipped,_that.removed,_that.freedBytes,_that.removedUnknownSize,_that.currentStreak,_that.longestStreak,_that.sessions,_that.convertedBytes);case _:
  return null;

}
}

}

/// @nodoc


class _ReviewStats implements ReviewStats {
  const _ReviewStats({required this.reviewed, required this.kept, required this.skipped, required this.removed, required this.freedBytes, required this.removedUnknownSize, required this.currentStreak, required this.longestStreak, required  List<SessionFigures> sessions, this.convertedBytes = 0}): _sessions = sessions;
  

@override final  int reviewed;
@override final  int kept;
@override final  int skipped;
@override final  int removed;
@override final  int freedBytes;
@override final  int removedUnknownSize;
@override final  int currentStreak;
@override final  int longestStreak;
 final  List<SessionFigures> _sessions;
@override List<SessionFigures> get sessions {
  if (_sessions is EqualUnmodifiableListView) return _sessions;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_sessions);
}

@override@JsonKey() final  int convertedBytes;

/// Create a copy of ReviewStats
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ReviewStatsCopyWith<_ReviewStats> get copyWith => __$ReviewStatsCopyWithImpl<_ReviewStats>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ReviewStats&&(identical(other.reviewed, reviewed) || other.reviewed == reviewed)&&(identical(other.kept, kept) || other.kept == kept)&&(identical(other.skipped, skipped) || other.skipped == skipped)&&(identical(other.removed, removed) || other.removed == removed)&&(identical(other.freedBytes, freedBytes) || other.freedBytes == freedBytes)&&(identical(other.removedUnknownSize, removedUnknownSize) || other.removedUnknownSize == removedUnknownSize)&&(identical(other.currentStreak, currentStreak) || other.currentStreak == currentStreak)&&(identical(other.longestStreak, longestStreak) || other.longestStreak == longestStreak)&&const DeepCollectionEquality().equals(other.sessions, _sessions)&&(identical(other.convertedBytes, convertedBytes) || other.convertedBytes == convertedBytes));
}


@override
int get hashCode {
    return Object.hash(runtimeType,reviewed,kept,skipped,removed,freedBytes,removedUnknownSize,currentStreak,longestStreak,const DeepCollectionEquality().hash(_sessions),convertedBytes);
}

@override
String toString() {
    return 'ReviewStats(reviewed: $reviewed, kept: $kept, skipped: $skipped, removed: $removed, freedBytes: $freedBytes, removedUnknownSize: $removedUnknownSize, currentStreak: $currentStreak, longestStreak: $longestStreak, sessions: $sessions, convertedBytes: $convertedBytes)';
}


}

/// @nodoc
abstract mixin class _$ReviewStatsCopyWith<$Res> implements $ReviewStatsCopyWith<$Res> {
  factory _$ReviewStatsCopyWith(_ReviewStats value, $Res Function(_ReviewStats) _then) = __$ReviewStatsCopyWithImpl;
@override @useResult
$Res call({
 int reviewed, int kept, int skipped, int removed, int freedBytes, int removedUnknownSize, int currentStreak, int longestStreak, List<SessionFigures> sessions, int convertedBytes
});




}
/// @nodoc
class __$ReviewStatsCopyWithImpl<$Res>
    implements _$ReviewStatsCopyWith<$Res> {
  __$ReviewStatsCopyWithImpl(this._self, this._then);

  final _ReviewStats _self;
  final $Res Function(_ReviewStats) _then;

/// Create a copy of ReviewStats
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? reviewed = null,Object? kept = null,Object? skipped = null,Object? removed = null,Object? freedBytes = null,Object? removedUnknownSize = null,Object? currentStreak = null,Object? longestStreak = null,Object? sessions = null,Object? convertedBytes = null,}) {
  return _then(_ReviewStats(
reviewed: null == reviewed ? _self.reviewed : reviewed // ignore: cast_nullable_to_non_nullable
as int,kept: null == kept ? _self.kept : kept // ignore: cast_nullable_to_non_nullable
as int,skipped: null == skipped ? _self.skipped : skipped // ignore: cast_nullable_to_non_nullable
as int,removed: null == removed ? _self.removed : removed // ignore: cast_nullable_to_non_nullable
as int,freedBytes: null == freedBytes ? _self.freedBytes : freedBytes // ignore: cast_nullable_to_non_nullable
as int,removedUnknownSize: null == removedUnknownSize ? _self.removedUnknownSize : removedUnknownSize // ignore: cast_nullable_to_non_nullable
as int,currentStreak: null == currentStreak ? _self.currentStreak : currentStreak // ignore: cast_nullable_to_non_nullable
as int,longestStreak: null == longestStreak ? _self.longestStreak : longestStreak // ignore: cast_nullable_to_non_nullable
as int,sessions: null == sessions ? _self._sessions : sessions // ignore: cast_nullable_to_non_nullable
as List<SessionFigures>,convertedBytes: null == convertedBytes ? _self.convertedBytes : convertedBytes // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
mixin _$WidgetFigures {

 int get year; int get month; int get left; int get reviewed; int get currentStreak;
/// Create a copy of WidgetFigures
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WidgetFiguresCopyWith<WidgetFigures> get copyWith => _$WidgetFiguresCopyWithImpl<WidgetFigures>(this as WidgetFigures, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as WidgetFigures;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WidgetFigures&&(identical(other.year, _this.year) || other.year == _this.year)&&(identical(other.month, _this.month) || other.month == _this.month)&&(identical(other.left, _this.left) || other.left == _this.left)&&(identical(other.reviewed, _this.reviewed) || other.reviewed == _this.reviewed)&&(identical(other.currentStreak, _this.currentStreak) || other.currentStreak == _this.currentStreak));
}


@override
int get hashCode {
  final _this = this as WidgetFigures;
  return Object.hash(runtimeType,_this.year,_this.month,_this.left,_this.reviewed,_this.currentStreak);
}

@override
String toString() {
  final _this = this as WidgetFigures;
  return 'WidgetFigures(year: ${_this.year}, month: ${_this.month}, left: ${_this.left}, reviewed: ${_this.reviewed}, currentStreak: ${_this.currentStreak})';
}


}

/// @nodoc
abstract mixin class $WidgetFiguresCopyWith<$Res>  {
  factory $WidgetFiguresCopyWith(WidgetFigures value, $Res Function(WidgetFigures) _then) = _$WidgetFiguresCopyWithImpl;
@useResult
$Res call({
 int year, int month, int left, int reviewed, int currentStreak
});




}
/// @nodoc
class _$WidgetFiguresCopyWithImpl<$Res>
    implements $WidgetFiguresCopyWith<$Res> {
  _$WidgetFiguresCopyWithImpl(this._self, this._then);

  final WidgetFigures _self;
  final $Res Function(WidgetFigures) _then;

/// Create a copy of WidgetFigures
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? year = null,Object? month = null,Object? left = null,Object? reviewed = null,Object? currentStreak = null,}) {
  return _then(WidgetFigures(
year: null == year ? _self.year : year // ignore: cast_nullable_to_non_nullable
as int,month: null == month ? _self.month : month // ignore: cast_nullable_to_non_nullable
as int,left: null == left ? _self.left : left // ignore: cast_nullable_to_non_nullable
as int,reviewed: null == reviewed ? _self.reviewed : reviewed // ignore: cast_nullable_to_non_nullable
as int,currentStreak: null == currentStreak ? _self.currentStreak : currentStreak // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [WidgetFigures].
extension WidgetFiguresPatterns on WidgetFigures {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WidgetFigures value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WidgetFigures() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WidgetFigures value)  $default,){
final _that = this;
switch (_that) {
case _WidgetFigures():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WidgetFigures value)?  $default,){
final _that = this;
switch (_that) {
case _WidgetFigures() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int year,  int month,  int left,  int reviewed,  int currentStreak)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WidgetFigures() when $default != null:
return $default(_that.year,_that.month,_that.left,_that.reviewed,_that.currentStreak);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int year,  int month,  int left,  int reviewed,  int currentStreak)  $default,) {final _that = this;
switch (_that) {
case _WidgetFigures():
return $default(_that.year,_that.month,_that.left,_that.reviewed,_that.currentStreak);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int year,  int month,  int left,  int reviewed,  int currentStreak)?  $default,) {final _that = this;
switch (_that) {
case _WidgetFigures() when $default != null:
return $default(_that.year,_that.month,_that.left,_that.reviewed,_that.currentStreak);case _:
  return null;

}
}

}

/// @nodoc


class _WidgetFigures implements WidgetFigures {
  const _WidgetFigures({required this.year, required this.month, required this.left, required this.reviewed, required this.currentStreak});
  

@override final  int year;
@override final  int month;
@override final  int left;
@override final  int reviewed;
@override final  int currentStreak;

/// Create a copy of WidgetFigures
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WidgetFiguresCopyWith<_WidgetFigures> get copyWith => __$WidgetFiguresCopyWithImpl<_WidgetFigures>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WidgetFigures&&(identical(other.year, year) || other.year == year)&&(identical(other.month, month) || other.month == month)&&(identical(other.left, left) || other.left == left)&&(identical(other.reviewed, reviewed) || other.reviewed == reviewed)&&(identical(other.currentStreak, currentStreak) || other.currentStreak == currentStreak));
}


@override
int get hashCode {
    return Object.hash(runtimeType,year,month,left,reviewed,currentStreak);
}

@override
String toString() {
    return 'WidgetFigures(year: $year, month: $month, left: $left, reviewed: $reviewed, currentStreak: $currentStreak)';
}


}

/// @nodoc
abstract mixin class _$WidgetFiguresCopyWith<$Res> implements $WidgetFiguresCopyWith<$Res> {
  factory _$WidgetFiguresCopyWith(_WidgetFigures value, $Res Function(_WidgetFigures) _then) = __$WidgetFiguresCopyWithImpl;
@override @useResult
$Res call({
 int year, int month, int left, int reviewed, int currentStreak
});




}
/// @nodoc
class __$WidgetFiguresCopyWithImpl<$Res>
    implements _$WidgetFiguresCopyWith<$Res> {
  __$WidgetFiguresCopyWithImpl(this._self, this._then);

  final _WidgetFigures _self;
  final $Res Function(_WidgetFigures) _then;

/// Create a copy of WidgetFigures
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? year = null,Object? month = null,Object? left = null,Object? reviewed = null,Object? currentStreak = null,}) {
  return _then(_WidgetFigures(
year: null == year ? _self.year : year // ignore: cast_nullable_to_non_nullable
as int,month: null == month ? _self.month : month // ignore: cast_nullable_to_non_nullable
as int,left: null == left ? _self.left : left // ignore: cast_nullable_to_non_nullable
as int,reviewed: null == reviewed ? _self.reviewed : reviewed // ignore: cast_nullable_to_non_nullable
as int,currentStreak: null == currentStreak ? _self.currentStreak : currentStreak // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
mixin _$ExportFile {

 String get json; int get byteSize;
/// Create a copy of ExportFile
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ExportFileCopyWith<ExportFile> get copyWith => _$ExportFileCopyWithImpl<ExportFile>(this as ExportFile, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ExportFile;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ExportFile&&(identical(other.json, _this.json) || other.json == _this.json)&&(identical(other.byteSize, _this.byteSize) || other.byteSize == _this.byteSize));
}


@override
int get hashCode {
  final _this = this as ExportFile;
  return Object.hash(runtimeType,_this.json,_this.byteSize);
}

@override
String toString() {
  final _this = this as ExportFile;
  return 'ExportFile(json: ${_this.json}, byteSize: ${_this.byteSize})';
}


}

/// @nodoc
abstract mixin class $ExportFileCopyWith<$Res>  {
  factory $ExportFileCopyWith(ExportFile value, $Res Function(ExportFile) _then) = _$ExportFileCopyWithImpl;
@useResult
$Res call({
 String json, int byteSize
});




}
/// @nodoc
class _$ExportFileCopyWithImpl<$Res>
    implements $ExportFileCopyWith<$Res> {
  _$ExportFileCopyWithImpl(this._self, this._then);

  final ExportFile _self;
  final $Res Function(ExportFile) _then;

/// Create a copy of ExportFile
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? json = null,Object? byteSize = null,}) {
  return _then(ExportFile(
json: null == json ? _self.json : json // ignore: cast_nullable_to_non_nullable
as String,byteSize: null == byteSize ? _self.byteSize : byteSize // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [ExportFile].
extension ExportFilePatterns on ExportFile {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ExportFile value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ExportFile() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ExportFile value)  $default,){
final _that = this;
switch (_that) {
case _ExportFile():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ExportFile value)?  $default,){
final _that = this;
switch (_that) {
case _ExportFile() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String json,  int byteSize)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ExportFile() when $default != null:
return $default(_that.json,_that.byteSize);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String json,  int byteSize)  $default,) {final _that = this;
switch (_that) {
case _ExportFile():
return $default(_that.json,_that.byteSize);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String json,  int byteSize)?  $default,) {final _that = this;
switch (_that) {
case _ExportFile() when $default != null:
return $default(_that.json,_that.byteSize);case _:
  return null;

}
}

}

/// @nodoc


class _ExportFile implements ExportFile {
  const _ExportFile({required this.json, required this.byteSize});
  

@override final  String json;
@override final  int byteSize;

/// Create a copy of ExportFile
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ExportFileCopyWith<_ExportFile> get copyWith => __$ExportFileCopyWithImpl<_ExportFile>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ExportFile&&(identical(other.json, json) || other.json == json)&&(identical(other.byteSize, byteSize) || other.byteSize == byteSize));
}


@override
int get hashCode {
    return Object.hash(runtimeType,json,byteSize);
}

@override
String toString() {
    return 'ExportFile(json: $json, byteSize: $byteSize)';
}


}

/// @nodoc
abstract mixin class _$ExportFileCopyWith<$Res> implements $ExportFileCopyWith<$Res> {
  factory _$ExportFileCopyWith(_ExportFile value, $Res Function(_ExportFile) _then) = __$ExportFileCopyWithImpl;
@override @useResult
$Res call({
 String json, int byteSize
});




}
/// @nodoc
class __$ExportFileCopyWithImpl<$Res>
    implements _$ExportFileCopyWith<$Res> {
  __$ExportFileCopyWithImpl(this._self, this._then);

  final _ExportFile _self;
  final $Res Function(_ExportFile) _then;

/// Create a copy of ExportFile
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? json = null,Object? byteSize = null,}) {
  return _then(_ExportFile(
json: null == json ? _self.json : json // ignore: cast_nullable_to_non_nullable
as String,byteSize: null == byteSize ? _self.byteSize : byteSize // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
