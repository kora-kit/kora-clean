// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'library_status.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$LibraryStatus {

 int get generation; bool get syncComplete; int get availablePhotos; int get availableVideos;
/// Create a copy of LibraryStatus
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LibraryStatusCopyWith<LibraryStatus> get copyWith => _$LibraryStatusCopyWithImpl<LibraryStatus>(this as LibraryStatus, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as LibraryStatus;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LibraryStatus&&(identical(other.generation, _this.generation) || other.generation == _this.generation)&&(identical(other.syncComplete, _this.syncComplete) || other.syncComplete == _this.syncComplete)&&(identical(other.availablePhotos, _this.availablePhotos) || other.availablePhotos == _this.availablePhotos)&&(identical(other.availableVideos, _this.availableVideos) || other.availableVideos == _this.availableVideos));
}


@override
int get hashCode {
  final _this = this as LibraryStatus;
  return Object.hash(runtimeType,_this.generation,_this.syncComplete,_this.availablePhotos,_this.availableVideos);
}

@override
String toString() {
  final _this = this as LibraryStatus;
  return 'LibraryStatus(generation: ${_this.generation}, syncComplete: ${_this.syncComplete}, availablePhotos: ${_this.availablePhotos}, availableVideos: ${_this.availableVideos})';
}


}

/// @nodoc
abstract mixin class $LibraryStatusCopyWith<$Res>  {
  factory $LibraryStatusCopyWith(LibraryStatus value, $Res Function(LibraryStatus) _then) = _$LibraryStatusCopyWithImpl;
@useResult
$Res call({
 int generation, bool syncComplete, int availablePhotos, int availableVideos
});




}
/// @nodoc
class _$LibraryStatusCopyWithImpl<$Res>
    implements $LibraryStatusCopyWith<$Res> {
  _$LibraryStatusCopyWithImpl(this._self, this._then);

  final LibraryStatus _self;
  final $Res Function(LibraryStatus) _then;

/// Create a copy of LibraryStatus
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? generation = null,Object? syncComplete = null,Object? availablePhotos = null,Object? availableVideos = null,}) {
  return _then(LibraryStatus(
generation: null == generation ? _self.generation : generation // ignore: cast_nullable_to_non_nullable
as int,syncComplete: null == syncComplete ? _self.syncComplete : syncComplete // ignore: cast_nullable_to_non_nullable
as bool,availablePhotos: null == availablePhotos ? _self.availablePhotos : availablePhotos // ignore: cast_nullable_to_non_nullable
as int,availableVideos: null == availableVideos ? _self.availableVideos : availableVideos // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [LibraryStatus].
extension LibraryStatusPatterns on LibraryStatus {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LibraryStatus value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LibraryStatus() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LibraryStatus value)  $default,){
final _that = this;
switch (_that) {
case _LibraryStatus():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LibraryStatus value)?  $default,){
final _that = this;
switch (_that) {
case _LibraryStatus() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int generation,  bool syncComplete,  int availablePhotos,  int availableVideos)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LibraryStatus() when $default != null:
return $default(_that.generation,_that.syncComplete,_that.availablePhotos,_that.availableVideos);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int generation,  bool syncComplete,  int availablePhotos,  int availableVideos)  $default,) {final _that = this;
switch (_that) {
case _LibraryStatus():
return $default(_that.generation,_that.syncComplete,_that.availablePhotos,_that.availableVideos);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int generation,  bool syncComplete,  int availablePhotos,  int availableVideos)?  $default,) {final _that = this;
switch (_that) {
case _LibraryStatus() when $default != null:
return $default(_that.generation,_that.syncComplete,_that.availablePhotos,_that.availableVideos);case _:
  return null;

}
}

}

/// @nodoc


class _LibraryStatus implements LibraryStatus {
  const _LibraryStatus({required this.generation, required this.syncComplete, required this.availablePhotos, required this.availableVideos});
  

@override final  int generation;
@override final  bool syncComplete;
@override final  int availablePhotos;
@override final  int availableVideos;

/// Create a copy of LibraryStatus
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LibraryStatusCopyWith<_LibraryStatus> get copyWith => __$LibraryStatusCopyWithImpl<_LibraryStatus>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LibraryStatus&&(identical(other.generation, generation) || other.generation == generation)&&(identical(other.syncComplete, syncComplete) || other.syncComplete == syncComplete)&&(identical(other.availablePhotos, availablePhotos) || other.availablePhotos == availablePhotos)&&(identical(other.availableVideos, availableVideos) || other.availableVideos == availableVideos));
}


@override
int get hashCode {
    return Object.hash(runtimeType,generation,syncComplete,availablePhotos,availableVideos);
}

@override
String toString() {
    return 'LibraryStatus(generation: $generation, syncComplete: $syncComplete, availablePhotos: $availablePhotos, availableVideos: $availableVideos)';
}


}

