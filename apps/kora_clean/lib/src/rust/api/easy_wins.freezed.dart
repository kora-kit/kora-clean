// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'easy_wins.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CleanScanInput {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CleanScanInput);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'CleanScanInput()';
}


}

/// @nodoc
class $CleanScanInputCopyWith<$Res>  {
$CleanScanInputCopyWith(CleanScanInput _, $Res Function(CleanScanInput) __);
}


/// Adds pattern-matching-related methods to [CleanScanInput].
extension CleanScanInputPatterns on CleanScanInput {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( CleanScanInput_Chunk value)?  chunk,TResult Function( CleanScanInput_CompareChunk value)?  compareChunk,TResult Function( CleanScanInput_Preview value)?  preview,TResult Function( CleanScanInput_Unreadable value)?  unreadable,TResult Function( CleanScanInput_Changed value)?  changed,required TResult orElse(),}){
final _that = this;
switch (_that) {
case CleanScanInput_Chunk() when chunk != null:
return chunk(_that);case CleanScanInput_CompareChunk() when compareChunk != null:
return compareChunk(_that);case CleanScanInput_Preview() when preview != null:
return preview(_that);case CleanScanInput_Unreadable() when unreadable != null:
return unreadable(_that);case CleanScanInput_Changed() when changed != null:
return changed(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( CleanScanInput_Chunk value)  chunk,required TResult Function( CleanScanInput_CompareChunk value)  compareChunk,required TResult Function( CleanScanInput_Preview value)  preview,required TResult Function( CleanScanInput_Unreadable value)  unreadable,required TResult Function( CleanScanInput_Changed value)  changed,}){
final _that = this;
switch (_that) {
case CleanScanInput_Chunk():
return chunk(_that);case CleanScanInput_CompareChunk():
return compareChunk(_that);case CleanScanInput_Preview():
return preview(_that);case CleanScanInput_Unreadable():
return unreadable(_that);case CleanScanInput_Changed():
return changed(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( CleanScanInput_Chunk value)?  chunk,TResult? Function( CleanScanInput_CompareChunk value)?  compareChunk,TResult? Function( CleanScanInput_Preview value)?  preview,TResult? Function( CleanScanInput_Unreadable value)?  unreadable,TResult? Function( CleanScanInput_Changed value)?  changed,}){
final _that = this;
switch (_that) {
case CleanScanInput_Chunk() when chunk != null:
return chunk(_that);case CleanScanInput_CompareChunk() when compareChunk != null:
return compareChunk(_that);case CleanScanInput_Preview() when preview != null:
return preview(_that);case CleanScanInput_Unreadable() when unreadable != null:
return unreadable(_that);case CleanScanInput_Changed() when changed != null:
return changed(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( CleanPartChunk at,  Uint8List bytes)?  chunk,TResult Function( CleanPartChunk at,  Uint8List bytes,  Uint8List referenceBytes)?  compareChunk,TResult Function( int frame,  int width,  int height,  CleanPixelLayout layout,  Uint8List pixels)?  preview,TResult Function()?  unreadable,TResult Function()?  changed,required TResult orElse(),}) {final _that = this;
switch (_that) {
case CleanScanInput_Chunk() when chunk != null:
return chunk(_that.at,_that.bytes);case CleanScanInput_CompareChunk() when compareChunk != null:
return compareChunk(_that.at,_that.bytes,_that.referenceBytes);case CleanScanInput_Preview() when preview != null:
return preview(_that.frame,_that.width,_that.height,_that.layout,_that.pixels);case CleanScanInput_Unreadable() when unreadable != null:
return unreadable();case CleanScanInput_Changed() when changed != null:
return changed();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( CleanPartChunk at,  Uint8List bytes)  chunk,required TResult Function( CleanPartChunk at,  Uint8List bytes,  Uint8List referenceBytes)  compareChunk,required TResult Function( int frame,  int width,  int height,  CleanPixelLayout layout,  Uint8List pixels)  preview,required TResult Function()  unreadable,required TResult Function()  changed,}) {final _that = this;
switch (_that) {
case CleanScanInput_Chunk():
return chunk(_that.at,_that.bytes);case CleanScanInput_CompareChunk():
return compareChunk(_that.at,_that.bytes,_that.referenceBytes);case CleanScanInput_Preview():
return preview(_that.frame,_that.width,_that.height,_that.layout,_that.pixels);case CleanScanInput_Unreadable():
return unreadable();case CleanScanInput_Changed():
return changed();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( CleanPartChunk at,  Uint8List bytes)?  chunk,TResult? Function( CleanPartChunk at,  Uint8List bytes,  Uint8List referenceBytes)?  compareChunk,TResult? Function( int frame,  int width,  int height,  CleanPixelLayout layout,  Uint8List pixels)?  preview,TResult? Function()?  unreadable,TResult? Function()?  changed,}) {final _that = this;
switch (_that) {
case CleanScanInput_Chunk() when chunk != null:
return chunk(_that.at,_that.bytes);case CleanScanInput_CompareChunk() when compareChunk != null:
return compareChunk(_that.at,_that.bytes,_that.referenceBytes);case CleanScanInput_Preview() when preview != null:
return preview(_that.frame,_that.width,_that.height,_that.layout,_that.pixels);case CleanScanInput_Unreadable() when unreadable != null:
return unreadable();case CleanScanInput_Changed() when changed != null:
return changed();case _:
  return null;

}
}

}

/// @nodoc


class CleanScanInput_Chunk extends CleanScanInput {
  const CleanScanInput_Chunk({required this.at, required this.bytes}): super._();
  

 final  CleanPartChunk at;
 final  Uint8List bytes;

/// Create a copy of CleanScanInput
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CleanScanInput_ChunkCopyWith<CleanScanInput_Chunk> get copyWith => _$CleanScanInput_ChunkCopyWithImpl<CleanScanInput_Chunk>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CleanScanInput_Chunk&&(identical(other.at, at) || other.at == at)&&const DeepCollectionEquality().equals(other.bytes, bytes));
}


@override
int get hashCode {
    return Object.hash(runtimeType,at,const DeepCollectionEquality().hash(bytes));
}

@override
String toString() {
    return 'CleanScanInput.chunk(at: $at, bytes: $bytes)';
}


}

