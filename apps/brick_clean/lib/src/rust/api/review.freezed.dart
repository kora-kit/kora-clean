// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'review.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CleanAlbumUpdate {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CleanAlbumUpdate);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'CleanAlbumUpdate()';
}


}

/// @nodoc
class $CleanAlbumUpdateCopyWith<$Res>  {
$CleanAlbumUpdateCopyWith(CleanAlbumUpdate _, $Res Function(CleanAlbumUpdate) __);
}


/// Adds pattern-matching-related methods to [CleanAlbumUpdate].
extension CleanAlbumUpdatePatterns on CleanAlbumUpdate {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( CleanAlbumUpdate_Unchanged value)?  unchanged,TResult Function( CleanAlbumUpdate_Members value)?  members,TResult Function( CleanAlbumUpdate_Gone value)?  gone,required TResult orElse(),}){
final _that = this;
switch (_that) {
case CleanAlbumUpdate_Unchanged() when unchanged != null:
return unchanged(_that);case CleanAlbumUpdate_Members() when members != null:
return members(_that);case CleanAlbumUpdate_Gone() when gone != null:
return gone(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( CleanAlbumUpdate_Unchanged value)  unchanged,required TResult Function( CleanAlbumUpdate_Members value)  members,required TResult Function( CleanAlbumUpdate_Gone value)  gone,}){
final _that = this;
switch (_that) {
case CleanAlbumUpdate_Unchanged():
return unchanged(_that);case CleanAlbumUpdate_Members():
return members(_that);case CleanAlbumUpdate_Gone():
return gone(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( CleanAlbumUpdate_Unchanged value)?  unchanged,TResult? Function( CleanAlbumUpdate_Members value)?  members,TResult? Function( CleanAlbumUpdate_Gone value)?  gone,}){
final _that = this;
switch (_that) {
case CleanAlbumUpdate_Unchanged() when unchanged != null:
return unchanged(_that);case CleanAlbumUpdate_Members() when members != null:
return members(_that);case CleanAlbumUpdate_Gone() when gone != null:
return gone(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  unchanged,TResult Function( List<String> field0)?  members,TResult Function()?  gone,required TResult orElse(),}) {final _that = this;
switch (_that) {
case CleanAlbumUpdate_Unchanged() when unchanged != null:
return unchanged();case CleanAlbumUpdate_Members() when members != null:
return members(_that.field0);case CleanAlbumUpdate_Gone() when gone != null:
return gone();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  unchanged,required TResult Function( List<String> field0)  members,required TResult Function()  gone,}) {final _that = this;
switch (_that) {
case CleanAlbumUpdate_Unchanged():
return unchanged();case CleanAlbumUpdate_Members():
return members(_that.field0);case CleanAlbumUpdate_Gone():
return gone();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  unchanged,TResult? Function( List<String> field0)?  members,TResult? Function()?  gone,}) {final _that = this;
switch (_that) {
case CleanAlbumUpdate_Unchanged() when unchanged != null:
return unchanged();case CleanAlbumUpdate_Members() when members != null:
return members(_that.field0);case CleanAlbumUpdate_Gone() when gone != null:
return gone();case _:
  return null;

}
}

}

/// @nodoc


class CleanAlbumUpdate_Unchanged extends CleanAlbumUpdate {
  const CleanAlbumUpdate_Unchanged(): super._();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CleanAlbumUpdate_Unchanged);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'CleanAlbumUpdate.unchanged()';
}


}




/// @nodoc


class CleanAlbumUpdate_Members extends CleanAlbumUpdate {
  const CleanAlbumUpdate_Members( List<String> field0): _field0 = field0,super._();
  

 final  List<String> _field0;
 List<String> get field0 {
  if (_field0 is EqualUnmodifiableListView) return _field0;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_field0);
}


/// Create a copy of CleanAlbumUpdate
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CleanAlbumUpdate_MembersCopyWith<CleanAlbumUpdate_Members> get copyWith => _$CleanAlbumUpdate_MembersCopyWithImpl<CleanAlbumUpdate_Members>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CleanAlbumUpdate_Members&&const DeepCollectionEquality().equals(other.field0, _field0));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_field0));
}

