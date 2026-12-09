// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'review_view.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ReviewView {

 ReviewSnapshot get snapshot; bool get busy; ReviewFailure? get notice;
/// Create a copy of ReviewView
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ReviewViewCopyWith<ReviewView> get copyWith => _$ReviewViewCopyWithImpl<ReviewView>(this as ReviewView, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ReviewView;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ReviewView&&(identical(other.snapshot, _this.snapshot) || other.snapshot == _this.snapshot)&&(identical(other.busy, _this.busy) || other.busy == _this.busy)&&(identical(other.notice, _this.notice) || other.notice == _this.notice));
}


@override
int get hashCode {
  final _this = this as ReviewView;
  return Object.hash(runtimeType,_this.snapshot,_this.busy,_this.notice);
}

@override
String toString() {
  final _this = this as ReviewView;
  return 'ReviewView(snapshot: ${_this.snapshot}, busy: ${_this.busy}, notice: ${_this.notice})';
}


}

/// @nodoc
abstract mixin class $ReviewViewCopyWith<$Res>  {
  factory $ReviewViewCopyWith(ReviewView value, $Res Function(ReviewView) _then) = _$ReviewViewCopyWithImpl;
@useResult
$Res call({
 ReviewSnapshot snapshot, bool busy, ReviewFailure? notice
});


$ReviewSnapshotCopyWith<$Res> get snapshot;

}
/// @nodoc
class _$ReviewViewCopyWithImpl<$Res>
    implements $ReviewViewCopyWith<$Res> {
  _$ReviewViewCopyWithImpl(this._self, this._then);

  final ReviewView _self;
  final $Res Function(ReviewView) _then;

/// Create a copy of ReviewView
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? snapshot = null,Object? busy = null,Object? notice = freezed,}) {
  return _then(ReviewView(
snapshot: null == snapshot ? _self.snapshot : snapshot // ignore: cast_nullable_to_non_nullable
as ReviewSnapshot,busy: null == busy ? _self.busy : busy // ignore: cast_nullable_to_non_nullable
as bool,notice: freezed == notice ? _self.notice : notice // ignore: cast_nullable_to_non_nullable
as ReviewFailure?,
  ));
}
/// Create a copy of ReviewView
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ReviewSnapshotCopyWith<$Res> get snapshot {
  
  return $ReviewSnapshotCopyWith<$Res>(_self.snapshot, (value) {
    return _then(_self.copyWith(snapshot: value));
  });
}
}


/// Adds pattern-matching-related methods to [ReviewView].
extension ReviewViewPatterns on ReviewView {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ReviewView value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ReviewView() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ReviewView value)  $default,){
final _that = this;
switch (_that) {
case _ReviewView():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ReviewView value)?  $default,){
final _that = this;
switch (_that) {
case _ReviewView() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( ReviewSnapshot snapshot,  bool busy,  ReviewFailure? notice)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ReviewView() when $default != null:
return $default(_that.snapshot,_that.busy,_that.notice);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( ReviewSnapshot snapshot,  bool busy,  ReviewFailure? notice)  $default,) {final _that = this;
switch (_that) {
case _ReviewView():
return $default(_that.snapshot,_that.busy,_that.notice);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( ReviewSnapshot snapshot,  bool busy,  ReviewFailure? notice)?  $default,) {final _that = this;
switch (_that) {
case _ReviewView() when $default != null:
return $default(_that.snapshot,_that.busy,_that.notice);case _:
  return null;

}
}

}

/// @nodoc


class _ReviewView implements ReviewView {
  const _ReviewView({required this.snapshot, this.busy = false, this.notice});
  

@override final  ReviewSnapshot snapshot;
@override@JsonKey() final  bool busy;
@override final  ReviewFailure? notice;

/// Create a copy of ReviewView
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ReviewViewCopyWith<_ReviewView> get copyWith => __$ReviewViewCopyWithImpl<_ReviewView>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ReviewView&&(identical(other.snapshot, snapshot) || other.snapshot == snapshot)&&(identical(other.busy, busy) || other.busy == busy)&&(identical(other.notice, notice) || other.notice == notice));
}


@override
int get hashCode {
    return Object.hash(runtimeType,snapshot,busy,notice);
}

@override
String toString() {
    return 'ReviewView(snapshot: $snapshot, busy: $busy, notice: $notice)';
}


}