/// @nodoc
abstract mixin class $CleanScanInput_ChunkCopyWith<$Res> implements $CleanScanInputCopyWith<$Res> {
  factory $CleanScanInput_ChunkCopyWith(CleanScanInput_Chunk value, $Res Function(CleanScanInput_Chunk) _then) = _$CleanScanInput_ChunkCopyWithImpl;
@useResult
$Res call({
 CleanPartChunk at, Uint8List bytes
});




}
/// @nodoc
class _$CleanScanInput_ChunkCopyWithImpl<$Res>
    implements $CleanScanInput_ChunkCopyWith<$Res> {
  _$CleanScanInput_ChunkCopyWithImpl(this._self, this._then);

  final CleanScanInput_Chunk _self;
  final $Res Function(CleanScanInput_Chunk) _then;

/// Create a copy of CleanScanInput
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? at = null,Object? bytes = null,}) {
  return _then(CleanScanInput_Chunk(
at: null == at ? _self.at : at // ignore: cast_nullable_to_non_nullable
as CleanPartChunk,bytes: null == bytes ? _self.bytes : bytes // ignore: cast_nullable_to_non_nullable
as Uint8List,
  ));
}


}

/// @nodoc


class CleanScanInput_CompareChunk extends CleanScanInput {
  const CleanScanInput_CompareChunk({required this.at, required this.bytes, required this.referenceBytes}): super._();
  

 final  CleanPartChunk at;
 final  Uint8List bytes;
 final  Uint8List referenceBytes;

/// Create a copy of CleanScanInput
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CleanScanInput_CompareChunkCopyWith<CleanScanInput_CompareChunk> get copyWith => _$CleanScanInput_CompareChunkCopyWithImpl<CleanScanInput_CompareChunk>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CleanScanInput_CompareChunk&&(identical(other.at, at) || other.at == at)&&const DeepCollectionEquality().equals(other.bytes, bytes)&&const DeepCollectionEquality().equals(other.referenceBytes, referenceBytes));
}


@override
int get hashCode {
    return Object.hash(runtimeType,at,const DeepCollectionEquality().hash(bytes),const DeepCollectionEquality().hash(referenceBytes));
}

@override
String toString() {
    return 'CleanScanInput.compareChunk(at: $at, bytes: $bytes, referenceBytes: $referenceBytes)';
}


}