@override
String toString() {
    return 'CleanAlbumUpdate.members(field0: $field0)';
}


}

/// @nodoc
abstract mixin class $CleanAlbumUpdate_MembersCopyWith<$Res> implements $CleanAlbumUpdateCopyWith<$Res> {
  factory $CleanAlbumUpdate_MembersCopyWith(CleanAlbumUpdate_Members value, $Res Function(CleanAlbumUpdate_Members) _then) = _$CleanAlbumUpdate_MembersCopyWithImpl;
@useResult
$Res call({
 List<String> field0
});




}
/// @nodoc
class _$CleanAlbumUpdate_MembersCopyWithImpl<$Res>
    implements $CleanAlbumUpdate_MembersCopyWith<$Res> {
  _$CleanAlbumUpdate_MembersCopyWithImpl(this._self, this._then);

  final CleanAlbumUpdate_Members _self;
  final $Res Function(CleanAlbumUpdate_Members) _then;

/// Create a copy of CleanAlbumUpdate
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? field0 = null,}) {
  return _then(CleanAlbumUpdate_Members(
null == field0 ? _self._field0 : field0 // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}

/// @nodoc


class CleanAlbumUpdate_Gone extends CleanAlbumUpdate {
  const CleanAlbumUpdate_Gone(): super._();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CleanAlbumUpdate_Gone);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'CleanAlbumUpdate.gone()';
}


}




/// @nodoc
mixin _$CleanQueue {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CleanQueue);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'CleanQueue()';
}


}

/// @nodoc
class $CleanQueueCopyWith<$Res>  {
$CleanQueueCopyWith(CleanQueue _, $Res Function(CleanQueue) __);
}