/// @nodoc
abstract mixin class _$ReviewViewCopyWith<$Res> implements $ReviewViewCopyWith<$Res> {
  factory _$ReviewViewCopyWith(_ReviewView value, $Res Function(_ReviewView) _then) = __$ReviewViewCopyWithImpl;
@override @useResult
$Res call({
 ReviewSnapshot snapshot, bool busy, ReviewFailure? notice
});


@override $ReviewSnapshotCopyWith<$Res> get snapshot;

}
/// @nodoc
class __$ReviewViewCopyWithImpl<$Res>
    implements _$ReviewViewCopyWith<$Res> {
  __$ReviewViewCopyWithImpl(this._self, this._then);

  final _ReviewView _self;
  final $Res Function(_ReviewView) _then;

/// Create a copy of ReviewView
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? snapshot = null,Object? busy = null,Object? notice = freezed,}) {
  return _then(_ReviewView(
snapshot: null == snapshot ? _self.snapshot : snapshot // ignore: cast_nullable_to_non_nullable
as ReviewSnapshot,busy: null == busy ? _self.busy : busy // ignore: cast_nullable_to_non_nullable
as bool,notice: freezed == notice ? _self.notice : notice // ignore: cast_nullable_to_non_nullable
as ReviewFailure?,
  ));
}

/// Create a copy of ReviewView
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
mixin _$TrayView {

 List<ReviewItem> get items; TraySummary get summary; int get requests; int? get batchSize; bool get pending; bool get busy; BatchResult? get result; ReviewFailure? get notice;
/// Create a copy of TrayView
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TrayViewCopyWith<TrayView> get copyWith => _$TrayViewCopyWithImpl<TrayView>(this as TrayView, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as TrayView;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TrayView&&const DeepCollectionEquality().equals(other.items, _this.items)&&(identical(other.summary, _this.summary) || other.summary == _this.summary)&&(identical(other.requests, _this.requests) || other.requests == _this.requests)&&(identical(other.batchSize, _this.batchSize) || other.batchSize == _this.batchSize)&&(identical(other.pending, _this.pending) || other.pending == _this.pending)&&(identical(other.busy, _this.busy) || other.busy == _this.busy)&&(identical(other.result, _this.result) || other.result == _this.result)&&(identical(other.notice, _this.notice) || other.notice == _this.notice));
}


@override
int get hashCode {
  final _this = this as TrayView;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.items),_this.summary,_this.requests,_this.batchSize,_this.pending,_this.busy,_this.result,_this.notice);
}

@override
String toString() {
  final _this = this as TrayView;
  return 'TrayView(items: ${_this.items}, summary: ${_this.summary}, requests: ${_this.requests}, batchSize: ${_this.batchSize}, pending: ${_this.pending}, busy: ${_this.busy}, result: ${_this.result}, notice: ${_this.notice})';
}


}

/// @nodoc
abstract mixin class $TrayViewCopyWith<$Res>  {
  factory $TrayViewCopyWith(TrayView value, $Res Function(TrayView) _then) = _$TrayViewCopyWithImpl;
@useResult
$Res call({
 List<ReviewItem> items, TraySummary summary, int requests, int? batchSize, bool pending, bool busy, BatchResult? result, ReviewFailure? notice
});


$TraySummaryCopyWith<$Res> get summary;$BatchResultCopyWith<$Res>? get result;

}
/// @nodoc
class _$TrayViewCopyWithImpl<$Res>
    implements $TrayViewCopyWith<$Res> {
  _$TrayViewCopyWithImpl(this._self, this._then);

  final TrayView _self;
  final $Res Function(TrayView) _then;

/// Create a copy of TrayView
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? items = null,Object? summary = null,Object? requests = null,Object? batchSize = freezed,Object? pending = null,Object? busy = null,Object? result = freezed,Object? notice = freezed,}) {
  return _then(TrayView(
items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<ReviewItem>,summary: null == summary ? _self.summary : summary // ignore: cast_nullable_to_non_nullable
as TraySummary,requests: null == requests ? _self.requests : requests // ignore: cast_nullable_to_non_nullable
as int,batchSize: freezed == batchSize ? _self.batchSize : batchSize // ignore: cast_nullable_to_non_nullable
as int?,pending: null == pending ? _self.pending : pending // ignore: cast_nullable_to_non_nullable
as bool,busy: null == busy ? _self.busy : busy // ignore: cast_nullable_to_non_nullable
as bool,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as BatchResult?,notice: freezed == notice ? _self.notice : notice // ignore: cast_nullable_to_non_nullable
as ReviewFailure?,
  ));
}
/// Create a copy of TrayView
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TraySummaryCopyWith<$Res> get summary {
  
  return $TraySummaryCopyWith<$Res>(_self.summary, (value) {
    return _then(_self.copyWith(summary: value));
  });
}/// Create a copy of TrayView
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BatchResultCopyWith<$Res>? get result {
    if (_self.result == null) {
    return null;
  }

  return $BatchResultCopyWith<$Res>(_self.result!, (value) {
    return _then(_self.copyWith(result: value));
  });
}
}


