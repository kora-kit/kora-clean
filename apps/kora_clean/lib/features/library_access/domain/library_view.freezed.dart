// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'library_view.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$LibraryView {

 LibraryAccess get access; LibraryStatus get status; int get pendingCommits;
/// Create a copy of LibraryView
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LibraryViewCopyWith<LibraryView> get copyWith => _$LibraryViewCopyWithImpl<LibraryView>(this as LibraryView, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as LibraryView;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LibraryView&&(identical(other.access, _this.access) || other.access == _this.access)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.pendingCommits, _this.pendingCommits) || other.pendingCommits == _this.pendingCommits));
}


@override
int get hashCode {
  final _this = this as LibraryView;
  return Object.hash(runtimeType,_this.access,_this.status,_this.pendingCommits);
}

@override
String toString() {
  final _this = this as LibraryView;
  return 'LibraryView(access: ${_this.access}, status: ${_this.status}, pendingCommits: ${_this.pendingCommits})';
}


}

/// @nodoc
abstract mixin class $LibraryViewCopyWith<$Res>  {
  factory $LibraryViewCopyWith(LibraryView value, $Res Function(LibraryView) _then) = _$LibraryViewCopyWithImpl;
@useResult
$Res call({
 LibraryAccess access, LibraryStatus status, int pendingCommits
});


$LibraryStatusCopyWith<$Res> get status;

}
/// @nodoc
class _$LibraryViewCopyWithImpl<$Res>
    implements $LibraryViewCopyWith<$Res> {
  _$LibraryViewCopyWithImpl(this._self, this._then);

  final LibraryView _self;
  final $Res Function(LibraryView) _then;

/// Create a copy of LibraryView
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? access = null,Object? status = null,Object? pendingCommits = null,}) {
  return _then(LibraryView(
access: null == access ? _self.access : access // ignore: cast_nullable_to_non_nullable
as LibraryAccess,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as LibraryStatus,pendingCommits: null == pendingCommits ? _self.pendingCommits : pendingCommits // ignore: cast_nullable_to_non_nullable
as int,
  ));
}
/// Create a copy of LibraryView
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LibraryStatusCopyWith<$Res> get status {
  
  return $LibraryStatusCopyWith<$Res>(_self.status, (value) {
    return _then(_self.copyWith(status: value));
  });
}
}


/// Adds pattern-matching-related methods to [LibraryView].
extension LibraryViewPatterns on LibraryView {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LibraryView value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LibraryView() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LibraryView value)  $default,){
final _that = this;
switch (_that) {
case _LibraryView():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LibraryView value)?  $default,){
final _that = this;
switch (_that) {
case _LibraryView() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( LibraryAccess access,  LibraryStatus status,  int pendingCommits)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LibraryView() when $default != null:
return $default(_that.access,_that.status,_that.pendingCommits);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( LibraryAccess access,  LibraryStatus status,  int pendingCommits)  $default,) {final _that = this;
switch (_that) {
case _LibraryView():
return $default(_that.access,_that.status,_that.pendingCommits);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( LibraryAccess access,  LibraryStatus status,  int pendingCommits)?  $default,) {final _that = this;
switch (_that) {
case _LibraryView() when $default != null:
return $default(_that.access,_that.status,_that.pendingCommits);case _:
  return null;

}
}

}

/// @nodoc


class _LibraryView implements LibraryView {
  const _LibraryView({required this.access, required this.status, this.pendingCommits = 0});
  

@override final  LibraryAccess access;
@override final  LibraryStatus status;
@override@JsonKey() final  int pendingCommits;

/// Create a copy of LibraryView
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LibraryViewCopyWith<_LibraryView> get copyWith => __$LibraryViewCopyWithImpl<_LibraryView>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LibraryView&&(identical(other.access, access) || other.access == access)&&(identical(other.status, status) || other.status == status)&&(identical(other.pendingCommits, pendingCommits) || other.pendingCommits == pendingCommits));
}


@override
int get hashCode {
    return Object.hash(runtimeType,access,status,pendingCommits);
}

@override
String toString() {
    return 'LibraryView(access: $access, status: $status, pendingCommits: $pendingCommits)';
}


}

/// @nodoc
abstract mixin class _$LibraryViewCopyWith<$Res> implements $LibraryViewCopyWith<$Res> {
  factory _$LibraryViewCopyWith(_LibraryView value, $Res Function(_LibraryView) _then) = __$LibraryViewCopyWithImpl;
@override @useResult
$Res call({
 LibraryAccess access, LibraryStatus status, int pendingCommits
});


@override $LibraryStatusCopyWith<$Res> get status;

}
/// @nodoc
class __$LibraryViewCopyWithImpl<$Res>
    implements _$LibraryViewCopyWith<$Res> {
  __$LibraryViewCopyWithImpl(this._self, this._then);

  final _LibraryView _self;
  final $Res Function(_LibraryView) _then;

/// Create a copy of LibraryView
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? access = null,Object? status = null,Object? pendingCommits = null,}) {
  return _then(_LibraryView(
access: null == access ? _self.access : access // ignore: cast_nullable_to_non_nullable
as LibraryAccess,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as LibraryStatus,pendingCommits: null == pendingCommits ? _self.pendingCommits : pendingCommits // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

/// Create a copy of LibraryView
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LibraryStatusCopyWith<$Res> get status {
  
  return $LibraryStatusCopyWith<$Res>(_self.status, (value) {
    return _then(_self.copyWith(status: value));
  });
}
}

// dart format on