/// Adds pattern-matching-related methods to [CleanQueue].
extension CleanQueuePatterns on CleanQueue {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( CleanQueue_Newest value)?  newest,TResult Function( CleanQueue_Oldest value)?  oldest,TResult Function( CleanQueue_Largest value)?  largest,TResult Function( CleanQueue_Month value)?  month,TResult Function( CleanQueue_ScreenCaptures value)?  screenCaptures,TResult Function( CleanQueue_LargeVideos value)?  largeVideos,TResult Function( CleanQueue_Identical value)?  identical,TResult Function( CleanQueue_ThisDay value)?  thisDay,TResult Function( CleanQueue_Album value)?  album,TResult Function( CleanQueue_SetAside value)?  setAside,TResult Function( CleanQueue_LookAlike value)?  lookAlike,TResult Function( CleanQueue_ScreenLookAlike value)?  screenLookAlike,TResult Function( CleanQueue_VideoLookAlike value)?  videoLookAlike,TResult Function( CleanQueue_SoftShots value)?  softShots,required TResult orElse(),}){
final _that = this;
switch (_that) {
case CleanQueue_Newest() when newest != null:
return newest(_that);case CleanQueue_Oldest() when oldest != null:
return oldest(_that);case CleanQueue_Largest() when largest != null:
return largest(_that);case CleanQueue_Month() when month != null:
return month(_that);case CleanQueue_ScreenCaptures() when screenCaptures != null:
return screenCaptures(_that);case CleanQueue_LargeVideos() when largeVideos != null:
return largeVideos(_that);case CleanQueue_Identical() when identical != null:
return identical(_that);case CleanQueue_ThisDay() when thisDay != null:
return thisDay(_that);case CleanQueue_Album() when album != null:
return album(_that);case CleanQueue_SetAside() when setAside != null:
return setAside(_that);case CleanQueue_LookAlike() when lookAlike != null:
return lookAlike(_that);case CleanQueue_ScreenLookAlike() when screenLookAlike != null:
return screenLookAlike(_that);case CleanQueue_VideoLookAlike() when videoLookAlike != null:
return videoLookAlike(_that);case CleanQueue_SoftShots() when softShots != null:
return softShots(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( CleanQueue_Newest value)  newest,required TResult Function( CleanQueue_Oldest value)  oldest,required TResult Function( CleanQueue_Largest value)  largest,required TResult Function( CleanQueue_Month value)  month,required TResult Function( CleanQueue_ScreenCaptures value)  screenCaptures,required TResult Function( CleanQueue_LargeVideos value)  largeVideos,required TResult Function( CleanQueue_Identical value)  identical,required TResult Function( CleanQueue_ThisDay value)  thisDay,required TResult Function( CleanQueue_Album value)  album,required TResult Function( CleanQueue_SetAside value)  setAside,required TResult Function( CleanQueue_LookAlike value)  lookAlike,required TResult Function( CleanQueue_ScreenLookAlike value)  screenLookAlike,required TResult Function( CleanQueue_VideoLookAlike value)  videoLookAlike,required TResult Function( CleanQueue_SoftShots value)  softShots,}){
final _that = this;
switch (_that) {
case CleanQueue_Newest():
return newest(_that);case CleanQueue_Oldest():
return oldest(_that);case CleanQueue_Largest():
return largest(_that);case CleanQueue_Month():
return month(_that);case CleanQueue_ScreenCaptures():
return screenCaptures(_that);case CleanQueue_LargeVideos():
return largeVideos(_that);case CleanQueue_Identical():
return identical(_that);case CleanQueue_ThisDay():
return thisDay(_that);case CleanQueue_Album():
return album(_that);case CleanQueue_SetAside():
return setAside(_that);case CleanQueue_LookAlike():
return lookAlike(_that);case CleanQueue_ScreenLookAlike():
return screenLookAlike(_that);case CleanQueue_VideoLookAlike():
return videoLookAlike(_that);case CleanQueue_SoftShots():
return softShots(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( CleanQueue_Newest value)?  newest,TResult? Function( CleanQueue_Oldest value)?  oldest,TResult? Function( CleanQueue_Largest value)?  largest,TResult? Function( CleanQueue_Month value)?  month,TResult? Function( CleanQueue_ScreenCaptures value)?  screenCaptures,TResult? Function( CleanQueue_LargeVideos value)?  largeVideos,TResult? Function( CleanQueue_Identical value)?  identical,TResult? Function( CleanQueue_ThisDay value)?  thisDay,TResult? Function( CleanQueue_Album value)?  album,TResult? Function( CleanQueue_SetAside value)?  setAside,TResult? Function( CleanQueue_LookAlike value)?  lookAlike,TResult? Function( CleanQueue_ScreenLookAlike value)?  screenLookAlike,TResult? Function( CleanQueue_VideoLookAlike value)?  videoLookAlike,TResult? Function( CleanQueue_SoftShots value)?  softShots,}){
final _that = this;
switch (_that) {
case CleanQueue_Newest() when newest != null:
return newest(_that);case CleanQueue_Oldest() when oldest != null:
return oldest(_that);case CleanQueue_Largest() when largest != null:
return largest(_that);case CleanQueue_Month() when month != null:
return month(_that);case CleanQueue_ScreenCaptures() when screenCaptures != null:
return screenCaptures(_that);case CleanQueue_LargeVideos() when largeVideos != null:
return largeVideos(_that);case CleanQueue_Identical() when identical != null:
return identical(_that);case CleanQueue_ThisDay() when thisDay != null:
return thisDay(_that);case CleanQueue_Album() when album != null:
return album(_that);case CleanQueue_SetAside() when setAside != null:
return setAside(_that);case CleanQueue_LookAlike() when lookAlike != null:
return lookAlike(_that);case CleanQueue_ScreenLookAlike() when screenLookAlike != null:
return screenLookAlike(_that);case CleanQueue_VideoLookAlike() when videoLookAlike != null:
return videoLookAlike(_that);case CleanQueue_SoftShots() when softShots != null:
return softShots(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  newest,TResult Function()?  oldest,TResult Function()?  largest,TResult Function( PlatformInt64 startMs,  PlatformInt64 endMs)?  month,TResult Function()?  screenCaptures,TResult Function()?  largeVideos,TResult Function()?  identical,TResult Function( int month,  int day,  int year,  int offsetMinutes)?  thisDay,TResult Function( String albumId)?  album,TResult Function()?  setAside,TResult Function()?  lookAlike,TResult Function()?  screenLookAlike,TResult Function()?  videoLookAlike,TResult Function()?  softShots,required TResult orElse(),}) {final _that = this;
switch (_that) {
case CleanQueue_Newest() when newest != null:
return newest();case CleanQueue_Oldest() when oldest != null:
return oldest();case CleanQueue_Largest() when largest != null:
return largest();case CleanQueue_Month() when month != null:
return month(_that.startMs,_that.endMs);case CleanQueue_ScreenCaptures() when screenCaptures != null:
return screenCaptures();case CleanQueue_LargeVideos() when largeVideos != null:
return largeVideos();case CleanQueue_Identical() when identical != null:
return identical();case CleanQueue_ThisDay() when thisDay != null:
return thisDay(_that.month,_that.day,_that.year,_that.offsetMinutes);case CleanQueue_Album() when album != null:
return album(_that.albumId);case CleanQueue_SetAside() when setAside != null:
return setAside();case CleanQueue_LookAlike() when lookAlike != null:
return lookAlike();case CleanQueue_ScreenLookAlike() when screenLookAlike != null:
return screenLookAlike();case CleanQueue_VideoLookAlike() when videoLookAlike != null:
return videoLookAlike();case CleanQueue_SoftShots() when softShots != null:
return softShots();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  newest,required TResult Function()  oldest,required TResult Function()  largest,required TResult Function( PlatformInt64 startMs,  PlatformInt64 endMs)  month,required TResult Function()  screenCaptures,required TResult Function()  largeVideos,required TResult Function()  identical,required TResult Function( int month,  int day,  int year,  int offsetMinutes)  thisDay,required TResult Function( String albumId)  album,required TResult Function()  setAside,required TResult Function()  lookAlike,required TResult Function()  screenLookAlike,required TResult Function()  videoLookAlike,required TResult Function()  softShots,}) {final _that = this;
switch (_that) {
case CleanQueue_Newest():
return newest();case CleanQueue_Oldest():
return oldest();case CleanQueue_Largest():
return largest();case CleanQueue_Month():
return month(_that.startMs,_that.endMs);case CleanQueue_ScreenCaptures():
return screenCaptures();case CleanQueue_LargeVideos():
return largeVideos();case CleanQueue_Identical():
return identical();case CleanQueue_ThisDay():
return thisDay(_that.month,_that.day,_that.year,_that.offsetMinutes);case CleanQueue_Album():
return album(_that.albumId);case CleanQueue_SetAside():
return setAside();case CleanQueue_LookAlike():
return lookAlike();case CleanQueue_ScreenLookAlike():
return screenLookAlike();case CleanQueue_VideoLookAlike():
return videoLookAlike();case CleanQueue_SoftShots():
return softShots();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  newest,TResult? Function()?  oldest,TResult? Function()?  largest,TResult? Function( PlatformInt64 startMs,  PlatformInt64 endMs)?  month,TResult? Function()?  screenCaptures,TResult? Function()?  largeVideos,TResult? Function()?  identical,TResult? Function( int month,  int day,  int year,  int offsetMinutes)?  thisDay,TResult? Function( String albumId)?  album,TResult? Function()?  setAside,TResult? Function()?  lookAlike,TResult? Function()?  screenLookAlike,TResult? Function()?  videoLookAlike,TResult? Function()?  softShots,}) {final _that = this;
switch (_that) {
case CleanQueue_Newest() when newest != null:
return newest();case CleanQueue_Oldest() when oldest != null:
return oldest();case CleanQueue_Largest() when largest != null:
return largest();case CleanQueue_Month() when month != null:
return month(_that.startMs,_that.endMs);case CleanQueue_ScreenCaptures() when screenCaptures != null:
return screenCaptures();case CleanQueue_LargeVideos() when largeVideos != null:
return largeVideos();case CleanQueue_Identical() when identical != null:
return identical();case CleanQueue_ThisDay() when thisDay != null:
return thisDay(_that.month,_that.day,_that.year,_that.offsetMinutes);case CleanQueue_Album() when album != null:
return album(_that.albumId);case CleanQueue_SetAside() when setAside != null:
return setAside();case CleanQueue_LookAlike() when lookAlike != null:
return lookAlike();case CleanQueue_ScreenLookAlike() when screenLookAlike != null:
return screenLookAlike();case CleanQueue_VideoLookAlike() when videoLookAlike != null:
return videoLookAlike();case CleanQueue_SoftShots() when softShots != null:
return softShots();case _:
  return null;

}
}

}

/// @nodoc


class CleanQueue_Newest extends CleanQueue {
  const CleanQueue_Newest(): super._();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CleanQueue_Newest);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'CleanQueue.newest()';
}


}




