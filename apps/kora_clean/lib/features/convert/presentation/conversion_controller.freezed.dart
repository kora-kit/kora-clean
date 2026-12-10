// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'conversion_controller.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ConversionTarget {

 String get sessionId; String get assetId; String get platformId; ConversionKind get kind;
/// Create a copy of ConversionTarget
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ConversionTargetCopyWith<ConversionTarget> get copyWith => _$ConversionTargetCopyWithImpl<ConversionTarget>(this as ConversionTarget, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ConversionTarget;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ConversionTarget&&(identical(other.sessionId, _this.sessionId) || other.sessionId == _this.sessionId)&&(identical(other.assetId, _this.assetId) || other.assetId == _this.assetId)&&(identical(other.platformId, _this.platformId) || other.platformId == _this.platformId)&&(identical(other.kind, _this.kind) || other.kind == _this.kind));
}


@override
int get hashCode {
  final _this = this as ConversionTarget;
  return Object.hash(runtimeType,_this.sessionId,_this.assetId,_this.platformId,_this.kind);
}

@override
String toString() {
  final _this = this as ConversionTarget;
  return 'ConversionTarget(sessionId: ${_this.sessionId}, assetId: ${_this.assetId}, platformId: ${_this.platformId}, kind: ${_this.kind})';
}


}

/// @nodoc
abstract mixin class $ConversionTargetCopyWith<$Res>  {
  factory $ConversionTargetCopyWith(ConversionTarget value, $Res Function(ConversionTarget) _then) = _$ConversionTargetCopyWithImpl;
@useResult
$Res call({
 String sessionId, String assetId, String platformId, ConversionKind kind
});




}
/// @nodoc
class _$ConversionTargetCopyWithImpl<$Res>
    implements $ConversionTargetCopyWith<$Res> {
  _$ConversionTargetCopyWithImpl(this._self, this._then);

  final ConversionTarget _self;
  final $Res Function(ConversionTarget) _then;

/// Create a copy of ConversionTarget
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? sessionId = null,Object? assetId = null,Object? platformId = null,Object? kind = null,}) {
  return _then(ConversionTarget(
sessionId: null == sessionId ? _self.sessionId : sessionId // ignore: cast_nullable_to_non_nullable
as String,assetId: null == assetId ? _self.assetId : assetId // ignore: cast_nullable_to_non_nullable
as String,platformId: null == platformId ? _self.platformId : platformId // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as ConversionKind,
  ));
}

}


/// Adds pattern-matching-related methods to [ConversionTarget].
extension ConversionTargetPatterns on ConversionTarget {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ConversionTarget value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ConversionTarget() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ConversionTarget value)  $default,){
final _that = this;
switch (_that) {
case _ConversionTarget():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ConversionTarget value)?  $default,){
final _that = this;
switch (_that) {
case _ConversionTarget() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String sessionId,  String assetId,  String platformId,  ConversionKind kind)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ConversionTarget() when $default != null:
return $default(_that.sessionId,_that.assetId,_that.platformId,_that.kind);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String sessionId,  String assetId,  String platformId,  ConversionKind kind)  $default,) {final _that = this;
switch (_that) {
case _ConversionTarget():
return $default(_that.sessionId,_that.assetId,_that.platformId,_that.kind);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String sessionId,  String assetId,  String platformId,  ConversionKind kind)?  $default,) {final _that = this;
switch (_that) {
case _ConversionTarget() when $default != null:
return $default(_that.sessionId,_that.assetId,_that.platformId,_that.kind);case _:
  return null;

}
}

}

/// @nodoc


class _ConversionTarget implements ConversionTarget {
  const _ConversionTarget({required this.sessionId, required this.assetId, required this.platformId, required this.kind});
  

@override final  String sessionId;
@override final  String assetId;
@override final  String platformId;
@override final  ConversionKind kind;

/// Create a copy of ConversionTarget
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ConversionTargetCopyWith<_ConversionTarget> get copyWith => __$ConversionTargetCopyWithImpl<_ConversionTarget>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ConversionTarget&&(identical(other.sessionId, sessionId) || other.sessionId == sessionId)&&(identical(other.assetId, assetId) || other.assetId == assetId)&&(identical(other.platformId, platformId) || other.platformId == platformId)&&(identical(other.kind, kind) || other.kind == kind));
}


@override
int get hashCode {
    return Object.hash(runtimeType,sessionId,assetId,platformId,kind);
}

