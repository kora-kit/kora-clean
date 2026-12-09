// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'review_snapshot.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$TraySummary {

 int get count; int get knownBytes; int get unknownSizeCount; int get unavailableCount; int get coveredFrames;
/// Create a copy of TraySummary
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TraySummaryCopyWith<TraySummary> get copyWith => _$TraySummaryCopyWithImpl<TraySummary>(this as TraySummary, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as TraySummary;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TraySummary&&(identical(other.count, _this.count) || other.count == _this.count)&&(identical(other.knownBytes, _this.knownBytes) || other.knownBytes == _this.knownBytes)&&(identical(other.unknownSizeCount, _this.unknownSizeCount) || other.unknownSizeCount == _this.unknownSizeCount)&&(identical(other.unavailableCount, _this.unavailableCount) || other.unavailableCount == _this.unavailableCount)&&(identical(other.coveredFrames, _this.coveredFrames) || other.coveredFrames == _this.coveredFrames));
}


@override
int get hashCode {
  final _this = this as TraySummary;
  return Object.hash(runtimeType,_this.count,_this.knownBytes,_this.unknownSizeCount,_this.unavailableCount,_this.coveredFrames);
}

@override
String toString() {
  final _this = this as TraySummary;
  return 'TraySummary(count: ${_this.count}, knownBytes: ${_this.knownBytes}, unknownSizeCount: ${_this.unknownSizeCount}, unavailableCount: ${_this.unavailableCount}, coveredFrames: ${_this.coveredFrames})';
}


}

/// @nodoc
abstract mixin class $TraySummaryCopyWith<$Res>  {
  factory $TraySummaryCopyWith(TraySummary value, $Res Function(TraySummary) _then) = _$TraySummaryCopyWithImpl;
@useResult
$Res call({
 int count, int knownBytes, int unknownSizeCount, int unavailableCount, int coveredFrames
});




}
/// @nodoc
class _$TraySummaryCopyWithImpl<$Res>
    implements $TraySummaryCopyWith<$Res> {
  _$TraySummaryCopyWithImpl(this._self, this._then);

  final TraySummary _self;
  final $Res Function(TraySummary) _then;

/// Create a copy of TraySummary
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? count = null,Object? knownBytes = null,Object? unknownSizeCount = null,Object? unavailableCount = null,Object? coveredFrames = null,}) {
  return _then(TraySummary(
count: null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,knownBytes: null == knownBytes ? _self.knownBytes : knownBytes // ignore: cast_nullable_to_non_nullable
as int,unknownSizeCount: null == unknownSizeCount ? _self.unknownSizeCount : unknownSizeCount // ignore: cast_nullable_to_non_nullable
as int,unavailableCount: null == unavailableCount ? _self.unavailableCount : unavailableCount // ignore: cast_nullable_to_non_nullable
as int,coveredFrames: null == coveredFrames ? _self.coveredFrames : coveredFrames // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [TraySummary].
extension TraySummaryPatterns on TraySummary {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TraySummary value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TraySummary() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TraySummary value)  $default,){
final _that = this;
switch (_that) {
case _TraySummary():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TraySummary value)?  $default,){
final _that = this;
switch (_that) {
case _TraySummary() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int count,  int knownBytes,  int unknownSizeCount,  int unavailableCount,  int coveredFrames)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TraySummary() when $default != null:
return $default(_that.count,_that.knownBytes,_that.unknownSizeCount,_that.unavailableCount,_that.coveredFrames);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int count,  int knownBytes,  int unknownSizeCount,  int unavailableCount,  int coveredFrames)  $default,) {final _that = this;
switch (_that) {
case _TraySummary():
return $default(_that.count,_that.knownBytes,_that.unknownSizeCount,_that.unavailableCount,_that.coveredFrames);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int count,  int knownBytes,  int unknownSizeCount,  int unavailableCount,  int coveredFrames)?  $default,) {final _that = this;
switch (_that) {
case _TraySummary() when $default != null:
return $default(_that.count,_that.knownBytes,_that.unknownSizeCount,_that.unavailableCount,_that.coveredFrames);case _:
  return null;

}
}

}

/// @nodoc


class _TraySummary implements TraySummary {
  const _TraySummary({this.count = 0, this.knownBytes = 0, this.unknownSizeCount = 0, this.unavailableCount = 0, this.coveredFrames = 0});
  

@override@JsonKey() final  int count;
@override@JsonKey() final  int knownBytes;
@override@JsonKey() final  int unknownSizeCount;
@override@JsonKey() final  int unavailableCount;
@override@JsonKey() final  int coveredFrames;

/// Create a copy of TraySummary
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TraySummaryCopyWith<_TraySummary> get copyWith => __$TraySummaryCopyWithImpl<_TraySummary>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TraySummary&&(identical(other.count, count) || other.count == count)&&(identical(other.knownBytes, knownBytes) || other.knownBytes == knownBytes)&&(identical(other.unknownSizeCount, unknownSizeCount) || other.unknownSizeCount == unknownSizeCount)&&(identical(other.unavailableCount, unavailableCount) || other.unavailableCount == unavailableCount)&&(identical(other.coveredFrames, coveredFrames) || other.coveredFrames == coveredFrames));
}