/// @nodoc


class CleanQueue_Oldest extends CleanQueue {
  const CleanQueue_Oldest(): super._();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CleanQueue_Oldest);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'CleanQueue.oldest()';
}


}




/// @nodoc


class CleanQueue_Largest extends CleanQueue {
  const CleanQueue_Largest(): super._();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CleanQueue_Largest);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'CleanQueue.largest()';
}


}




/// @nodoc


class CleanQueue_Month extends CleanQueue {
  const CleanQueue_Month({required this.startMs, required this.endMs}): super._();
  

 final  PlatformInt64 startMs;
 final  PlatformInt64 endMs;

/// Create a copy of CleanQueue
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CleanQueue_MonthCopyWith<CleanQueue_Month> get copyWith => _$CleanQueue_MonthCopyWithImpl<CleanQueue_Month>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CleanQueue_Month&&(identical(other.startMs, startMs) || other.startMs == startMs)&&(identical(other.endMs, endMs) || other.endMs == endMs));
}


@override
int get hashCode {
    return Object.hash(runtimeType,startMs,endMs);
}

@override
String toString() {
    return 'CleanQueue.month(startMs: $startMs, endMs: $endMs)';
}


}

/// @nodoc
abstract mixin class $CleanQueue_MonthCopyWith<$Res> implements $CleanQueueCopyWith<$Res> {
  factory $CleanQueue_MonthCopyWith(CleanQueue_Month value, $Res Function(CleanQueue_Month) _then) = _$CleanQueue_MonthCopyWithImpl;
@useResult
$Res call({
 PlatformInt64 startMs, PlatformInt64 endMs
});




}
/// @nodoc
class _$CleanQueue_MonthCopyWithImpl<$Res>
    implements $CleanQueue_MonthCopyWith<$Res> {
  _$CleanQueue_MonthCopyWithImpl(this._self, this._then);

  final CleanQueue_Month _self;
  final $Res Function(CleanQueue_Month) _then;

/// Create a copy of CleanQueue
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? startMs = null,Object? endMs = null,}) {
  return _then(CleanQueue_Month(
startMs: null == startMs ? _self.startMs : startMs // ignore: cast_nullable_to_non_nullable
as PlatformInt64,endMs: null == endMs ? _self.endMs : endMs // ignore: cast_nullable_to_non_nullable
as PlatformInt64,
  ));
}


}