/// @nodoc
abstract mixin class $CleanScanInput_CompareChunkCopyWith<$Res> implements $CleanScanInputCopyWith<$Res> {
  factory $CleanScanInput_CompareChunkCopyWith(CleanScanInput_CompareChunk value, $Res Function(CleanScanInput_CompareChunk) _then) = _$CleanScanInput_CompareChunkCopyWithImpl;
@useResult
$Res call({
 CleanPartChunk at, Uint8List bytes, Uint8List referenceBytes
});




}
/// @nodoc
class _$CleanScanInput_CompareChunkCopyWithImpl<$Res>
    implements $CleanScanInput_CompareChunkCopyWith<$Res> {
  _$CleanScanInput_CompareChunkCopyWithImpl(this._self, this._then);

  final CleanScanInput_CompareChunk _self;
  final $Res Function(CleanScanInput_CompareChunk) _then;

/// Create a copy of CleanScanInput
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? at = null,Object? bytes = null,Object? referenceBytes = null,}) {
  return _then(CleanScanInput_CompareChunk(
at: null == at ? _self.at : at // ignore: cast_nullable_to_non_nullable
as CleanPartChunk,bytes: null == bytes ? _self.bytes : bytes // ignore: cast_nullable_to_non_nullable
as Uint8List,referenceBytes: null == referenceBytes ? _self.referenceBytes : referenceBytes // ignore: cast_nullable_to_non_nullable
as Uint8List,
  ));
}


}

/// @nodoc


class CleanScanInput_Preview extends CleanScanInput {
  const CleanScanInput_Preview({required this.frame, required this.width, required this.height, required this.layout, required this.pixels}): super._();
  

 final  int frame;
 final  int width;
 final  int height;
 final  CleanPixelLayout layout;
 final  Uint8List pixels;

/// Create a copy of CleanScanInput
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CleanScanInput_PreviewCopyWith<CleanScanInput_Preview> get copyWith => _$CleanScanInput_PreviewCopyWithImpl<CleanScanInput_Preview>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CleanScanInput_Preview&&(identical(other.frame, frame) || other.frame == frame)&&(identical(other.width, width) || other.width == width)&&(identical(other.height, height) || other.height == height)&&(identical(other.layout, layout) || other.layout == layout)&&const DeepCollectionEquality().equals(other.pixels, pixels));
}


@override
int get hashCode {
    return Object.hash(runtimeType,frame,width,height,layout,const DeepCollectionEquality().hash(pixels));
}

@override
String toString() {
    return 'CleanScanInput.preview(frame: $frame, width: $width, height: $height, layout: $layout, pixels: $pixels)';
}


}

/// @nodoc
abstract mixin class $CleanScanInput_PreviewCopyWith<$Res> implements $CleanScanInputCopyWith<$Res> {
  factory $CleanScanInput_PreviewCopyWith(CleanScanInput_Preview value, $Res Function(CleanScanInput_Preview) _then) = _$CleanScanInput_PreviewCopyWithImpl;
@useResult
$Res call({
 int frame, int width, int height, CleanPixelLayout layout, Uint8List pixels
});




}
/// @nodoc
class _$CleanScanInput_PreviewCopyWithImpl<$Res>
    implements $CleanScanInput_PreviewCopyWith<$Res> {
  _$CleanScanInput_PreviewCopyWithImpl(this._self, this._then);

  final CleanScanInput_Preview _self;
  final $Res Function(CleanScanInput_Preview) _then;

/// Create a copy of CleanScanInput
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? frame = null,Object? width = null,Object? height = null,Object? layout = null,Object? pixels = null,}) {
  return _then(CleanScanInput_Preview(
frame: null == frame ? _self.frame : frame // ignore: cast_nullable_to_non_nullable
as int,width: null == width ? _self.width : width // ignore: cast_nullable_to_non_nullable
as int,height: null == height ? _self.height : height // ignore: cast_nullable_to_non_nullable
as int,layout: null == layout ? _self.layout : layout // ignore: cast_nullable_to_non_nullable
as CleanPixelLayout,pixels: null == pixels ? _self.pixels : pixels // ignore: cast_nullable_to_non_nullable
as Uint8List,
  ));
}


}

/// @nodoc


