// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'scan.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ScanProgress {

 int get finished; int get total;
/// Create a copy of ScanProgress
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ScanProgressCopyWith<ScanProgress> get copyWith => _$ScanProgressCopyWithImpl<ScanProgress>(this as ScanProgress, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ScanProgress;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ScanProgress&&(identical(other.finished, _this.finished) || other.finished == _this.finished)&&(identical(other.total, _this.total) || other.total == _this.total));
}


@override
int get hashCode {
  final _this = this as ScanProgress;
  return Object.hash(runtimeType,_this.finished,_this.total);
}

@override
String toString() {
  final _this = this as ScanProgress;
  return 'ScanProgress(finished: ${_this.finished}, total: ${_this.total})';
}


}

/// @nodoc
abstract mixin class $ScanProgressCopyWith<$Res>  {
  factory $ScanProgressCopyWith(ScanProgress value, $Res Function(ScanProgress) _then) = _$ScanProgressCopyWithImpl;
@useResult
$Res call({
 int finished, int total
});




}
/// @nodoc
class _$ScanProgressCopyWithImpl<$Res>
    implements $ScanProgressCopyWith<$Res> {
  _$ScanProgressCopyWithImpl(this._self, this._then);

  final ScanProgress _self;
  final $Res Function(ScanProgress) _then;

/// Create a copy of ScanProgress
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? finished = null,Object? total = null,}) {
  return _then(ScanProgress(
finished: null == finished ? _self.finished : finished // ignore: cast_nullable_to_non_nullable
as int,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [ScanProgress].
extension ScanProgressPatterns on ScanProgress {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ScanProgress value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ScanProgress() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ScanProgress value)  $default,){
final _that = this;
switch (_that) {
case _ScanProgress():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ScanProgress value)?  $default,){
final _that = this;
switch (_that) {
case _ScanProgress() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int finished,  int total)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ScanProgress() when $default != null:
return $default(_that.finished,_that.total);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int finished,  int total)  $default,) {final _that = this;
switch (_that) {
case _ScanProgress():
return $default(_that.finished,_that.total);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int finished,  int total)?  $default,) {final _that = this;
switch (_that) {
case _ScanProgress() when $default != null:
return $default(_that.finished,_that.total);case _:
  return null;

}
}

}

/// @nodoc


class _ScanProgress implements ScanProgress {
  const _ScanProgress({required this.finished, required this.total});
  

@override final  int finished;
@override final  int total;

/// Create a copy of ScanProgress
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ScanProgressCopyWith<_ScanProgress> get copyWith => __$ScanProgressCopyWithImpl<_ScanProgress>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ScanProgress&&(identical(other.finished, finished) || other.finished == finished)&&(identical(other.total, total) || other.total == total));
}


@override
int get hashCode {
    return Object.hash(runtimeType,finished,total);
}

@override
String toString() {
    return 'ScanProgress(finished: $finished, total: $total)';
}


}

/// @nodoc
abstract mixin class _$ScanProgressCopyWith<$Res> implements $ScanProgressCopyWith<$Res> {
  factory _$ScanProgressCopyWith(_ScanProgress value, $Res Function(_ScanProgress) _then) = __$ScanProgressCopyWithImpl;
@override @useResult
$Res call({
 int finished, int total
});




}
/// @nodoc
class __$ScanProgressCopyWithImpl<$Res>
    implements _$ScanProgressCopyWith<$Res> {
  __$ScanProgressCopyWithImpl(this._self, this._then);

  final _ScanProgress _self;
  final $Res Function(_ScanProgress) _then;

/// Create a copy of ScanProgress
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? finished = null,Object? total = null,}) {
  return _then(_ScanProgress(
finished: null == finished ? _self.finished : finished // ignore: cast_nullable_to_non_nullable
as int,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
mixin _$ScanBatch {

 List<ScanWork> get work; bool get finished; ScanProgress get progress;
/// Create a copy of ScanBatch
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ScanBatchCopyWith<ScanBatch> get copyWith => _$ScanBatchCopyWithImpl<ScanBatch>(this as ScanBatch, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ScanBatch;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ScanBatch&&const DeepCollectionEquality().equals(other.work, _this.work)&&(identical(other.finished, _this.finished) || other.finished == _this.finished)&&(identical(other.progress, _this.progress) || other.progress == _this.progress));
}


@override
int get hashCode {
  final _this = this as ScanBatch;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.work),_this.finished,_this.progress);
}

@override
String toString() {
  final _this = this as ScanBatch;
  return 'ScanBatch(work: ${_this.work}, finished: ${_this.finished}, progress: ${_this.progress})';
}


}