@override
int get hashCode {
    return Object.hash(runtimeType,count,knownBytes,unknownSizeCount,unavailableCount,coveredFrames);
}

@override
String toString() {
    return 'TraySummary(count: $count, knownBytes: $knownBytes, unknownSizeCount: $unknownSizeCount, unavailableCount: $unavailableCount, coveredFrames: $coveredFrames)';
}


}

/// @nodoc
abstract mixin class _$TraySummaryCopyWith<$Res> implements $TraySummaryCopyWith<$Res> {
  factory _$TraySummaryCopyWith(_TraySummary value, $Res Function(_TraySummary) _then) = __$TraySummaryCopyWithImpl;
@override @useResult
$Res call({
 int count, int knownBytes, int unknownSizeCount, int unavailableCount, int coveredFrames
});




}
/// @nodoc
class __$TraySummaryCopyWithImpl<$Res>
    implements _$TraySummaryCopyWith<$Res> {
  __$TraySummaryCopyWithImpl(this._self, this._then);

  final _TraySummary _self;
  final $Res Function(_TraySummary) _then;

/// Create a copy of TraySummary
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? count = null,Object? knownBytes = null,Object? unknownSizeCount = null,Object? unavailableCount = null,Object? coveredFrames = null,}) {
  return _then(_TraySummary(
count: null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,knownBytes: null == knownBytes ? _self.knownBytes : knownBytes // ignore: cast_nullable_to_non_nullable
as int,unknownSizeCount: null == unknownSizeCount ? _self.unknownSizeCount : unknownSizeCount // ignore: cast_nullable_to_non_nullable
as int,unavailableCount: null == unavailableCount ? _self.unavailableCount : unavailableCount // ignore: cast_nullable_to_non_nullable
as int,coveredFrames: null == coveredFrames ? _self.coveredFrames : coveredFrames // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
mixin _$ReviewSnapshot {

 String get sessionId; ReviewTarget get target; int get position; List<ReviewItem> get next; int get remaining; TraySummary get tray; bool get canUndo; String? get pendingBatchId;
/// Create a copy of ReviewSnapshot
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ReviewSnapshotCopyWith<ReviewSnapshot> get copyWith => _$ReviewSnapshotCopyWithImpl<ReviewSnapshot>(this as ReviewSnapshot, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ReviewSnapshot;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ReviewSnapshot&&(identical(other.sessionId, _this.sessionId) || other.sessionId == _this.sessionId)&&(identical(other.target, _this.target) || other.target == _this.target)&&(identical(other.position, _this.position) || other.position == _this.position)&&const DeepCollectionEquality().equals(other.next, _this.next)&&(identical(other.remaining, _this.remaining) || other.remaining == _this.remaining)&&(identical(other.tray, _this.tray) || other.tray == _this.tray)&&(identical(other.canUndo, _this.canUndo) || other.canUndo == _this.canUndo)&&(identical(other.pendingBatchId, _this.pendingBatchId) || other.pendingBatchId == _this.pendingBatchId));
}


@override
int get hashCode {
  final _this = this as ReviewSnapshot;
  return Object.hash(runtimeType,_this.sessionId,_this.target,_this.position,const DeepCollectionEquality().hash(_this.next),_this.remaining,_this.tray,_this.canUndo,_this.pendingBatchId);
}

@override
String toString() {
  final _this = this as ReviewSnapshot;
  return 'ReviewSnapshot(sessionId: ${_this.sessionId}, target: ${_this.target}, position: ${_this.position}, next: ${_this.next}, remaining: ${_this.remaining}, tray: ${_this.tray}, canUndo: ${_this.canUndo}, pendingBatchId: ${_this.pendingBatchId})';
}


}

/// @nodoc
abstract mixin class $ReviewSnapshotCopyWith<$Res>  {
  factory $ReviewSnapshotCopyWith(ReviewSnapshot value, $Res Function(ReviewSnapshot) _then) = _$ReviewSnapshotCopyWithImpl;
@useResult
$Res call({
 String sessionId, ReviewTarget target, int position, List<ReviewItem> next, int remaining, TraySummary tray, bool canUndo, String? pendingBatchId
});


$ReviewTargetCopyWith<$Res> get target;$TraySummaryCopyWith<$Res> get tray;

}
/// @nodoc
class _$ReviewSnapshotCopyWithImpl<$Res>
    implements $ReviewSnapshotCopyWith<$Res> {
  _$ReviewSnapshotCopyWithImpl(this._self, this._then);

  final ReviewSnapshot _self;
  final $Res Function(ReviewSnapshot) _then;

/// Create a copy of ReviewSnapshot
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? sessionId = null,Object? target = null,Object? position = null,Object? next = null,Object? remaining = null,Object? tray = null,Object? canUndo = null,Object? pendingBatchId = freezed,}) {
  return _then(ReviewSnapshot(
sessionId: null == sessionId ? _self.sessionId : sessionId // ignore: cast_nullable_to_non_nullable
as String,target: null == target ? _self.target : target // ignore: cast_nullable_to_non_nullable
as ReviewTarget,position: null == position ? _self.position : position // ignore: cast_nullable_to_non_nullable
as int,next: null == next ? _self.next : next // ignore: cast_nullable_to_non_nullable
as List<ReviewItem>,remaining: null == remaining ? _self.remaining : remaining // ignore: cast_nullable_to_non_nullable
as int,tray: null == tray ? _self.tray : tray // ignore: cast_nullable_to_non_nullable
as TraySummary,canUndo: null == canUndo ? _self.canUndo : canUndo // ignore: cast_nullable_to_non_nullable
as bool,pendingBatchId: freezed == pendingBatchId ? _self.pendingBatchId : pendingBatchId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of ReviewSnapshot
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ReviewTargetCopyWith<$Res> get target {
  
  return $ReviewTargetCopyWith<$Res>(_self.target, (value) {
    return _then(_self.copyWith(target: value));
  });
}/// Create a copy of ReviewSnapshot
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TraySummaryCopyWith<$Res> get tray {
  
  return $TraySummaryCopyWith<$Res>(_self.tray, (value) {
    return _then(_self.copyWith(tray: value));
  });
}
}


/// Adds pattern-matching-related methods to [ReviewSnapshot].
extension ReviewSnapshotPatterns on ReviewSnapshot {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ReviewSnapshot value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ReviewSnapshot() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ReviewSnapshot value)  $default,){
final _that = this;
switch (_that) {
case _ReviewSnapshot():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ReviewSnapshot value)?  $default,){
final _that = this;
switch (_that) {
case _ReviewSnapshot() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String sessionId,  ReviewTarget target,  int position,  List<ReviewItem> next,  int remaining,  TraySummary tray,  bool canUndo,  String? pendingBatchId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ReviewSnapshot() when $default != null:
return $default(_that.sessionId,_that.target,_that.position,_that.next,_that.remaining,_that.tray,_that.canUndo,_that.pendingBatchId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String sessionId,  ReviewTarget target,  int position,  List<ReviewItem> next,  int remaining,  TraySummary tray,  bool canUndo,  String? pendingBatchId)  $default,) {final _that = this;
switch (_that) {
case _ReviewSnapshot():
return $default(_that.sessionId,_that.target,_that.position,_that.next,_that.remaining,_that.tray,_that.canUndo,_that.pendingBatchId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String sessionId,  ReviewTarget target,  int position,  List<ReviewItem> next,  int remaining,  TraySummary tray,  bool canUndo,  String? pendingBatchId)?  $default,) {final _that = this;
switch (_that) {
case _ReviewSnapshot() when $default != null:
return $default(_that.sessionId,_that.target,_that.position,_that.next,_that.remaining,_that.tray,_that.canUndo,_that.pendingBatchId);case _:
  return null;

}
}

}

/// @nodoc


class _ReviewSnapshot implements ReviewSnapshot {
  const _ReviewSnapshot({required this.sessionId, required this.target, required this.position, required  List<ReviewItem> next, required this.remaining, required this.tray, required this.canUndo, this.pendingBatchId}): _next = next;
  

@override final  String sessionId;
@override final  ReviewTarget target;
@override final  int position;
 final  List<ReviewItem> _next;
@override List<ReviewItem> get next {
  if (_next is EqualUnmodifiableListView) return _next;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_next);
}

@override final  int remaining;
@override final  TraySummary tray;
@override final  bool canUndo;
@override final  String? pendingBatchId;

/// Create a copy of ReviewSnapshot
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ReviewSnapshotCopyWith<_ReviewSnapshot> get copyWith => __$ReviewSnapshotCopyWithImpl<_ReviewSnapshot>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ReviewSnapshot&&(identical(other.sessionId, sessionId) || other.sessionId == sessionId)&&(identical(other.target, target) || other.target == target)&&(identical(other.position, position) || other.position == position)&&const DeepCollectionEquality().equals(other.next, _next)&&(identical(other.remaining, remaining) || other.remaining == remaining)&&(identical(other.tray, tray) || other.tray == tray)&&(identical(other.canUndo, canUndo) || other.canUndo == canUndo)&&(identical(other.pendingBatchId, pendingBatchId) || other.pendingBatchId == pendingBatchId));
}


@override
int get hashCode {
    return Object.hash(runtimeType,sessionId,target,position,const DeepCollectionEquality().hash(_next),remaining,tray,canUndo,pendingBatchId);
}

@override
String toString() {
    return 'ReviewSnapshot(sessionId: $sessionId, target: $target, position: $position, next: $next, remaining: $remaining, tray: $tray, canUndo: $canUndo, pendingBatchId: $pendingBatchId)';
}


}