class CleanScanInput_Unreadable extends CleanScanInput {
  const CleanScanInput_Unreadable(): super._();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CleanScanInput_Unreadable);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'CleanScanInput.unreadable()';
}


}




/// @nodoc


class CleanScanInput_Changed extends CleanScanInput {
  const CleanScanInput_Changed(): super._();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CleanScanInput_Changed);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'CleanScanInput.changed()';
}


}




/// @nodoc
mixin _$CleanScanWork {

 String get assetId; String get platformId;
/// Create a copy of CleanScanWork
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CleanScanWorkCopyWith<CleanScanWork> get copyWith => _$CleanScanWorkCopyWithImpl<CleanScanWork>(this as CleanScanWork, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as CleanScanWork;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CleanScanWork&&(identical(other.assetId, _this.assetId) || other.assetId == _this.assetId)&&(identical(other.platformId, _this.platformId) || other.platformId == _this.platformId));
}


@override
int get hashCode {
  final _this = this as CleanScanWork;
  return Object.hash(runtimeType,_this.assetId,_this.platformId);
}

@override
String toString() {
  final _this = this as CleanScanWork;
  return 'CleanScanWork(assetId: ${_this.assetId}, platformId: ${_this.platformId})';
}


}

/// @nodoc
abstract mixin class $CleanScanWorkCopyWith<$Res>  {
  factory $CleanScanWorkCopyWith(CleanScanWork value, $Res Function(CleanScanWork) _then) = _$CleanScanWorkCopyWithImpl;
@useResult
$Res call({
 String assetId, String platformId
});




}
/// @nodoc
class _$CleanScanWorkCopyWithImpl<$Res>
    implements $CleanScanWorkCopyWith<$Res> {
  _$CleanScanWorkCopyWithImpl(this._self, this._then);

  final CleanScanWork _self;
  final $Res Function(CleanScanWork) _then;

/// Create a copy of CleanScanWork
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? assetId = null,Object? platformId = null,}) {
  return _then(_self.copyWith(
assetId: null == assetId ? _self.assetId : assetId // ignore: cast_nullable_to_non_nullable
as String,platformId: null == platformId ? _self.platformId : platformId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [CleanScanWork].
extension CleanScanWorkPatterns on CleanScanWork {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( CleanScanWork_Hash value)?  hash,TResult Function( CleanScanWork_Compare value)?  compare,TResult Function( CleanScanWork_Preview value)?  preview,required TResult orElse(),}){
final _that = this;
switch (_that) {
case CleanScanWork_Hash() when hash != null:
return hash(_that);case CleanScanWork_Compare() when compare != null:
return compare(_that);case CleanScanWork_Preview() when preview != null:
return preview(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( CleanScanWork_Hash value)  hash,required TResult Function( CleanScanWork_Compare value)  compare,required TResult Function( CleanScanWork_Preview value)  preview,}){
final _that = this;
switch (_that) {
case CleanScanWork_Hash():
return hash(_that);case CleanScanWork_Compare():
return compare(_that);case CleanScanWork_Preview():
return preview(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( CleanScanWork_Hash value)?  hash,TResult? Function( CleanScanWork_Compare value)?  compare,TResult? Function( CleanScanWork_Preview value)?  preview,}){
final _that = this;
switch (_that) {
case CleanScanWork_Hash() when hash != null:
return hash(_that);case CleanScanWork_Compare() when compare != null:
return compare(_that);case CleanScanWork_Preview() when preview != null:
return preview(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( String assetId,  String platformId,  int partCount)?  hash,TResult Function( String assetId,  String platformId,  String referenceId,  String referencePlatformId,  int partCount)?  compare,TResult Function( String assetId,  String platformId,  Uint32List frames)?  preview,required TResult orElse(),}) {final _that = this;
switch (_that) {
case CleanScanWork_Hash() when hash != null:
return hash(_that.assetId,_that.platformId,_that.partCount);case CleanScanWork_Compare() when compare != null:
return compare(_that.assetId,_that.platformId,_that.referenceId,_that.referencePlatformId,_that.partCount);case CleanScanWork_Preview() when preview != null:
return preview(_that.assetId,_that.platformId,_that.frames);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( String assetId,  String platformId,  int partCount)  hash,required TResult Function( String assetId,  String platformId,  String referenceId,  String referencePlatformId,  int partCount)  compare,required TResult Function( String assetId,  String platformId,  Uint32List frames)  preview,}) {final _that = this;
switch (_that) {
case CleanScanWork_Hash():
return hash(_that.assetId,_that.platformId,_that.partCount);case CleanScanWork_Compare():
return compare(_that.assetId,_that.platformId,_that.referenceId,_that.referencePlatformId,_that.partCount);case CleanScanWork_Preview():
return preview(_that.assetId,_that.platformId,_that.frames);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( String assetId,  String platformId,  int partCount)?  hash,TResult? Function( String assetId,  String platformId,  String referenceId,  String referencePlatformId,  int partCount)?  compare,TResult? Function( String assetId,  String platformId,  Uint32List frames)?  preview,}) {final _that = this;
switch (_that) {
case CleanScanWork_Hash() when hash != null:
return hash(_that.assetId,_that.platformId,_that.partCount);case CleanScanWork_Compare() when compare != null:
return compare(_that.assetId,_that.platformId,_that.referenceId,_that.referencePlatformId,_that.partCount);case CleanScanWork_Preview() when preview != null:
return preview(_that.assetId,_that.platformId,_that.frames);case _:
  return null;

}
}

}

/// @nodoc


class CleanScanWork_Hash extends CleanScanWork {
  const CleanScanWork_Hash({required this.assetId, required this.platformId, required this.partCount}): super._();
  

@override final  String assetId;
@override final  String platformId;
 final  int partCount;

/// Create a copy of CleanScanWork
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CleanScanWork_HashCopyWith<CleanScanWork_Hash> get copyWith => _$CleanScanWork_HashCopyWithImpl<CleanScanWork_Hash>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CleanScanWork_Hash&&(identical(other.assetId, assetId) || other.assetId == assetId)&&(identical(other.platformId, platformId) || other.platformId == platformId)&&(identical(other.partCount, partCount) || other.partCount == partCount));
}


@override
int get hashCode {
    return Object.hash(runtimeType,assetId,platformId,partCount);
}

@override
String toString() {
    return 'CleanScanWork.hash(assetId: $assetId, platformId: $platformId, partCount: $partCount)';
}


}

/// @nodoc
abstract mixin class $CleanScanWork_HashCopyWith<$Res> implements $CleanScanWorkCopyWith<$Res> {
  factory $CleanScanWork_HashCopyWith(CleanScanWork_Hash value, $Res Function(CleanScanWork_Hash) _then) = _$CleanScanWork_HashCopyWithImpl;
@override @useResult
$Res call({
 String assetId, String platformId, int partCount
});




}
/// @nodoc
class _$CleanScanWork_HashCopyWithImpl<$Res>
    implements $CleanScanWork_HashCopyWith<$Res> {
  _$CleanScanWork_HashCopyWithImpl(this._self, this._then);

  final CleanScanWork_Hash _self;
  final $Res Function(CleanScanWork_Hash) _then;

/// Create a copy of CleanScanWork
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? assetId = null,Object? platformId = null,Object? partCount = null,}) {
  return _then(CleanScanWork_Hash(
assetId: null == assetId ? _self.assetId : assetId // ignore: cast_nullable_to_non_nullable
as String,platformId: null == platformId ? _self.platformId : platformId // ignore: cast_nullable_to_non_nullable
as String,partCount: null == partCount ? _self.partCount : partCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class CleanScanWork_Compare extends CleanScanWork {
  const CleanScanWork_Compare({required this.assetId, required this.platformId, required this.referenceId, required this.referencePlatformId, required this.partCount}): super._();
  

@override final  String assetId;
@override final  String platformId;
 final  String referenceId;
 final  String referencePlatformId;
 final  int partCount;

/// Create a copy of CleanScanWork
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CleanScanWork_CompareCopyWith<CleanScanWork_Compare> get copyWith => _$CleanScanWork_CompareCopyWithImpl<CleanScanWork_Compare>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CleanScanWork_Compare&&(identical(other.assetId, assetId) || other.assetId == assetId)&&(identical(other.platformId, platformId) || other.platformId == platformId)&&(identical(other.referenceId, referenceId) || other.referenceId == referenceId)&&(identical(other.referencePlatformId, referencePlatformId) || other.referencePlatformId == referencePlatformId)&&(identical(other.partCount, partCount) || other.partCount == partCount));
}


@override
int get hashCode {
    return Object.hash(runtimeType,assetId,platformId,referenceId,referencePlatformId,partCount);
}

@override
String toString() {
    return 'CleanScanWork.compare(assetId: $assetId, platformId: $platformId, referenceId: $referenceId, referencePlatformId: $referencePlatformId, partCount: $partCount)';
}


}

/// @nodoc
abstract mixin class $CleanScanWork_CompareCopyWith<$Res> implements $CleanScanWorkCopyWith<$Res> {
  factory $CleanScanWork_CompareCopyWith(CleanScanWork_Compare value, $Res Function(CleanScanWork_Compare) _then) = _$CleanScanWork_CompareCopyWithImpl;
@override @useResult
$Res call({
 String assetId, String platformId, String referenceId, String referencePlatformId, int partCount
});




}
/// @nodoc
class _$CleanScanWork_CompareCopyWithImpl<$Res>
    implements $CleanScanWork_CompareCopyWith<$Res> {
  _$CleanScanWork_CompareCopyWithImpl(this._self, this._then);

  final CleanScanWork_Compare _self;
  final $Res Function(CleanScanWork_Compare) _then;

/// Create a copy of CleanScanWork
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? assetId = null,Object? platformId = null,Object? referenceId = null,Object? referencePlatformId = null,Object? partCount = null,}) {
  return _then(CleanScanWork_Compare(
assetId: null == assetId ? _self.assetId : assetId // ignore: cast_nullable_to_non_nullable
as String,platformId: null == platformId ? _self.platformId : platformId // ignore: cast_nullable_to_non_nullable
as String,referenceId: null == referenceId ? _self.referenceId : referenceId // ignore: cast_nullable_to_non_nullable
as String,referencePlatformId: null == referencePlatformId ? _self.referencePlatformId : referencePlatformId // ignore: cast_nullable_to_non_nullable
as String,partCount: null == partCount ? _self.partCount : partCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class CleanScanWork_Preview extends CleanScanWork {
  const CleanScanWork_Preview({required this.assetId, required this.platformId, required this.frames}): super._();
  

@override final  String assetId;
@override final  String platformId;
 final  Uint32List frames;

/// Create a copy of CleanScanWork
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CleanScanWork_PreviewCopyWith<CleanScanWork_Preview> get copyWith => _$CleanScanWork_PreviewCopyWithImpl<CleanScanWork_Preview>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CleanScanWork_Preview&&(identical(other.assetId, assetId) || other.assetId == assetId)&&(identical(other.platformId, platformId) || other.platformId == platformId)&&const DeepCollectionEquality().equals(other.frames, frames));
}


@override
int get hashCode {
    return Object.hash(runtimeType,assetId,platformId,const DeepCollectionEquality().hash(frames));
}

@override
String toString() {
    return 'CleanScanWork.preview(assetId: $assetId, platformId: $platformId, frames: $frames)';
}


}

/// @nodoc
abstract mixin class $CleanScanWork_PreviewCopyWith<$Res> implements $CleanScanWorkCopyWith<$Res> {
  factory $CleanScanWork_PreviewCopyWith(CleanScanWork_Preview value, $Res Function(CleanScanWork_Preview) _then) = _$CleanScanWork_PreviewCopyWithImpl;
@override @useResult
$Res call({
 String assetId, String platformId, Uint32List frames
});




}
/// @nodoc
class _$CleanScanWork_PreviewCopyWithImpl<$Res>
    implements $CleanScanWork_PreviewCopyWith<$Res> {
  _$CleanScanWork_PreviewCopyWithImpl(this._self, this._then);

  final CleanScanWork_Preview _self;
  final $Res Function(CleanScanWork_Preview) _then;

/// Create a copy of CleanScanWork
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? assetId = null,Object? platformId = null,Object? frames = null,}) {
  return _then(CleanScanWork_Preview(
assetId: null == assetId ? _self.assetId : assetId // ignore: cast_nullable_to_non_nullable
as String,platformId: null == platformId ? _self.platformId : platformId // ignore: cast_nullable_to_non_nullable
as String,frames: null == frames ? _self.frames : frames // ignore: cast_nullable_to_non_nullable
as Uint32List,
  ));
}


}

// dart format on
