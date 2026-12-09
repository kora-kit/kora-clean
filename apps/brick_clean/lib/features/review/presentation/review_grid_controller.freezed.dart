// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'review_grid_controller.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$GridState {

 String get sessionId; List<ReviewItem> get items; Set<String> get selected; bool get busy; GridNotice? get notice;
/// Create a copy of GridState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GridStateCopyWith<GridState> get copyWith => _$GridStateCopyWithImpl<GridState>(this as GridState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as GridState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GridState&&(identical(other.sessionId, _this.sessionId) || other.sessionId == _this.sessionId)&&const DeepCollectionEquality().equals(other.items, _this.items)&&const DeepCollectionEquality().equals(other.selected, _this.selected)&&(identical(other.busy, _this.busy) || other.busy == _this.busy)&&(identical(other.notice, _this.notice) || other.notice == _this.notice));
}


@override
int get hashCode {
  final _this = this as GridState;
  return Object.hash(runtimeType,_this.sessionId,const DeepCollectionEquality().hash(_this.items),const DeepCollectionEquality().hash(_this.selected),_this.busy,_this.notice);
}

@override
String toString() {
  final _this = this as GridState;
  return 'GridState(sessionId: ${_this.sessionId}, items: ${_this.items}, selected: ${_this.selected}, busy: ${_this.busy}, notice: ${_this.notice})';
}


}

/// @nodoc
abstract mixin class $GridStateCopyWith<$Res>  {
  factory $GridStateCopyWith(GridState value, $Res Function(GridState) _then) = _$GridStateCopyWithImpl;
@useResult
$Res call({
 String sessionId, List<ReviewItem> items, Set<String> selected, bool busy, GridNotice? notice
});




}
/// @nodoc
class _$GridStateCopyWithImpl<$Res>
    implements $GridStateCopyWith<$Res> {
  _$GridStateCopyWithImpl(this._self, this._then);

  final GridState _self;
  final $Res Function(GridState) _then;

/// Create a copy of GridState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? sessionId = null,Object? items = null,Object? selected = null,Object? busy = null,Object? notice = freezed,}) {
  return _then(GridState(
sessionId: null == sessionId ? _self.sessionId : sessionId // ignore: cast_nullable_to_non_nullable
as String,items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<ReviewItem>,selected: null == selected ? _self.selected : selected // ignore: cast_nullable_to_non_nullable
as Set<String>,busy: null == busy ? _self.busy : busy // ignore: cast_nullable_to_non_nullable
as bool,notice: freezed == notice ? _self.notice : notice // ignore: cast_nullable_to_non_nullable
as GridNotice?,
  ));
}

}


/// Adds pattern-matching-related methods to [GridState].
extension GridStatePatterns on GridState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GridState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GridState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GridState value)  $default,){
final _that = this;
switch (_that) {
case _GridState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GridState value)?  $default,){
final _that = this;
switch (_that) {
case _GridState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String sessionId,  List<ReviewItem> items,  Set<String> selected,  bool busy,  GridNotice? notice)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GridState() when $default != null:
return $default(_that.sessionId,_that.items,_that.selected,_that.busy,_that.notice);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String sessionId,  List<ReviewItem> items,  Set<String> selected,  bool busy,  GridNotice? notice)  $default,) {final _that = this;
switch (_that) {
case _GridState():
return $default(_that.sessionId,_that.items,_that.selected,_that.busy,_that.notice);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String sessionId,  List<ReviewItem> items,  Set<String> selected,  bool busy,  GridNotice? notice)?  $default,) {final _that = this;
switch (_that) {
case _GridState() when $default != null:
return $default(_that.sessionId,_that.items,_that.selected,_that.busy,_that.notice);case _:
  return null;

}
}

}

/// @nodoc


class _GridState implements GridState {
  const _GridState({required this.sessionId, required  List<ReviewItem> items,  Set<String> selected = const {}, this.busy = false, this.notice}): _items = items,_selected = selected;
  

@override final  String sessionId;
 final  List<ReviewItem> _items;
@override List<ReviewItem> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}

 final  Set<String> _selected;
@override@JsonKey() Set<String> get selected {
  if (_selected is EqualUnmodifiableSetView) return _selected;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_selected);
}

@override@JsonKey() final  bool busy;
@override final  GridNotice? notice;

/// Create a copy of GridState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GridStateCopyWith<_GridState> get copyWith => __$GridStateCopyWithImpl<_GridState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _GridState&&(identical(other.sessionId, sessionId) || other.sessionId == sessionId)&&const DeepCollectionEquality().equals(other.items, _items)&&const DeepCollectionEquality().equals(other.selected, _selected)&&(identical(other.busy, busy) || other.busy == busy)&&(identical(other.notice, notice) || other.notice == notice));
}


@override
int get hashCode {
    return Object.hash(runtimeType,sessionId,const DeepCollectionEquality().hash(_items),const DeepCollectionEquality().hash(_selected),busy,notice);
}

@override
String toString() {
    return 'GridState(sessionId: $sessionId, items: $items, selected: $selected, busy: $busy, notice: $notice)';
}


}

/// @nodoc
abstract mixin class _$GridStateCopyWith<$Res> implements $GridStateCopyWith<$Res> {
  factory _$GridStateCopyWith(_GridState value, $Res Function(_GridState) _then) = __$GridStateCopyWithImpl;
@override @useResult
$Res call({
 String sessionId, List<ReviewItem> items, Set<String> selected, bool busy, GridNotice? notice
});




}
/// @nodoc
class __$GridStateCopyWithImpl<$Res>
    implements _$GridStateCopyWith<$Res> {
  __$GridStateCopyWithImpl(this._self, this._then);

  final _GridState _self;
  final $Res Function(_GridState) _then;

/// Create a copy of GridState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? sessionId = null,Object? items = null,Object? selected = null,Object? busy = null,Object? notice = freezed,}) {
  return _then(_GridState(
sessionId: null == sessionId ? _self.sessionId : sessionId // ignore: cast_nullable_to_non_nullable
as String,items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<ReviewItem>,selected: null == selected ? _self._selected : selected // ignore: cast_nullable_to_non_nullable
as Set<String>,busy: null == busy ? _self.busy : busy // ignore: cast_nullable_to_non_nullable
as bool,notice: freezed == notice ? _self.notice : notice // ignore: cast_nullable_to_non_nullable
as GridNotice?,
  ));
}


}

// dart format on