@override
String toString() {
    return 'ConversionTarget(sessionId: $sessionId, assetId: $assetId, platformId: $platformId, kind: $kind)';
}


}

/// @nodoc
abstract mixin class _$ConversionTargetCopyWith<$Res> implements $ConversionTargetCopyWith<$Res> {
  factory _$ConversionTargetCopyWith(_ConversionTarget value, $Res Function(_ConversionTarget) _then) = __$ConversionTargetCopyWithImpl;
@override @useResult
$Res call({
 String sessionId, String assetId, String platformId, ConversionKind kind
});




}
/// @nodoc
class __$ConversionTargetCopyWithImpl<$Res>
    implements _$ConversionTargetCopyWith<$Res> {
  __$ConversionTargetCopyWithImpl(this._self, this._then);

  final _ConversionTarget _self;
  final $Res Function(_ConversionTarget) _then;

/// Create a copy of ConversionTarget
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? sessionId = null,Object? assetId = null,Object? platformId = null,Object? kind = null,}) {
  return _then(_ConversionTarget(
sessionId: null == sessionId ? _self.sessionId : sessionId // ignore: cast_nullable_to_non_nullable
as String,assetId: null == assetId ? _self.assetId : assetId // ignore: cast_nullable_to_non_nullable
as String,platformId: null == platformId ? _self.platformId : platformId // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as ConversionKind,
  ));
}


}

/// @nodoc
mixin _$ConversionView {

 ConversionPhase get phase; ConversionPlan? get plan; double? get progress; ConversionFailure? get failure; NewItemProtection? get protection; bool get protecting;
/// Create a copy of ConversionView
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ConversionViewCopyWith<ConversionView> get copyWith => _$ConversionViewCopyWithImpl<ConversionView>(this as ConversionView, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ConversionView;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ConversionView&&(identical(other.phase, _this.phase) || other.phase == _this.phase)&&(identical(other.plan, _this.plan) || other.plan == _this.plan)&&(identical(other.progress, _this.progress) || other.progress == _this.progress)&&(identical(other.failure, _this.failure) || other.failure == _this.failure)&&(identical(other.protection, _this.protection) || other.protection == _this.protection)&&(identical(other.protecting, _this.protecting) || other.protecting == _this.protecting));
}


@override
int get hashCode {
  final _this = this as ConversionView;
  return Object.hash(runtimeType,_this.phase,_this.plan,_this.progress,_this.failure,_this.protection,_this.protecting);
}

@override
String toString() {
  final _this = this as ConversionView;
  return 'ConversionView(phase: ${_this.phase}, plan: ${_this.plan}, progress: ${_this.progress}, failure: ${_this.failure}, protection: ${_this.protection}, protecting: ${_this.protecting})';
}


}