/// @nodoc


class CleanQueue_ScreenCaptures extends CleanQueue {
  const CleanQueue_ScreenCaptures(): super._();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CleanQueue_ScreenCaptures);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'CleanQueue.screenCaptures()';
}


}




/// @nodoc


class CleanQueue_LargeVideos extends CleanQueue {
  const CleanQueue_LargeVideos(): super._();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CleanQueue_LargeVideos);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'CleanQueue.largeVideos()';
}


}




/// @nodoc


class CleanQueue_Identical extends CleanQueue {
  const CleanQueue_Identical(): super._();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CleanQueue_Identical);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'CleanQueue.identical()';
}


}




/// @nodoc


class CleanQueue_ThisDay extends CleanQueue {
  const CleanQueue_ThisDay({required this.month, required this.day, required this.year, required this.offsetMinutes}): super._();
  

 final  int month;
 final  int day;
 final  int year;
 final  int offsetMinutes;

/// Create a copy of CleanQueue
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CleanQueue_ThisDayCopyWith<CleanQueue_ThisDay> get copyWith => _$CleanQueue_ThisDayCopyWithImpl<CleanQueue_ThisDay>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CleanQueue_ThisDay&&(identical(other.month, month) || other.month == month)&&(identical(other.day, day) || other.day == day)&&(identical(other.year, year) || other.year == year)&&(identical(other.offsetMinutes, offsetMinutes) || other.offsetMinutes == offsetMinutes));
}