/// @nodoc
abstract mixin class $ScanBatchCopyWith<$Res>  {
  factory $ScanBatchCopyWith(ScanBatch value, $Res Function(ScanBatch) _then) = _$ScanBatchCopyWithImpl;
@useResult
$Res call({
 List<ScanWork> work, bool finished, ScanProgress progress
});


$ScanProgressCopyWith<$Res> get progress;

}
/// @nodoc
class _$ScanBatchCopyWithImpl<$Res>
    implements $ScanBatchCopyWith<$Res> {
  _$ScanBatchCopyWithImpl(this._self, this._then);

  final ScanBatch _self;
  final $Res Function(ScanBatch) _then;

/// Create a copy of ScanBatch
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? work = null,Object? finished = null,Object? progress = null,}) {
  return _then(ScanBatch(
work: null == work ? _self.work : work // ignore: cast_nullable_to_non_nullable
as List<ScanWork>,finished: null == finished ? _self.finished : finished // ignore: cast_nullable_to_non_nullable
as bool,progress: null == progress ? _self.progress : progress // ignore: cast_nullable_to_non_nullable
as ScanProgress,
  ));
}
/// Create a copy of ScanBatch
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ScanProgressCopyWith<$Res> get progress {
  
  return $ScanProgressCopyWith<$Res>(_self.progress, (value) {
    return _then(_self.copyWith(progress: value));
  });
}
}


/// Adds pattern-matching-related methods to [ScanBatch].
extension ScanBatchPatterns on ScanBatch {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ScanBatch value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ScanBatch() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ScanBatch value)  $default,){
final _that = this;
switch (_that) {
case _ScanBatch():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ScanBatch value)?  $default,){
final _that = this;
switch (_that) {
case _ScanBatch() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<ScanWork> work,  bool finished,  ScanProgress progress)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ScanBatch() when $default != null:
return $default(_that.work,_that.finished,_that.progress);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<ScanWork> work,  bool finished,  ScanProgress progress)  $default,) {final _that = this;
switch (_that) {
case _ScanBatch():
return $default(_that.work,_that.finished,_that.progress);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<ScanWork> work,  bool finished,  ScanProgress progress)?  $default,) {final _that = this;
switch (_that) {
case _ScanBatch() when $default != null:
return $default(_that.work,_that.finished,_that.progress);case _:
  return null;

}
}

}

/// @nodoc


class _ScanBatch implements ScanBatch {
  const _ScanBatch({required  List<ScanWork> work, required this.finished, required this.progress}): _work = work;
  

 final  List<ScanWork> _work;
@override List<ScanWork> get work {
  if (_work is EqualUnmodifiableListView) return _work;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_work);
}

@override final  bool finished;
@override final  ScanProgress progress;

/// Create a copy of ScanBatch
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ScanBatchCopyWith<_ScanBatch> get copyWith => __$ScanBatchCopyWithImpl<_ScanBatch>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ScanBatch&&const DeepCollectionEquality().equals(other.work, _work)&&(identical(other.finished, finished) || other.finished == finished)&&(identical(other.progress, progress) || other.progress == progress));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_work),finished,progress);
}

@override
String toString() {
    return 'ScanBatch(work: $work, finished: $finished, progress: $progress)';
}


}

/// @nodoc
abstract mixin class _$ScanBatchCopyWith<$Res> implements $ScanBatchCopyWith<$Res> {
  factory _$ScanBatchCopyWith(_ScanBatch value, $Res Function(_ScanBatch) _then) = __$ScanBatchCopyWithImpl;
@override @useResult
$Res call({
 List<ScanWork> work, bool finished, ScanProgress progress
});


@override $ScanProgressCopyWith<$Res> get progress;

}
/// @nodoc
class __$ScanBatchCopyWithImpl<$Res>
    implements _$ScanBatchCopyWith<$Res> {
  __$ScanBatchCopyWithImpl(this._self, this._then);

  final _ScanBatch _self;
  final $Res Function(_ScanBatch) _then;

/// Create a copy of ScanBatch
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? work = null,Object? finished = null,Object? progress = null,}) {
  return _then(_ScanBatch(
work: null == work ? _self._work : work // ignore: cast_nullable_to_non_nullable
as List<ScanWork>,finished: null == finished ? _self.finished : finished // ignore: cast_nullable_to_non_nullable
as bool,progress: null == progress ? _self.progress : progress // ignore: cast_nullable_to_non_nullable
as ScanProgress,
  ));
}

/// Create a copy of ScanBatch
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ScanProgressCopyWith<$Res> get progress {
  
  return $ScanProgressCopyWith<$Res>(_self.progress, (value) {
    return _then(_self.copyWith(progress: value));
  });
}
}

// dart format on