/// @nodoc
abstract mixin class _$LibraryStatusCopyWith<$Res> implements $LibraryStatusCopyWith<$Res> {
  factory _$LibraryStatusCopyWith(_LibraryStatus value, $Res Function(_LibraryStatus) _then) = __$LibraryStatusCopyWithImpl;
@override @useResult
$Res call({
 int generation, bool syncComplete, int availablePhotos, int availableVideos
});




}
/// @nodoc
class __$LibraryStatusCopyWithImpl<$Res>
    implements _$LibraryStatusCopyWith<$Res> {
  __$LibraryStatusCopyWithImpl(this._self, this._then);

  final _LibraryStatus _self;
  final $Res Function(_LibraryStatus) _then;

/// Create a copy of LibraryStatus
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? generation = null,Object? syncComplete = null,Object? availablePhotos = null,Object? availableVideos = null,}) {
  return _then(_LibraryStatus(
generation: null == generation ? _self.generation : generation // ignore: cast_nullable_to_non_nullable
as int,syncComplete: null == syncComplete ? _self.syncComplete : syncComplete // ignore: cast_nullable_to_non_nullable
as bool,availablePhotos: null == availablePhotos ? _self.availablePhotos : availablePhotos // ignore: cast_nullable_to_non_nullable
as int,availableVideos: null == availableVideos ? _self.availableVideos : availableVideos // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
mixin _$SyncCounts {

 int get added; int get changed; int get unavailable;
/// Create a copy of SyncCounts
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SyncCountsCopyWith<SyncCounts> get copyWith => _$SyncCountsCopyWithImpl<SyncCounts>(this as SyncCounts, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as SyncCounts;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SyncCounts&&(identical(other.added, _this.added) || other.added == _this.added)&&(identical(other.changed, _this.changed) || other.changed == _this.changed)&&(identical(other.unavailable, _this.unavailable) || other.unavailable == _this.unavailable));
}


@override
int get hashCode {
  final _this = this as SyncCounts;
  return Object.hash(runtimeType,_this.added,_this.changed,_this.unavailable);
}

@override
String toString() {
  final _this = this as SyncCounts;
  return 'SyncCounts(added: ${_this.added}, changed: ${_this.changed}, unavailable: ${_this.unavailable})';
}


}

/// @nodoc
abstract mixin class $SyncCountsCopyWith<$Res>  {
  factory $SyncCountsCopyWith(SyncCounts value, $Res Function(SyncCounts) _then) = _$SyncCountsCopyWithImpl;
@useResult
$Res call({
 int added, int changed, int unavailable
});




}
/// @nodoc
class _$SyncCountsCopyWithImpl<$Res>
    implements $SyncCountsCopyWith<$Res> {
  _$SyncCountsCopyWithImpl(this._self, this._then);

  final SyncCounts _self;
  final $Res Function(SyncCounts) _then;

/// Create a copy of SyncCounts
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? added = null,Object? changed = null,Object? unavailable = null,}) {
  return _then(SyncCounts(
added: null == added ? _self.added : added // ignore: cast_nullable_to_non_nullable
as int,changed: null == changed ? _self.changed : changed // ignore: cast_nullable_to_non_nullable
as int,unavailable: null == unavailable ? _self.unavailable : unavailable // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [SyncCounts].
extension SyncCountsPatterns on SyncCounts {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SyncCounts value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SyncCounts() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SyncCounts value)  $default,){
final _that = this;
switch (_that) {
case _SyncCounts():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SyncCounts value)?  $default,){
final _that = this;
switch (_that) {
case _SyncCounts() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int added,  int changed,  int unavailable)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SyncCounts() when $default != null:
return $default(_that.added,_that.changed,_that.unavailable);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int added,  int changed,  int unavailable)  $default,) {final _that = this;
switch (_that) {
case _SyncCounts():
return $default(_that.added,_that.changed,_that.unavailable);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int added,  int changed,  int unavailable)?  $default,) {final _that = this;
switch (_that) {
case _SyncCounts() when $default != null:
return $default(_that.added,_that.changed,_that.unavailable);case _:
  return null;

}
}

}

/// @nodoc


class _SyncCounts implements SyncCounts {
  const _SyncCounts({required this.added, required this.changed, required this.unavailable});
  

@override final  int added;
@override final  int changed;
@override final  int unavailable;

/// Create a copy of SyncCounts
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SyncCountsCopyWith<_SyncCounts> get copyWith => __$SyncCountsCopyWithImpl<_SyncCounts>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SyncCounts&&(identical(other.added, added) || other.added == added)&&(identical(other.changed, changed) || other.changed == changed)&&(identical(other.unavailable, unavailable) || other.unavailable == unavailable));
}


@override
int get hashCode {
    return Object.hash(runtimeType,added,changed,unavailable);
}

@override
String toString() {
    return 'SyncCounts(added: $added, changed: $changed, unavailable: $unavailable)';
}


}

/// @nodoc
abstract mixin class _$SyncCountsCopyWith<$Res> implements $SyncCountsCopyWith<$Res> {
  factory _$SyncCountsCopyWith(_SyncCounts value, $Res Function(_SyncCounts) _then) = __$SyncCountsCopyWithImpl;
@override @useResult
$Res call({
 int added, int changed, int unavailable
});




}
/// @nodoc
class __$SyncCountsCopyWithImpl<$Res>
    implements _$SyncCountsCopyWith<$Res> {
  __$SyncCountsCopyWithImpl(this._self, this._then);

  final _SyncCounts _self;
  final $Res Function(_SyncCounts) _then;

/// Create a copy of SyncCounts
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? added = null,Object? changed = null,Object? unavailable = null,}) {
  return _then(_SyncCounts(
added: null == added ? _self.added : added // ignore: cast_nullable_to_non_nullable
as int,changed: null == changed ? _self.changed : changed // ignore: cast_nullable_to_non_nullable
as int,unavailable: null == unavailable ? _self.unavailable : unavailable // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
