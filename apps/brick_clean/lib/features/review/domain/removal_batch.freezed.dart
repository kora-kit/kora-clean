// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'removal_batch.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$PreparedBatch {

 String get batchId; List<String> get platformIds; int get knownBytes; int get unknownSizeCount; int get requests; int get leftCount; int get leftKnownBytes;
/// Create a copy of PreparedBatch
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PreparedBatchCopyWith<PreparedBatch> get copyWith => _$PreparedBatchCopyWithImpl<PreparedBatch>(this as PreparedBatch, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as PreparedBatch;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PreparedBatch&&(identical(other.batchId, _this.batchId) || other.batchId == _this.batchId)&&const DeepCollectionEquality().equals(other.platformIds, _this.platformIds)&&(identical(other.knownBytes, _this.knownBytes) || other.knownBytes == _this.knownBytes)&&(identical(other.unknownSizeCount, _this.unknownSizeCount) || other.unknownSizeCount == _this.unknownSizeCount)&&(identical(other.requests, _this.requests) || other.requests == _this.requests)&&(identical(other.leftCount, _this.leftCount) || other.leftCount == _this.leftCount)&&(identical(other.leftKnownBytes, _this.leftKnownBytes) || other.leftKnownBytes == _this.leftKnownBytes));
}


@override
int get hashCode {
  final _this = this as PreparedBatch;
  return Object.hash(runtimeType,_this.batchId,const DeepCollectionEquality().hash(_this.platformIds),_this.knownBytes,_this.unknownSizeCount,_this.requests,_this.leftCount,_this.leftKnownBytes);
}

@override
String toString() {
  final _this = this as PreparedBatch;
  return 'PreparedBatch(batchId: ${_this.batchId}, platformIds: ${_this.platformIds}, knownBytes: ${_this.knownBytes}, unknownSizeCount: ${_this.unknownSizeCount}, requests: ${_this.requests}, leftCount: ${_this.leftCount}, leftKnownBytes: ${_this.leftKnownBytes})';
}


}

/// @nodoc
abstract mixin class $PreparedBatchCopyWith<$Res>  {
  factory $PreparedBatchCopyWith(PreparedBatch value, $Res Function(PreparedBatch) _then) = _$PreparedBatchCopyWithImpl;
@useResult
$Res call({
 String batchId, List<String> platformIds, int knownBytes, int unknownSizeCount, int requests, int leftCount, int leftKnownBytes
});




}
/// @nodoc
class _$PreparedBatchCopyWithImpl<$Res>
    implements $PreparedBatchCopyWith<$Res> {
  _$PreparedBatchCopyWithImpl(this._self, this._then);

  final PreparedBatch _self;
  final $Res Function(PreparedBatch) _then;

/// Create a copy of PreparedBatch
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? batchId = null,Object? platformIds = null,Object? knownBytes = null,Object? unknownSizeCount = null,Object? requests = null,Object? leftCount = null,Object? leftKnownBytes = null,}) {
  return _then(PreparedBatch(
batchId: null == batchId ? _self.batchId : batchId // ignore: cast_nullable_to_non_nullable
as String,platformIds: null == platformIds ? _self.platformIds : platformIds // ignore: cast_nullable_to_non_nullable
as List<String>,knownBytes: null == knownBytes ? _self.knownBytes : knownBytes // ignore: cast_nullable_to_non_nullable
as int,unknownSizeCount: null == unknownSizeCount ? _self.unknownSizeCount : unknownSizeCount // ignore: cast_nullable_to_non_nullable
as int,requests: null == requests ? _self.requests : requests // ignore: cast_nullable_to_non_nullable
as int,leftCount: null == leftCount ? _self.leftCount : leftCount // ignore: cast_nullable_to_non_nullable
as int,leftKnownBytes: null == leftKnownBytes ? _self.leftKnownBytes : leftKnownBytes // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [PreparedBatch].
extension PreparedBatchPatterns on PreparedBatch {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PreparedBatch value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PreparedBatch() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PreparedBatch value)  $default,){
final _that = this;
switch (_that) {
case _PreparedBatch():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PreparedBatch value)?  $default,){
final _that = this;
switch (_that) {
case _PreparedBatch() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String batchId,  List<String> platformIds,  int knownBytes,  int unknownSizeCount,  int requests,  int leftCount,  int leftKnownBytes)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PreparedBatch() when $default != null:
return $default(_that.batchId,_that.platformIds,_that.knownBytes,_that.unknownSizeCount,_that.requests,_that.leftCount,_that.leftKnownBytes);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String batchId,  List<String> platformIds,  int knownBytes,  int unknownSizeCount,  int requests,  int leftCount,  int leftKnownBytes)  $default,) {final _that = this;
switch (_that) {
case _PreparedBatch():
return $default(_that.batchId,_that.platformIds,_that.knownBytes,_that.unknownSizeCount,_that.requests,_that.leftCount,_that.leftKnownBytes);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String batchId,  List<String> platformIds,  int knownBytes,  int unknownSizeCount,  int requests,  int leftCount,  int leftKnownBytes)?  $default,) {final _that = this;
switch (_that) {
case _PreparedBatch() when $default != null:
return $default(_that.batchId,_that.platformIds,_that.knownBytes,_that.unknownSizeCount,_that.requests,_that.leftCount,_that.leftKnownBytes);case _:
  return null;

}
}

}