/// @nodoc
abstract mixin class _$ReviewSnapshotCopyWith<$Res> implements $ReviewSnapshotCopyWith<$Res> {
  factory _$ReviewSnapshotCopyWith(_ReviewSnapshot value, $Res Function(_ReviewSnapshot) _then) = __$ReviewSnapshotCopyWithImpl;
@override @useResult
$Res call({
 String sessionId, ReviewTarget target, int position, List<ReviewItem> next, int remaining, TraySummary tray, bool canUndo, String? pendingBatchId
});


@override $ReviewTargetCopyWith<$Res> get target;@override $TraySummaryCopyWith<$Res> get tray;

}
/// @nodoc
class __$ReviewSnapshotCopyWithImpl<$Res>
    implements _$ReviewSnapshotCopyWith<$Res> {
  __$ReviewSnapshotCopyWithImpl(this._self, this._then);

  final _ReviewSnapshot _self;
  final $Res Function(_ReviewSnapshot) _then;

/// Create a copy of ReviewSnapshot
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? sessionId = null,Object? target = null,Object? position = null,Object? next = null,Object? remaining = null,Object? tray = null,Object? canUndo = null,Object? pendingBatchId = freezed,}) {
  return _then(_ReviewSnapshot(
sessionId: null == sessionId ? _self.sessionId : sessionId // ignore: cast_nullable_to_non_nullable
as String,target: null == target ? _self.target : target // ignore: cast_nullable_to_non_nullable
as ReviewTarget,position: null == position ? _self.position : position // ignore: cast_nullable_to_non_nullable
as int,next: null == next ? _self._next : next // ignore: cast_nullable_to_non_nullable
as List<ReviewItem>,remaining: null == remaining ? _self.remaining : remaining // ignore: cast_nullable_to_non_nullable
as int,tray: null == tray ? _self.tray : tray // ignore: cast_nullable_to_non_nullable
as TraySummary,canUndo: null == canUndo ? _self.canUndo : canUndo // ignore: cast_nullable_to_non_nullable
as bool,pendingBatchId: freezed == pendingBatchId ? _self.pendingBatchId : pendingBatchId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of ReviewSnapshot
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ReviewTargetCopyWith<$Res> get target {
  
  return $ReviewTargetCopyWith<$Res>(_self.target, (value) {
    return _then(_self.copyWith(target: value));
  });
}/// Create a copy of ReviewSnapshot
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TraySummaryCopyWith<$Res> get tray {
  
  return $TraySummaryCopyWith<$Res>(_self.tray, (value) {
    return _then(_self.copyWith(tray: value));
  });
}
}

/// @nodoc
mixin _$UndoResult {

 ReviewItem get item; Decision get restored; ReviewSnapshot get snapshot; int get reversed;
/// Create a copy of UndoResult
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UndoResultCopyWith<UndoResult> get copyWith => _$UndoResultCopyWithImpl<UndoResult>(this as UndoResult, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as UndoResult;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UndoResult&&(identical(other.item, _this.item) || other.item == _this.item)&&(identical(other.restored, _this.restored) || other.restored == _this.restored)&&(identical(other.snapshot, _this.snapshot) || other.snapshot == _this.snapshot)&&(identical(other.reversed, _this.reversed) || other.reversed == _this.reversed));
}


@override
int get hashCode {
  final _this = this as UndoResult;
  return Object.hash(runtimeType,_this.item,_this.restored,_this.snapshot,_this.reversed);
}

@override
String toString() {
  final _this = this as UndoResult;
  return 'UndoResult(item: ${_this.item}, restored: ${_this.restored}, snapshot: ${_this.snapshot}, reversed: ${_this.reversed})';
}


}

/// @nodoc
abstract mixin class $UndoResultCopyWith<$Res>  {
  factory $UndoResultCopyWith(UndoResult value, $Res Function(UndoResult) _then) = _$UndoResultCopyWithImpl;
@useResult
$Res call({
 ReviewItem item, Decision restored, ReviewSnapshot snapshot, int reversed
});


$ReviewItemCopyWith<$Res> get item;$ReviewSnapshotCopyWith<$Res> get snapshot;

}
/// @nodoc
class _$UndoResultCopyWithImpl<$Res>
    implements $UndoResultCopyWith<$Res> {
  _$UndoResultCopyWithImpl(this._self, this._then);

  final UndoResult _self;
  final $Res Function(UndoResult) _then;

/// Create a copy of UndoResult
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? item = null,Object? restored = null,Object? snapshot = null,Object? reversed = null,}) {
  return _then(UndoResult(
item: null == item ? _self.item : item // ignore: cast_nullable_to_non_nullable
as ReviewItem,restored: null == restored ? _self.restored : restored // ignore: cast_nullable_to_non_nullable
as Decision,snapshot: null == snapshot ? _self.snapshot : snapshot // ignore: cast_nullable_to_non_nullable
as ReviewSnapshot,reversed: null == reversed ? _self.reversed : reversed // ignore: cast_nullable_to_non_nullable
as int,
  ));
}
/// Create a copy of UndoResult
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ReviewItemCopyWith<$Res> get item {
  
  return $ReviewItemCopyWith<$Res>(_self.item, (value) {
    return _then(_self.copyWith(item: value));
  });
}/// Create a copy of UndoResult
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ReviewSnapshotCopyWith<$Res> get snapshot {
  
  return $ReviewSnapshotCopyWith<$Res>(_self.snapshot, (value) {
    return _then(_self.copyWith(snapshot: value));
  });
}
}


