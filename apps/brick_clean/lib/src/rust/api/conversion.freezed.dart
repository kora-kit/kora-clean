// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'conversion.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CleanConversionReport {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CleanConversionReport);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'CleanConversionReport()';
}


}

/// @nodoc
class $CleanConversionReportCopyWith<$Res>  {
$CleanConversionReportCopyWith(CleanConversionReport _, $Res Function(CleanConversionReport) __);
}


/// Adds pattern-matching-related methods to [CleanConversionReport].
extension CleanConversionReportPatterns on CleanConversionReport {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( CleanConversionReport_Written value)?  written,TResult Function( CleanConversionReport_Failed value)?  failed,required TResult orElse(),}){
final _that = this;
switch (_that) {
case CleanConversionReport_Written() when written != null:
return written(_that);case CleanConversionReport_Failed() when failed != null:
return failed(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( CleanConversionReport_Written value)  written,required TResult Function( CleanConversionReport_Failed value)  failed,}){
final _that = this;
switch (_that) {
case CleanConversionReport_Written():
return written(_that);case CleanConversionReport_Failed():
return failed(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( CleanConversionReport_Written value)?  written,TResult? Function( CleanConversionReport_Failed value)?  failed,}){
final _that = this;
switch (_that) {
case CleanConversionReport_Written() when written != null:
return written(_that);case CleanConversionReport_Failed() when failed != null:
return failed(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( String platformId,  PlatformInt64 byteSize)?  written,TResult Function( String code)?  failed,required TResult orElse(),}) {final _that = this;
switch (_that) {
case CleanConversionReport_Written() when written != null:
return written(_that.platformId,_that.byteSize);case CleanConversionReport_Failed() when failed != null:
return failed(_that.code);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( String platformId,  PlatformInt64 byteSize)  written,required TResult Function( String code)  failed,}) {final _that = this;
switch (_that) {
case CleanConversionReport_Written():
return written(_that.platformId,_that.byteSize);case CleanConversionReport_Failed():
return failed(_that.code);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( String platformId,  PlatformInt64 byteSize)?  written,TResult? Function( String code)?  failed,}) {final _that = this;
switch (_that) {
case CleanConversionReport_Written() when written != null:
return written(_that.platformId,_that.byteSize);case CleanConversionReport_Failed() when failed != null:
return failed(_that.code);case _:
  return null;

}
}

}

/// @nodoc


class CleanConversionReport_Written extends CleanConversionReport {
  const CleanConversionReport_Written({required this.platformId, required this.byteSize}): super._();
  

 final  String platformId;
 final  PlatformInt64 byteSize;

/// Create a copy of CleanConversionReport
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CleanConversionReport_WrittenCopyWith<CleanConversionReport_Written> get copyWith => _$CleanConversionReport_WrittenCopyWithImpl<CleanConversionReport_Written>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CleanConversionReport_Written&&(identical(other.platformId, platformId) || other.platformId == platformId)&&(identical(other.byteSize, byteSize) || other.byteSize == byteSize));
}


@override
int get hashCode {
    return Object.hash(runtimeType,platformId,byteSize);
}

@override
String toString() {
    return 'CleanConversionReport.written(platformId: $platformId, byteSize: $byteSize)';
}


}

/// @nodoc
abstract mixin class $CleanConversionReport_WrittenCopyWith<$Res> implements $CleanConversionReportCopyWith<$Res> {
  factory $CleanConversionReport_WrittenCopyWith(CleanConversionReport_Written value, $Res Function(CleanConversionReport_Written) _then) = _$CleanConversionReport_WrittenCopyWithImpl;
@useResult
$Res call({
 String platformId, PlatformInt64 byteSize
});




}
/// @nodoc
class _$CleanConversionReport_WrittenCopyWithImpl<$Res>
    implements $CleanConversionReport_WrittenCopyWith<$Res> {
  _$CleanConversionReport_WrittenCopyWithImpl(this._self, this._then);

  final CleanConversionReport_Written _self;
  final $Res Function(CleanConversionReport_Written) _then;

/// Create a copy of CleanConversionReport
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? platformId = null,Object? byteSize = null,}) {
  return _then(CleanConversionReport_Written(
platformId: null == platformId ? _self.platformId : platformId // ignore: cast_nullable_to_non_nullable
as String,byteSize: null == byteSize ? _self.byteSize : byteSize // ignore: cast_nullable_to_non_nullable
as PlatformInt64,
  ));
}


}

/// @nodoc


class CleanConversionReport_Failed extends CleanConversionReport {
  const CleanConversionReport_Failed({required this.code}): super._();
  

 final  String code;

/// Create a copy of CleanConversionReport
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CleanConversionReport_FailedCopyWith<CleanConversionReport_Failed> get copyWith => _$CleanConversionReport_FailedCopyWithImpl<CleanConversionReport_Failed>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CleanConversionReport_Failed&&(identical(other.code, code) || other.code == code));
}


@override
int get hashCode {
    return Object.hash(runtimeType,code);
}

@override
String toString() {
    return 'CleanConversionReport.failed(code: $code)';
}


}

/// @nodoc
abstract mixin class $CleanConversionReport_FailedCopyWith<$Res> implements $CleanConversionReportCopyWith<$Res> {
  factory $CleanConversionReport_FailedCopyWith(CleanConversionReport_Failed value, $Res Function(CleanConversionReport_Failed) _then) = _$CleanConversionReport_FailedCopyWithImpl;
@useResult
$Res call({
 String code
});




}
/// @nodoc
class _$CleanConversionReport_FailedCopyWithImpl<$Res>
    implements $CleanConversionReport_FailedCopyWith<$Res> {
  _$CleanConversionReport_FailedCopyWithImpl(this._self, this._then);

  final CleanConversionReport_Failed _self;
  final $Res Function(CleanConversionReport_Failed) _then;

/// Create a copy of CleanConversionReport
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? code = null,}) {
  return _then(CleanConversionReport_Failed(
code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