/// @nodoc


class _PreparedBatch implements PreparedBatch {
  const _PreparedBatch({required this.batchId, required  List<String> platformIds, required this.knownBytes, required this.unknownSizeCount, required this.requests, this.leftCount = 0, this.leftKnownBytes = 0}): _platformIds = platformIds;
  

@override final  String batchId;
 final  List<String> _platformIds;
@override List<String> get platformIds {
  if (_platformIds is EqualUnmodifiableListView) return _platformIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_platformIds);
}

@override final  int knownBytes;
@override final  int unknownSizeCount;
@override final  int requests;
@override@JsonKey() final  int leftCount;
@override@JsonKey() final  int leftKnownBytes;

/// Create a copy of PreparedBatch
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PreparedBatchCopyWith<_PreparedBatch> get copyWith => __$PreparedBatchCopyWithImpl<_PreparedBatch>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PreparedBatch&&(identical(other.batchId, batchId) || other.batchId == batchId)&&const DeepCollectionEquality().equals(other.platformIds, _platformIds)&&(identical(other.knownBytes, knownBytes) || other.knownBytes == knownBytes)&&(identical(other.unknownSizeCount, unknownSizeCount) || other.unknownSizeCount == unknownSizeCount)&&(identical(other.requests, requests) || other.requests == requests)&&(identical(other.leftCount, leftCount) || other.leftCount == leftCount)&&(identical(other.leftKnownBytes, leftKnownBytes) || other.leftKnownBytes == leftKnownBytes));
}


@override
int get hashCode {
    return Object.hash(runtimeType,batchId,const DeepCollectionEquality().hash(_platformIds),knownBytes,unknownSizeCount,requests,leftCount,leftKnownBytes);
}

@override
String toString() {
    return 'PreparedBatch(batchId: $batchId, platformIds: $platformIds, knownBytes: $knownBytes, unknownSizeCount: $unknownSizeCount, requests: $requests, leftCount: $leftCount, leftKnownBytes: $leftKnownBytes)';
}


}