/// Adds pattern-matching-related methods to [UndoResult].
extension UndoResultPatterns on UndoResult {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UndoResult value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UndoResult() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UndoResult value)  $default,){
final _that = this;
switch (_that) {
case _UndoResult():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UndoResult value)?  $default,){
final _that = this;
switch (_that) {
case _UndoResult() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( ReviewItem item,  Decision restored,  ReviewSnapshot snapshot,  int reversed)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UndoResult() when $default != null:
return $default(_that.item,_that.restored,_that.snapshot,_that.reversed);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( ReviewItem item,  Decision restored,  ReviewSnapshot snapshot,  int reversed)  $default,) {final _that = this;
switch (_that) {
case _UndoResult():
return $default(_that.item,_that.restored,_that.snapshot,_that.reversed);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( ReviewItem item,  Decision restored,  ReviewSnapshot snapshot,  int reversed)?  $default,) {final _that = this;
switch (_that) {
case _UndoResult() when $default != null:
return $default(_that.item,_that.restored,_that.snapshot,_that.reversed);case _:
  return null;

}
}

}

/// @nodoc


class _UndoResult implements UndoResult {
  const _UndoResult({required this.item, required this.restored, required this.snapshot, this.reversed = 1});
  

@override final  ReviewItem item;
@override final  Decision restored;
@override final  ReviewSnapshot snapshot;
@override@JsonKey() final  int reversed;

/// Create a copy of UndoResult
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UndoResultCopyWith<_UndoResult> get copyWith => __$UndoResultCopyWithImpl<_UndoResult>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _UndoResult&&(identical(other.item, item) || other.item == item)&&(identical(other.restored, restored) || other.restored == restored)&&(identical(other.snapshot, snapshot) || other.snapshot == snapshot)&&(identical(other.reversed, reversed) || other.reversed == reversed));
}