/// @nodoc
abstract mixin class $ConversionViewCopyWith<$Res>  {
  factory $ConversionViewCopyWith(ConversionView value, $Res Function(ConversionView) _then) = _$ConversionViewCopyWithImpl;
@useResult
$Res call({
 ConversionPhase phase, ConversionPlan? plan, double? progress, ConversionFailure? failure, NewItemProtection? protection, bool protecting
});


$ConversionPlanCopyWith<$Res>? get plan;

}
/// @nodoc
class _$ConversionViewCopyWithImpl<$Res>
    implements $ConversionViewCopyWith<$Res> {
  _$ConversionViewCopyWithImpl(this._self, this._then);

  final ConversionView _self;
  final $Res Function(ConversionView) _then;

/// Create a copy of ConversionView
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? phase = null,Object? plan = freezed,Object? progress = freezed,Object? failure = freezed,Object? protection = freezed,Object? protecting = null,}) {
  return _then(ConversionView(
phase: null == phase ? _self.phase : phase // ignore: cast_nullable_to_non_nullable
as ConversionPhase,plan: freezed == plan ? _self.plan : plan // ignore: cast_nullable_to_non_nullable
as ConversionPlan?,progress: freezed == progress ? _self.progress : progress // ignore: cast_nullable_to_non_nullable
as double?,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as ConversionFailure?,protection: freezed == protection ? _self.protection : protection // ignore: cast_nullable_to_non_nullable
as NewItemProtection?,protecting: null == protecting ? _self.protecting : protecting // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}
/// Create a copy of ConversionView
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ConversionPlanCopyWith<$Res>? get plan {
    if (_self.plan == null) {
    return null;
  }

  return $ConversionPlanCopyWith<$Res>(_self.plan!, (value) {
    return _then(_self.copyWith(plan: value));
  });
}
}


/// Adds pattern-matching-related methods to [ConversionView].
extension ConversionViewPatterns on ConversionView {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ConversionView value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ConversionView() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ConversionView value)  $default,){
final _that = this;
switch (_that) {
case _ConversionView():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ConversionView value)?  $default,){
final _that = this;
switch (_that) {
case _ConversionView() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( ConversionPhase phase,  ConversionPlan? plan,  double? progress,  ConversionFailure? failure,  NewItemProtection? protection,  bool protecting)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ConversionView() when $default != null:
return $default(_that.phase,_that.plan,_that.progress,_that.failure,_that.protection,_that.protecting);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( ConversionPhase phase,  ConversionPlan? plan,  double? progress,  ConversionFailure? failure,  NewItemProtection? protection,  bool protecting)  $default,) {final _that = this;
switch (_that) {
case _ConversionView():
return $default(_that.phase,_that.plan,_that.progress,_that.failure,_that.protection,_that.protecting);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( ConversionPhase phase,  ConversionPlan? plan,  double? progress,  ConversionFailure? failure,  NewItemProtection? protection,  bool protecting)?  $default,) {final _that = this;
switch (_that) {
case _ConversionView() when $default != null:
return $default(_that.phase,_that.plan,_that.progress,_that.failure,_that.protection,_that.protecting);case _:
  return null;

}
}

}

/// @nodoc


class _ConversionView implements ConversionView {
  const _ConversionView({required this.phase, this.plan, this.progress, this.failure, this.protection, this.protecting = false});
  

@override final  ConversionPhase phase;
@override final  ConversionPlan? plan;
@override final  double? progress;
@override final  ConversionFailure? failure;
@override final  NewItemProtection? protection;
@override@JsonKey() final  bool protecting;

/// Create a copy of ConversionView
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ConversionViewCopyWith<_ConversionView> get copyWith => __$ConversionViewCopyWithImpl<_ConversionView>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ConversionView&&(identical(other.phase, phase) || other.phase == phase)&&(identical(other.plan, plan) || other.plan == plan)&&(identical(other.progress, progress) || other.progress == progress)&&(identical(other.failure, failure) || other.failure == failure)&&(identical(other.protection, protection) || other.protection == protection)&&(identical(other.protecting, protecting) || other.protecting == protecting));
}


@override
int get hashCode {
    return Object.hash(runtimeType,phase,plan,progress,failure,protection,protecting);
}

@override
String toString() {
    return 'ConversionView(phase: $phase, plan: $plan, progress: $progress, failure: $failure, protection: $protection, protecting: $protecting)';
}


}

/// @nodoc
abstract mixin class _$ConversionViewCopyWith<$Res> implements $ConversionViewCopyWith<$Res> {
  factory _$ConversionViewCopyWith(_ConversionView value, $Res Function(_ConversionView) _then) = __$ConversionViewCopyWithImpl;
@override @useResult
$Res call({
 ConversionPhase phase, ConversionPlan? plan, double? progress, ConversionFailure? failure, NewItemProtection? protection, bool protecting
});


@override $ConversionPlanCopyWith<$Res>? get plan;

}
/// @nodoc
class __$ConversionViewCopyWithImpl<$Res>
    implements _$ConversionViewCopyWith<$Res> {
  __$ConversionViewCopyWithImpl(this._self, this._then);

  final _ConversionView _self;
  final $Res Function(_ConversionView) _then;

/// Create a copy of ConversionView
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? phase = null,Object? plan = freezed,Object? progress = freezed,Object? failure = freezed,Object? protection = freezed,Object? protecting = null,}) {
  return _then(_ConversionView(
phase: null == phase ? _self.phase : phase // ignore: cast_nullable_to_non_nullable
as ConversionPhase,plan: freezed == plan ? _self.plan : plan // ignore: cast_nullable_to_non_nullable
as ConversionPlan?,progress: freezed == progress ? _self.progress : progress // ignore: cast_nullable_to_non_nullable
as double?,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as ConversionFailure?,protection: freezed == protection ? _self.protection : protection // ignore: cast_nullable_to_non_nullable
as NewItemProtection?,protecting: null == protecting ? _self.protecting : protecting // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

/// Create a copy of ConversionView
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ConversionPlanCopyWith<$Res>? get plan {
    if (_self.plan == null) {
    return null;
  }

  return $ConversionPlanCopyWith<$Res>(_self.plan!, (value) {
    return _then(_self.copyWith(plan: value));
  });
}
}

// dart format on