/// @nodoc
abstract mixin class _$PreparedBatchCopyWith<$Res> implements $PreparedBatchCopyWith<$Res> {
  factory _$PreparedBatchCopyWith(_PreparedBatch value, $Res Function(_PreparedBatch) _then) = __$PreparedBatchCopyWithImpl;
@override @useResult
$Res call({
 String batchId, List<String> platformIds, int knownBytes, int unknownSizeCount, int requests, int leftCount, int leftKnownBytes
});




}
/// @nodoc
class __$PreparedBatchCopyWithImpl<$Res>
    implements _$PreparedBatchCopyWith<$Res> {
  __$PreparedBatchCopyWithImpl(this._self, this._then);

  final _PreparedBatch _self;
  final $Res Function(_PreparedBatch) _then;

/// Create a copy of PreparedBatch
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? batchId = null,Object? platformIds = null,Object? knownBytes = null,Object? unknownSizeCount = null,Object? requests = null,Object? leftCount = null,Object? leftKnownBytes = null,}) {
  return _then(_PreparedBatch(
batchId: null == batchId ? _self.batchId : batchId // ignore: cast_nullable_to_non_nullable
as String,platformIds: null == platformIds ? _self._platformIds : platformIds // ignore: cast_nullable_to_non_nullable
as List<String>,knownBytes: null == knownBytes ? _self.knownBytes : knownBytes // ignore: cast_nullable_to_non_nullable
as int,unknownSizeCount: null == unknownSizeCount ? _self.unknownSizeCount : unknownSizeCount // ignore: cast_nullable_to_non_nullable
as int,requests: null == requests ? _self.requests : requests // ignore: cast_nullable_to_non_nullable
as int,leftCount: null == leftCount ? _self.leftCount : leftCount // ignore: cast_nullable_to_non_nullable
as int,leftKnownBytes: null == leftKnownBytes ? _self.leftKnownBytes : leftKnownBytes // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
mixin _$BatchResult {

 BatchOutcome get outcome; int get removed; int get stillPresent; int get droppedUnavailable; int get freedBytes; int get removedUnknownSize;
/// Create a copy of BatchResult
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BatchResultCopyWith<BatchResult> get copyWith => _$BatchResultCopyWithImpl<BatchResult>(this as BatchResult, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as BatchResult;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BatchResult&&(identical(other.outcome, _this.outcome) || other.outcome == _this.outcome)&&(identical(other.removed, _this.removed) || other.removed == _this.removed)&&(identical(other.stillPresent, _this.stillPresent) || other.stillPresent == _this.stillPresent)&&(identical(other.droppedUnavailable, _this.droppedUnavailable) || other.droppedUnavailable == _this.droppedUnavailable)&&(identical(other.freedBytes, _this.freedBytes) || other.freedBytes == _this.freedBytes)&&(identical(other.removedUnknownSize, _this.removedUnknownSize) || other.removedUnknownSize == _this.removedUnknownSize));
}


@override
int get hashCode {
  final _this = this as BatchResult;
  return Object.hash(runtimeType,_this.outcome,_this.removed,_this.stillPresent,_this.droppedUnavailable,_this.freedBytes,_this.removedUnknownSize);
}

@override
String toString() {
  final _this = this as BatchResult;
  return 'BatchResult(outcome: ${_this.outcome}, removed: ${_this.removed}, stillPresent: ${_this.stillPresent}, droppedUnavailable: ${_this.droppedUnavailable}, freedBytes: ${_this.freedBytes}, removedUnknownSize: ${_this.removedUnknownSize})';
}


}

/// @nodoc
abstract mixin class $BatchResultCopyWith<$Res>  {
  factory $BatchResultCopyWith(BatchResult value, $Res Function(BatchResult) _then) = _$BatchResultCopyWithImpl;
@useResult
$Res call({
 BatchOutcome outcome, int removed, int stillPresent, int droppedUnavailable, int freedBytes, int removedUnknownSize
});




}
/// @nodoc
class _$BatchResultCopyWithImpl<$Res>
    implements $BatchResultCopyWith<$Res> {
  _$BatchResultCopyWithImpl(this._self, this._then);

  final BatchResult _self;
  final $Res Function(BatchResult) _then;

/// Create a copy of BatchResult
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? outcome = null,Object? removed = null,Object? stillPresent = null,Object? droppedUnavailable = null,Object? freedBytes = null,Object? removedUnknownSize = null,}) {
  return _then(BatchResult(
outcome: null == outcome ? _self.outcome : outcome // ignore: cast_nullable_to_non_nullable
as BatchOutcome,removed: null == removed ? _self.removed : removed // ignore: cast_nullable_to_non_nullable
as int,stillPresent: null == stillPresent ? _self.stillPresent : stillPresent // ignore: cast_nullable_to_non_nullable
as int,droppedUnavailable: null == droppedUnavailable ? _self.droppedUnavailable : droppedUnavailable // ignore: cast_nullable_to_non_nullable
as int,freedBytes: null == freedBytes ? _self.freedBytes : freedBytes // ignore: cast_nullable_to_non_nullable
as int,removedUnknownSize: null == removedUnknownSize ? _self.removedUnknownSize : removedUnknownSize // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [BatchResult].
extension BatchResultPatterns on BatchResult {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BatchResult value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BatchResult() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BatchResult value)  $default,){
final _that = this;
switch (_that) {
case _BatchResult():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BatchResult value)?  $default,){
final _that = this;
switch (_that) {
case _BatchResult() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( BatchOutcome outcome,  int removed,  int stillPresent,  int droppedUnavailable,  int freedBytes,  int removedUnknownSize)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BatchResult() when $default != null:
return $default(_that.outcome,_that.removed,_that.stillPresent,_that.droppedUnavailable,_that.freedBytes,_that.removedUnknownSize);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( BatchOutcome outcome,  int removed,  int stillPresent,  int droppedUnavailable,  int freedBytes,  int removedUnknownSize)  $default,) {final _that = this;
switch (_that) {
case _BatchResult():
return $default(_that.outcome,_that.removed,_that.stillPresent,_that.droppedUnavailable,_that.freedBytes,_that.removedUnknownSize);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( BatchOutcome outcome,  int removed,  int stillPresent,  int droppedUnavailable,  int freedBytes,  int removedUnknownSize)?  $default,) {final _that = this;
switch (_that) {
case _BatchResult() when $default != null:
return $default(_that.outcome,_that.removed,_that.stillPresent,_that.droppedUnavailable,_that.freedBytes,_that.removedUnknownSize);case _:
  return null;

}
}

}

/// @nodoc


class _BatchResult implements BatchResult {
  const _BatchResult({required this.outcome, required this.removed, required this.stillPresent, required this.droppedUnavailable, required this.freedBytes, required this.removedUnknownSize});
  

@override final  BatchOutcome outcome;
@override final  int removed;
@override final  int stillPresent;
@override final  int droppedUnavailable;
@override final  int freedBytes;
@override final  int removedUnknownSize;

/// Create a copy of BatchResult
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BatchResultCopyWith<_BatchResult> get copyWith => __$BatchResultCopyWithImpl<_BatchResult>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BatchResult&&(identical(other.outcome, outcome) || other.outcome == outcome)&&(identical(other.removed, removed) || other.removed == removed)&&(identical(other.stillPresent, stillPresent) || other.stillPresent == stillPresent)&&(identical(other.droppedUnavailable, droppedUnavailable) || other.droppedUnavailable == droppedUnavailable)&&(identical(other.freedBytes, freedBytes) || other.freedBytes == freedBytes)&&(identical(other.removedUnknownSize, removedUnknownSize) || other.removedUnknownSize == removedUnknownSize));
}


@override
int get hashCode {
    return Object.hash(runtimeType,outcome,removed,stillPresent,droppedUnavailable,freedBytes,removedUnknownSize);
}

@override
String toString() {
    return 'BatchResult(outcome: $outcome, removed: $removed, stillPresent: $stillPresent, droppedUnavailable: $droppedUnavailable, freedBytes: $freedBytes, removedUnknownSize: $removedUnknownSize)';
}


}

/// @nodoc
abstract mixin class _$BatchResultCopyWith<$Res> implements $BatchResultCopyWith<$Res> {
  factory _$BatchResultCopyWith(_BatchResult value, $Res Function(_BatchResult) _then) = __$BatchResultCopyWithImpl;
@override @useResult
$Res call({
 BatchOutcome outcome, int removed, int stillPresent, int droppedUnavailable, int freedBytes, int removedUnknownSize
});




}
/// @nodoc
class __$BatchResultCopyWithImpl<$Res>
    implements _$BatchResultCopyWith<$Res> {
  __$BatchResultCopyWithImpl(this._self, this._then);

  final _BatchResult _self;
  final $Res Function(_BatchResult) _then;

/// Create a copy of BatchResult
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? outcome = null,Object? removed = null,Object? stillPresent = null,Object? droppedUnavailable = null,Object? freedBytes = null,Object? removedUnknownSize = null,}) {
  return _then(_BatchResult(
outcome: null == outcome ? _self.outcome : outcome // ignore: cast_nullable_to_non_nullable
as BatchOutcome,removed: null == removed ? _self.removed : removed // ignore: cast_nullable_to_non_nullable
as int,stillPresent: null == stillPresent ? _self.stillPresent : stillPresent // ignore: cast_nullable_to_non_nullable
as int,droppedUnavailable: null == droppedUnavailable ? _self.droppedUnavailable : droppedUnavailable // ignore: cast_nullable_to_non_nullable
as int,freedBytes: null == freedBytes ? _self.freedBytes : freedBytes // ignore: cast_nullable_to_non_nullable
as int,removedUnknownSize: null == removedUnknownSize ? _self.removedUnknownSize : removedUnknownSize // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
mixin _$PendingBatch {

 String get batchId; List<String> get platformIds;
/// Create a copy of PendingBatch
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PendingBatchCopyWith<PendingBatch> get copyWith => _$PendingBatchCopyWithImpl<PendingBatch>(this as PendingBatch, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as PendingBatch;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PendingBatch&&(identical(other.batchId, _this.batchId) || other.batchId == _this.batchId)&&const DeepCollectionEquality().equals(other.platformIds, _this.platformIds));
}


@override
int get hashCode {
  final _this = this as PendingBatch;
  return Object.hash(runtimeType,_this.batchId,const DeepCollectionEquality().hash(_this.platformIds));
}

@override
String toString() {
  final _this = this as PendingBatch;
  return 'PendingBatch(batchId: ${_this.batchId}, platformIds: ${_this.platformIds})';
}


}

/// @nodoc
abstract mixin class $PendingBatchCopyWith<$Res>  {
  factory $PendingBatchCopyWith(PendingBatch value, $Res Function(PendingBatch) _then) = _$PendingBatchCopyWithImpl;
@useResult
$Res call({
 String batchId, List<String> platformIds
});




}
/// @nodoc
class _$PendingBatchCopyWithImpl<$Res>
    implements $PendingBatchCopyWith<$Res> {
  _$PendingBatchCopyWithImpl(this._self, this._then);

  final PendingBatch _self;
  final $Res Function(PendingBatch) _then;

/// Create a copy of PendingBatch
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? batchId = null,Object? platformIds = null,}) {
  return _then(PendingBatch(
batchId: null == batchId ? _self.batchId : batchId // ignore: cast_nullable_to_non_nullable
as String,platformIds: null == platformIds ? _self.platformIds : platformIds // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [PendingBatch].
extension PendingBatchPatterns on PendingBatch {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PendingBatch value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PendingBatch() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PendingBatch value)  $default,){
final _that = this;
switch (_that) {
case _PendingBatch():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PendingBatch value)?  $default,){
final _that = this;
switch (_that) {
case _PendingBatch() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String batchId,  List<String> platformIds)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PendingBatch() when $default != null:
return $default(_that.batchId,_that.platformIds);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String batchId,  List<String> platformIds)  $default,) {final _that = this;
switch (_that) {
case _PendingBatch():
return $default(_that.batchId,_that.platformIds);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String batchId,  List<String> platformIds)?  $default,) {final _that = this;
switch (_that) {
case _PendingBatch() when $default != null:
return $default(_that.batchId,_that.platformIds);case _:
  return null;

}
}

}

/// @nodoc


class _PendingBatch implements PendingBatch {
  const _PendingBatch({required this.batchId, required  List<String> platformIds}): _platformIds = platformIds;
  

@override final  String batchId;
 final  List<String> _platformIds;
@override List<String> get platformIds {
  if (_platformIds is EqualUnmodifiableListView) return _platformIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_platformIds);
}


/// Create a copy of PendingBatch
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PendingBatchCopyWith<_PendingBatch> get copyWith => __$PendingBatchCopyWithImpl<_PendingBatch>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PendingBatch&&(identical(other.batchId, batchId) || other.batchId == batchId)&&const DeepCollectionEquality().equals(other.platformIds, _platformIds));
}


@override
int get hashCode {
    return Object.hash(runtimeType,batchId,const DeepCollectionEquality().hash(_platformIds));
}

@override
String toString() {
    return 'PendingBatch(batchId: $batchId, platformIds: $platformIds)';
}


}

/// @nodoc
abstract mixin class _$PendingBatchCopyWith<$Res> implements $PendingBatchCopyWith<$Res> {
  factory _$PendingBatchCopyWith(_PendingBatch value, $Res Function(_PendingBatch) _then) = __$PendingBatchCopyWithImpl;
@override @useResult
$Res call({
 String batchId, List<String> platformIds
});




}
/// @nodoc
class __$PendingBatchCopyWithImpl<$Res>
    implements _$PendingBatchCopyWith<$Res> {
  __$PendingBatchCopyWithImpl(this._self, this._then);

  final _PendingBatch _self;
  final $Res Function(_PendingBatch) _then;

/// Create a copy of PendingBatch
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? batchId = null,Object? platformIds = null,}) {
  return _then(_PendingBatch(
batchId: null == batchId ? _self.batchId : batchId // ignore: cast_nullable_to_non_nullable
as String,platformIds: null == platformIds ? _self._platformIds : platformIds // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}

// dart format on