@override
int get hashCode {
    return Object.hash(runtimeType,item,restored,snapshot,reversed);
}

@override
String toString() {
    return 'UndoResult(item: $item, restored: $restored, snapshot: $snapshot, reversed: $reversed)';
}


}

/// @nodoc
abstract mixin class _$UndoResultCopyWith<$Res> implements $UndoResultCopyWith<$Res> {
  factory _$UndoResultCopyWith(_UndoResult value, $Res Function(_UndoResult) _then) = __$UndoResultCopyWithImpl;
@override @useResult
$Res call({
 ReviewItem item, Decision restored, ReviewSnapshot snapshot, int reversed
});


@override $ReviewItemCopyWith<$Res> get item;@override $ReviewSnapshotCopyWith<$Res> get snapshot;

}
/// @nodoc
class __$UndoResultCopyWithImpl<$Res>
    implements _$UndoResultCopyWith<$Res> {
  __$UndoResultCopyWithImpl(this._self, this._then);

  final _UndoResult _self;
  final $Res Function(_UndoResult) _then;

/// Create a copy of UndoResult
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? item = null,Object? restored = null,Object? snapshot = null,Object? reversed = null,}) {
  return _then(_UndoResult(
item: null == item ? _self.item : item // ignore: cast_nullable_to_non_nullable
as ReviewItem,restored: null == restored ? _self.restored : restored // ignore: cast_nullable_to_non_nullable
as Decision,snapshot: null == snapshot ? _self.snapshot : snapshot // ignore: cast_nullable_to_non_nullable
as ReviewSnapshot,reversed: null == reversed ? _self.reversed : reversed // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

/// Create a copy of UndoResult
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ReviewItemCopyWith<$Res> get item {
  
  return $ReviewItemCopyWith<$Res>(_self.item, (value) {
    return _then(_self.copyWith(item: value));
  });
}/// Create a copy of UndoResult
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ReviewSnapshotCopyWith<$Res> get snapshot {
  
  return $ReviewSnapshotCopyWith<$Res>(_self.snapshot, (value) {
    return _then(_self.copyWith(snapshot: value));
  });
}
}

/// @nodoc
mixin _$BulkResult {

 ReviewSnapshot get snapshot; int get droppedUnavailable;
/// Create a copy of BulkResult
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BulkResultCopyWith<BulkResult> get copyWith => _$BulkResultCopyWithImpl<BulkResult>(this as BulkResult, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as BulkResult;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BulkResult&&(identical(other.snapshot, _this.snapshot) || other.snapshot == _this.snapshot)&&(identical(other.droppedUnavailable, _this.droppedUnavailable) || other.droppedUnavailable == _this.droppedUnavailable));
}


@override
int get hashCode {
  final _this = this as BulkResult;
  return Object.hash(runtimeType,_this.snapshot,_this.droppedUnavailable);
}

@override
String toString() {
  final _this = this as BulkResult;
  return 'BulkResult(snapshot: ${_this.snapshot}, droppedUnavailable: ${_this.droppedUnavailable})';
}


}

/// @nodoc
abstract mixin class $BulkResultCopyWith<$Res>  {
  factory $BulkResultCopyWith(BulkResult value, $Res Function(BulkResult) _then) = _$BulkResultCopyWithImpl;
@useResult
$Res call({
 ReviewSnapshot snapshot, int droppedUnavailable
});


$ReviewSnapshotCopyWith<$Res> get snapshot;

}
/// @nodoc
class _$BulkResultCopyWithImpl<$Res>
    implements $BulkResultCopyWith<$Res> {
  _$BulkResultCopyWithImpl(this._self, this._then);

  final BulkResult _self;
  final $Res Function(BulkResult) _then;

/// Create a copy of BulkResult
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? snapshot = null,Object? droppedUnavailable = null,}) {
  return _then(BulkResult(
snapshot: null == snapshot ? _self.snapshot : snapshot // ignore: cast_nullable_to_non_nullable
as ReviewSnapshot,droppedUnavailable: null == droppedUnavailable ? _self.droppedUnavailable : droppedUnavailable // ignore: cast_nullable_to_non_nullable
as int,
  ));
}
/// Create a copy of BulkResult
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ReviewSnapshotCopyWith<$Res> get snapshot {
  
  return $ReviewSnapshotCopyWith<$Res>(_self.snapshot, (value) {
    return _then(_self.copyWith(snapshot: value));
  });
}
}