/// Adds pattern-matching-related methods to [TrayView].
extension TrayViewPatterns on TrayView {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TrayView value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TrayView() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TrayView value)  $default,){
final _that = this;
switch (_that) {
case _TrayView():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TrayView value)?  $default,){
final _that = this;
switch (_that) {
case _TrayView() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<ReviewItem> items,  TraySummary summary,  int requests,  int? batchSize,  bool pending,  bool busy,  BatchResult? result,  ReviewFailure? notice)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TrayView() when $default != null:
return $default(_that.items,_that.summary,_that.requests,_that.batchSize,_that.pending,_that.busy,_that.result,_that.notice);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<ReviewItem> items,  TraySummary summary,  int requests,  int? batchSize,  bool pending,  bool busy,  BatchResult? result,  ReviewFailure? notice)  $default,) {final _that = this;
switch (_that) {
case _TrayView():
return $default(_that.items,_that.summary,_that.requests,_that.batchSize,_that.pending,_that.busy,_that.result,_that.notice);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<ReviewItem> items,  TraySummary summary,  int requests,  int? batchSize,  bool pending,  bool busy,  BatchResult? result,  ReviewFailure? notice)?  $default,) {final _that = this;
switch (_that) {
case _TrayView() when $default != null:
return $default(_that.items,_that.summary,_that.requests,_that.batchSize,_that.pending,_that.busy,_that.result,_that.notice);case _:
  return null;

}
}

}

/// @nodoc


class _TrayView implements TrayView {
  const _TrayView({required  List<ReviewItem> items, required this.summary, required this.requests, this.batchSize, this.pending = false, this.busy = false, this.result, this.notice}): _items = items;
  

 final  List<ReviewItem> _items;
@override List<ReviewItem> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}

@override final  TraySummary summary;
@override final  int requests;
@override final  int? batchSize;
@override@JsonKey() final  bool pending;
@override@JsonKey() final  bool busy;
@override final  BatchResult? result;
@override final  ReviewFailure? notice;

/// Create a copy of TrayView
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TrayViewCopyWith<_TrayView> get copyWith => __$TrayViewCopyWithImpl<_TrayView>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TrayView&&const DeepCollectionEquality().equals(other.items, _items)&&(identical(other.summary, summary) || other.summary == summary)&&(identical(other.requests, requests) || other.requests == requests)&&(identical(other.batchSize, batchSize) || other.batchSize == batchSize)&&(identical(other.pending, pending) || other.pending == pending)&&(identical(other.busy, busy) || other.busy == busy)&&(identical(other.result, result) || other.result == result)&&(identical(other.notice, notice) || other.notice == notice));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_items),summary,requests,batchSize,pending,busy,result,notice);
}

@override
String toString() {
    return 'TrayView(items: $items, summary: $summary, requests: $requests, batchSize: $batchSize, pending: $pending, busy: $busy, result: $result, notice: $notice)';
}


}

/// @nodoc
abstract mixin class _$TrayViewCopyWith<$Res> implements $TrayViewCopyWith<$Res> {
  factory _$TrayViewCopyWith(_TrayView value, $Res Function(_TrayView) _then) = __$TrayViewCopyWithImpl;
@override @useResult
$Res call({
 List<ReviewItem> items, TraySummary summary, int requests, int? batchSize, bool pending, bool busy, BatchResult? result, ReviewFailure? notice
});


@override $TraySummaryCopyWith<$Res> get summary;@override $BatchResultCopyWith<$Res>? get result;

}
/// @nodoc
class __$TrayViewCopyWithImpl<$Res>
    implements _$TrayViewCopyWith<$Res> {
  __$TrayViewCopyWithImpl(this._self, this._then);

  final _TrayView _self;
  final $Res Function(_TrayView) _then;

/// Create a copy of TrayView
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? items = null,Object? summary = null,Object? requests = null,Object? batchSize = freezed,Object? pending = null,Object? busy = null,Object? result = freezed,Object? notice = freezed,}) {
  return _then(_TrayView(
items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<ReviewItem>,summary: null == summary ? _self.summary : summary // ignore: cast_nullable_to_non_nullable
as TraySummary,requests: null == requests ? _self.requests : requests // ignore: cast_nullable_to_non_nullable
as int,batchSize: freezed == batchSize ? _self.batchSize : batchSize // ignore: cast_nullable_to_non_nullable
as int?,pending: null == pending ? _self.pending : pending // ignore: cast_nullable_to_non_nullable
as bool,busy: null == busy ? _self.busy : busy // ignore: cast_nullable_to_non_nullable
as bool,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as BatchResult?,notice: freezed == notice ? _self.notice : notice // ignore: cast_nullable_to_non_nullable
as ReviewFailure?,
  ));
}

/// Create a copy of TrayView
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TraySummaryCopyWith<$Res> get summary {
  
  return $TraySummaryCopyWith<$Res>(_self.summary, (value) {
    return _then(_self.copyWith(summary: value));
  });
}/// Create a copy of TrayView
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BatchResultCopyWith<$Res>? get result {
    if (_self.result == null) {
    return null;
  }

  return $BatchResultCopyWith<$Res>(_self.result!, (value) {
    return _then(_self.copyWith(result: value));
  });
}
}

// dart format on
