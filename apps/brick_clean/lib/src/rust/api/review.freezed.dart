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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( CleanQueue_Newest value)?  newest,TResult Function( CleanQueue_Oldest value)?  oldest,TResult Function( CleanQueue_Largest value)?  largest,TResult Function( CleanQueue_Month value)?  month,TResult Function( CleanQueue_ScreenCaptures value)?  screenCaptures,TResult Function( CleanQueue_LargeVideos value)?  largeVideos,TResult Function( CleanQueue_Identical value)?  identical,required TResult orElse(),}){
final _that = this;
switch (_that) {
case CleanQueue_Newest() when newest != null:
return newest(_that);case CleanQueue_Oldest() when oldest != null:
return oldest(_that);case CleanQueue_Largest() when largest != null:
return largest(_that);case CleanQueue_Month() when month != null:
return month(_that);case CleanQueue_ScreenCaptures() when screenCaptures != null:
return screenCaptures(_that);case CleanQueue_LargeVideos() when largeVideos != null:
return largeVideos(_that);case CleanQueue_Identical() when identical != null:
return identical(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( CleanQueue_Newest value)  newest,required TResult Function( CleanQueue_Oldest value)  oldest,required TResult Function( CleanQueue_Largest value)  largest,required TResult Function( CleanQueue_Month value)  month,required TResult Function( CleanQueue_ScreenCaptures value)  screenCaptures,required TResult Function( CleanQueue_LargeVideos value)  largeVideos,required TResult Function( CleanQueue_Identical value)  identical,}){
final _that = this;
switch (_that) {
case CleanQueue_Newest():
return newest(_that);case CleanQueue_Oldest():
return oldest(_that);case CleanQueue_Largest():
return largest(_that);case CleanQueue_Month():
return month(_that);case CleanQueue_ScreenCaptures():
return screenCaptures(_that);case CleanQueue_LargeVideos():
return largeVideos(_that);case CleanQueue_Identical():
return identical(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( CleanQueue_Newest value)?  newest,TResult? Function( CleanQueue_Oldest value)?  oldest,TResult? Function( CleanQueue_Largest value)?  largest,TResult? Function( CleanQueue_Month value)?  month,TResult? Function( CleanQueue_ScreenCaptures value)?  screenCaptures,TResult? Function( CleanQueue_LargeVideos value)?  largeVideos,TResult? Function( CleanQueue_Identical value)?  identical,}){
final _that = this;
switch (_that) {
case CleanQueue_Newest() when newest != null:
return newest(_that);case CleanQueue_Oldest() when oldest != null:
return oldest(_that);case CleanQueue_Largest() when largest != null:
return largest(_that);case CleanQueue_Month() when month != null:
return month(_that);case CleanQueue_ScreenCaptures() when screenCaptures != null:
return screenCaptures(_that);case CleanQueue_LargeVideos() when largeVideos != null:
return largeVideos(_that);case CleanQueue_Identical() when identical != null:
return identical(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  newest,TResult Function()?  oldest,TResult Function()?  largest,TResult Function( PlatformInt64 startMs,  PlatformInt64 endMs)?  month,TResult Function()?  screenCaptures,TResult Function()?  largeVideos,TResult Function()?  identical,required TResult orElse(),}) {final _that = this;
switch (_that) {
case CleanQueue_Newest() when newest != null:
return newest();case CleanQueue_Oldest() when oldest != null:
return oldest();case CleanQueue_Largest() when largest != null:
return largest();case CleanQueue_Month() when month != null:
return month(_that.startMs,_that.endMs);case CleanQueue_ScreenCaptures() when screenCaptures != null:
return screenCaptures();case CleanQueue_LargeVideos() when largeVideos != null:
return largeVideos();case CleanQueue_Identical() when identical != null:
return identical();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  newest,required TResult Function()  oldest,required TResult Function()  largest,required TResult Function( PlatformInt64 startMs,  PlatformInt64 endMs)  month,required TResult Function()  screenCaptures,required TResult Function()  largeVideos,required TResult Function()  identical,}) {final _that = this;
switch (_that) {
case CleanQueue_Newest():
return newest();case CleanQueue_Oldest():
return oldest();case CleanQueue_Largest():
return largest();case CleanQueue_Month():
return month(_that.startMs,_that.endMs);case CleanQueue_ScreenCaptures():
return screenCaptures();case CleanQueue_LargeVideos():
return largeVideos();case CleanQueue_Identical():
return identical();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  newest,TResult? Function()?  oldest,TResult? Function()?  largest,TResult? Function( PlatformInt64 startMs,  PlatformInt64 endMs)?  month,TResult? Function()?  screenCaptures,TResult? Function()?  largeVideos,TResult? Function()?  identical,}) {final _that = this;
switch (_that) {
case CleanQueue_Newest() when newest != null:
return newest();case CleanQueue_Oldest() when oldest != null:
return oldest();case CleanQueue_Largest() when largest != null:
return largest();case CleanQueue_Month() when month != null:
return month(_that.startMs,_that.endMs);case CleanQueue_ScreenCaptures() when screenCaptures != null:
return screenCaptures();case CleanQueue_LargeVideos() when largeVideos != null:
return largeVideos();case CleanQueue_Identical() when identical != null:
return identical();case _:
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




// dart format on