/// Adds pattern-matching-related methods to [BulkResult].
extension BulkResultPatterns on BulkResult {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BulkResult value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BulkResult() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BulkResult value)  $default,){
final _that = this;
switch (_that) {
case _BulkResult():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BulkResult value)?  $default,){
final _that = this;
switch (_that) {
case _BulkResult() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( ReviewSnapshot snapshot,  int droppedUnavailable)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BulkResult() when $default != null:
return $default(_that.snapshot,_that.droppedUnavailable);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( ReviewSnapshot snapshot,  int droppedUnavailable)  $default,) {final _that = this;
switch (_that) {
case _BulkResult():
return $default(_that.snapshot,_that.droppedUnavailable);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( ReviewSnapshot snapshot,  int droppedUnavailable)?  $default,) {final _that = this;
switch (_that) {
case _BulkResult() when $default != null:
return $default(_that.snapshot,_that.droppedUnavailable);case _:
  return null;

}
}

}

/// @nodoc


class _BulkResult implements BulkResult {
  const _BulkResult({required this.snapshot, this.droppedUnavailable = 0});
  

@override final  ReviewSnapshot snapshot;
@override@JsonKey() final  int droppedUnavailable;

/// Create a copy of BulkResult
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BulkResultCopyWith<_BulkResult> get copyWith => __$BulkResultCopyWithImpl<_BulkResult>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BulkResult&&(identical(other.snapshot, snapshot) || other.snapshot == snapshot)&&(identical(other.droppedUnavailable, droppedUnavailable) || other.droppedUnavailable == droppedUnavailable));
}


@override
int get hashCode {
    return Object.hash(runtimeType,snapshot,droppedUnavailable);
}

@override
String toString() {
    return 'BulkResult(snapshot: $snapshot, droppedUnavailable: $droppedUnavailable)';
}


}