@override
int get hashCode {
    return Object.hash(runtimeType,month,day,year,offsetMinutes);
}

@override
String toString() {
    return 'CleanQueue.thisDay(month: $month, day: $day, year: $year, offsetMinutes: $offsetMinutes)';
}


}

/// @nodoc
abstract mixin class $CleanQueue_ThisDayCopyWith<$Res> implements $CleanQueueCopyWith<$Res> {
  factory $CleanQueue_ThisDayCopyWith(CleanQueue_ThisDay value, $Res Function(CleanQueue_ThisDay) _then) = _$CleanQueue_ThisDayCopyWithImpl;
@useResult
$Res call({
 int month, int day, int year, int offsetMinutes
});




}
/// @nodoc
class _$CleanQueue_ThisDayCopyWithImpl<$Res>
    implements $CleanQueue_ThisDayCopyWith<$Res> {
  _$CleanQueue_ThisDayCopyWithImpl(this._self, this._then);

  final CleanQueue_ThisDay _self;
  final $Res Function(CleanQueue_ThisDay) _then;

/// Create a copy of CleanQueue
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? month = null,Object? day = null,Object? year = null,Object? offsetMinutes = null,}) {
  return _then(CleanQueue_ThisDay(
month: null == month ? _self.month : month // ignore: cast_nullable_to_non_nullable
as int,day: null == day ? _self.day : day // ignore: cast_nullable_to_non_nullable
as int,year: null == year ? _self.year : year // ignore: cast_nullable_to_non_nullable
as int,offsetMinutes: null == offsetMinutes ? _self.offsetMinutes : offsetMinutes // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class CleanQueue_Album extends CleanQueue {
  const CleanQueue_Album({required this.albumId}): super._();
  

 final  String albumId;

/// Create a copy of CleanQueue
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CleanQueue_AlbumCopyWith<CleanQueue_Album> get copyWith => _$CleanQueue_AlbumCopyWithImpl<CleanQueue_Album>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CleanQueue_Album&&(identical(other.albumId, albumId) || other.albumId == albumId));
}


@override
int get hashCode {
    return Object.hash(runtimeType,albumId);
}

@override
String toString() {
    return 'CleanQueue.album(albumId: $albumId)';
}


}

/// @nodoc
abstract mixin class $CleanQueue_AlbumCopyWith<$Res> implements $CleanQueueCopyWith<$Res> {
  factory $CleanQueue_AlbumCopyWith(CleanQueue_Album value, $Res Function(CleanQueue_Album) _then) = _$CleanQueue_AlbumCopyWithImpl;
@useResult
$Res call({
 String albumId
});




}
/// @nodoc
class _$CleanQueue_AlbumCopyWithImpl<$Res>
    implements $CleanQueue_AlbumCopyWith<$Res> {
  _$CleanQueue_AlbumCopyWithImpl(this._self, this._then);

  final CleanQueue_Album _self;
  final $Res Function(CleanQueue_Album) _then;

/// Create a copy of CleanQueue
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? albumId = null,}) {
  return _then(CleanQueue_Album(
albumId: null == albumId ? _self.albumId : albumId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class CleanQueue_SetAside extends CleanQueue {
  const CleanQueue_SetAside(): super._();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CleanQueue_SetAside);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'CleanQueue.setAside()';
}


}




/// @nodoc


class CleanQueue_LookAlike extends CleanQueue {
  const CleanQueue_LookAlike(): super._();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CleanQueue_LookAlike);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'CleanQueue.lookAlike()';
}


}




/// @nodoc


class CleanQueue_ScreenLookAlike extends CleanQueue {
  const CleanQueue_ScreenLookAlike(): super._();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CleanQueue_ScreenLookAlike);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'CleanQueue.screenLookAlike()';
}


}




/// @nodoc


class CleanQueue_VideoLookAlike extends CleanQueue {
  const CleanQueue_VideoLookAlike(): super._();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CleanQueue_VideoLookAlike);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'CleanQueue.videoLookAlike()';
}


}




/// @nodoc


class CleanQueue_SoftShots extends CleanQueue {
  const CleanQueue_SoftShots(): super._();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CleanQueue_SoftShots);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'CleanQueue.softShots()';
}


}




// dart format on