/// @nodoc
abstract mixin class _$BulkResultCopyWith<$Res> implements $BulkResultCopyWith<$Res> {
  factory _$BulkResultCopyWith(_BulkResult value, $Res Function(_BulkResult) _then) = __$BulkResultCopyWithImpl;
@override @useResult
$Res call({
 ReviewSnapshot snapshot, int droppedUnavailable
});


@override $ReviewSnapshotCopyWith<$Res> get snapshot;

}
/// @nodoc
class __$BulkResultCopyWithImpl<$Res>
    implements _$BulkResultCopyWith<$Res> {
  __$BulkResultCopyWithImpl(this._self, this._then);

  final _BulkResult _self;
  final $Res Function(_BulkResult) _then;

/// Create a copy of BulkResult
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? snapshot = null,Object? droppedUnavailable = null,}) {
  return _then(_BulkResult(
snapshot: null == snapshot ? _self.snapshot : snapshot // ignore: cast_nullable_to_non_nullable
as ReviewSnapshot,droppedUnavailable: null == droppedUnavailable ? _self.droppedUnavailable : droppedUnavailable // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

/// Create a copy of BulkResult
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ReviewSnapshotCopyWith<$Res> get snapshot {
  
  return $ReviewSnapshotCopyWith<$Res>(_self.snapshot, (value) {
    return _then(_self.copyWith(snapshot: value));
  });
}
}

/// @nodoc
mixin _$MonthCount {

 int get year; int get month; int get left;
/// Create a copy of MonthCount
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MonthCountCopyWith<MonthCount> get copyWith => _$MonthCountCopyWithImpl<MonthCount>(this as MonthCount, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as MonthCount;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MonthCount&&(identical(other.year, _this.year) || other.year == _this.year)&&(identical(other.month, _this.month) || other.month == _this.month)&&(identical(other.left, _this.left) || other.left == _this.left));
}


@override
int get hashCode {
  final _this = this as MonthCount;
  return Object.hash(runtimeType,_this.year,_this.month,_this.left);
}

@override
String toString() {
  final _this = this as MonthCount;
  return 'MonthCount(year: ${_this.year}, month: ${_this.month}, left: ${_this.left})';
}


}

/// @nodoc
abstract mixin class $MonthCountCopyWith<$Res>  {
  factory $MonthCountCopyWith(MonthCount value, $Res Function(MonthCount) _then) = _$MonthCountCopyWithImpl;
@useResult
$Res call({
 int year, int month, int left
});




}
/// @nodoc
class _$MonthCountCopyWithImpl<$Res>
    implements $MonthCountCopyWith<$Res> {
  _$MonthCountCopyWithImpl(this._self, this._then);

  final MonthCount _self;
  final $Res Function(MonthCount) _then;

/// Create a copy of MonthCount
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? year = null,Object? month = null,Object? left = null,}) {
  return _then(MonthCount(
year: null == year ? _self.year : year // ignore: cast_nullable_to_non_nullable
as int,month: null == month ? _self.month : month // ignore: cast_nullable_to_non_nullable
as int,left: null == left ? _self.left : left // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [MonthCount].
extension MonthCountPatterns on MonthCount {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MonthCount value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MonthCount() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MonthCount value)  $default,){
final _that = this;
switch (_that) {
case _MonthCount():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MonthCount value)?  $default,){
final _that = this;
switch (_that) {
case _MonthCount() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int year,  int month,  int left)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MonthCount() when $default != null:
return $default(_that.year,_that.month,_that.left);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int year,  int month,  int left)  $default,) {final _that = this;
switch (_that) {
case _MonthCount():
return $default(_that.year,_that.month,_that.left);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int year,  int month,  int left)?  $default,) {final _that = this;
switch (_that) {
case _MonthCount() when $default != null:
return $default(_that.year,_that.month,_that.left);case _:
  return null;

}
}

}

/// @nodoc


class _MonthCount implements MonthCount {
  const _MonthCount({required this.year, required this.month, required this.left});
  

@override final  int year;
@override final  int month;
@override final  int left;

/// Create a copy of MonthCount
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MonthCountCopyWith<_MonthCount> get copyWith => __$MonthCountCopyWithImpl<_MonthCount>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MonthCount&&(identical(other.year, year) || other.year == year)&&(identical(other.month, month) || other.month == month)&&(identical(other.left, left) || other.left == left));
}


@override
int get hashCode {
    return Object.hash(runtimeType,year,month,left);
}

@override
String toString() {
    return 'MonthCount(year: $year, month: $month, left: $left)';
}


}

/// @nodoc
abstract mixin class _$MonthCountCopyWith<$Res> implements $MonthCountCopyWith<$Res> {
  factory _$MonthCountCopyWith(_MonthCount value, $Res Function(_MonthCount) _then) = __$MonthCountCopyWithImpl;
@override @useResult
$Res call({
 int year, int month, int left
});




}
/// @nodoc
class __$MonthCountCopyWithImpl<$Res>
    implements _$MonthCountCopyWith<$Res> {
  __$MonthCountCopyWithImpl(this._self, this._then);

  final _MonthCount _self;
  final $Res Function(_MonthCount) _then;

/// Create a copy of MonthCount
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? year = null,Object? month = null,Object? left = null,}) {
  return _then(_MonthCount(
year: null == year ? _self.year : year // ignore: cast_nullable_to_non_nullable
as int,month: null == month ? _self.month : month // ignore: cast_nullable_to_non_nullable
as int,left: null == left ? _self.left : left // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
mixin _$ProtectResult {

 int get changed; int get leftTray;
/// Create a copy of ProtectResult
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProtectResultCopyWith<ProtectResult> get copyWith => _$ProtectResultCopyWithImpl<ProtectResult>(this as ProtectResult, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ProtectResult;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProtectResult&&(identical(other.changed, _this.changed) || other.changed == _this.changed)&&(identical(other.leftTray, _this.leftTray) || other.leftTray == _this.leftTray));
}


@override
int get hashCode {
  final _this = this as ProtectResult;
  return Object.hash(runtimeType,_this.changed,_this.leftTray);
}

@override
String toString() {
  final _this = this as ProtectResult;
  return 'ProtectResult(changed: ${_this.changed}, leftTray: ${_this.leftTray})';
}


}

/// @nodoc
abstract mixin class $ProtectResultCopyWith<$Res>  {
  factory $ProtectResultCopyWith(ProtectResult value, $Res Function(ProtectResult) _then) = _$ProtectResultCopyWithImpl;
@useResult
$Res call({
 int changed, int leftTray
});




}
/// @nodoc
class _$ProtectResultCopyWithImpl<$Res>
    implements $ProtectResultCopyWith<$Res> {
  _$ProtectResultCopyWithImpl(this._self, this._then);

  final ProtectResult _self;
  final $Res Function(ProtectResult) _then;

/// Create a copy of ProtectResult
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? changed = null,Object? leftTray = null,}) {
  return _then(ProtectResult(
changed: null == changed ? _self.changed : changed // ignore: cast_nullable_to_non_nullable
as int,leftTray: null == leftTray ? _self.leftTray : leftTray // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [ProtectResult].
extension ProtectResultPatterns on ProtectResult {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ProtectResult value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ProtectResult() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ProtectResult value)  $default,){
final _that = this;
switch (_that) {
case _ProtectResult():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ProtectResult value)?  $default,){
final _that = this;
switch (_that) {
case _ProtectResult() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int changed,  int leftTray)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ProtectResult() when $default != null:
return $default(_that.changed,_that.leftTray);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int changed,  int leftTray)  $default,) {final _that = this;
switch (_that) {
case _ProtectResult():
return $default(_that.changed,_that.leftTray);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int changed,  int leftTray)?  $default,) {final _that = this;
switch (_that) {
case _ProtectResult() when $default != null:
return $default(_that.changed,_that.leftTray);case _:
  return null;

}
}

}

/// @nodoc


class _ProtectResult implements ProtectResult {
  const _ProtectResult({required this.changed, required this.leftTray});
  

@override final  int changed;
@override final  int leftTray;

/// Create a copy of ProtectResult
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProtectResultCopyWith<_ProtectResult> get copyWith => __$ProtectResultCopyWithImpl<_ProtectResult>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProtectResult&&(identical(other.changed, changed) || other.changed == changed)&&(identical(other.leftTray, leftTray) || other.leftTray == leftTray));
}


@override
int get hashCode {
    return Object.hash(runtimeType,changed,leftTray);
}

@override
String toString() {
    return 'ProtectResult(changed: $changed, leftTray: $leftTray)';
}


}

/// @nodoc
abstract mixin class _$ProtectResultCopyWith<$Res> implements $ProtectResultCopyWith<$Res> {
  factory _$ProtectResultCopyWith(_ProtectResult value, $Res Function(_ProtectResult) _then) = __$ProtectResultCopyWithImpl;
@override @useResult
$Res call({
 int changed, int leftTray
});




}
/// @nodoc
class __$ProtectResultCopyWithImpl<$Res>
    implements _$ProtectResultCopyWith<$Res> {
  __$ProtectResultCopyWithImpl(this._self, this._then);

  final _ProtectResult _self;
  final $Res Function(_ProtectResult) _then;

/// Create a copy of ProtectResult
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? changed = null,Object? leftTray = null,}) {
  return _then(_ProtectResult(
changed: null == changed ? _self.changed : changed // ignore: cast_nullable_to_non_nullable
as int,leftTray: null == leftTray ? _self.leftTray : leftTray // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
