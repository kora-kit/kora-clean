// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'duplicate_group.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$GroupMember {

 ReviewItem get item; Decision get suggested; Decision? get current;
/// Create a copy of GroupMember
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GroupMemberCopyWith<GroupMember> get copyWith => _$GroupMemberCopyWithImpl<GroupMember>(this as GroupMember, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as GroupMember;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GroupMember&&(identical(other.item, _this.item) || other.item == _this.item)&&(identical(other.suggested, _this.suggested) || other.suggested == _this.suggested)&&(identical(other.current, _this.current) || other.current == _this.current));
}


@override
int get hashCode {
  final _this = this as GroupMember;
  return Object.hash(runtimeType,_this.item,_this.suggested,_this.current);
}

@override
String toString() {
  final _this = this as GroupMember;
  return 'GroupMember(item: ${_this.item}, suggested: ${_this.suggested}, current: ${_this.current})';
}


}

/// @nodoc
abstract mixin class $GroupMemberCopyWith<$Res>  {
  factory $GroupMemberCopyWith(GroupMember value, $Res Function(GroupMember) _then) = _$GroupMemberCopyWithImpl;
@useResult
$Res call({
 ReviewItem item, Decision suggested, Decision? current
});


$ReviewItemCopyWith<$Res> get item;

}
/// @nodoc
class _$GroupMemberCopyWithImpl<$Res>
    implements $GroupMemberCopyWith<$Res> {
  _$GroupMemberCopyWithImpl(this._self, this._then);

  final GroupMember _self;
  final $Res Function(GroupMember) _then;

/// Create a copy of GroupMember
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? item = null,Object? suggested = null,Object? current = freezed,}) {
  return _then(GroupMember(
item: null == item ? _self.item : item // ignore: cast_nullable_to_non_nullable
as ReviewItem,suggested: null == suggested ? _self.suggested : suggested // ignore: cast_nullable_to_non_nullable
as Decision,current: freezed == current ? _self.current : current // ignore: cast_nullable_to_non_nullable
as Decision?,
  ));
}
/// Create a copy of GroupMember
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ReviewItemCopyWith<$Res> get item {
  
  return $ReviewItemCopyWith<$Res>(_self.item, (value) {
    return _then(_self.copyWith(item: value));
  });
}
}


/// Adds pattern-matching-related methods to [GroupMember].
extension GroupMemberPatterns on GroupMember {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GroupMember value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GroupMember() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GroupMember value)  $default,){
final _that = this;
switch (_that) {
case _GroupMember():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GroupMember value)?  $default,){
final _that = this;
switch (_that) {
case _GroupMember() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( ReviewItem item,  Decision suggested,  Decision? current)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GroupMember() when $default != null:
return $default(_that.item,_that.suggested,_that.current);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( ReviewItem item,  Decision suggested,  Decision? current)  $default,) {final _that = this;
switch (_that) {
case _GroupMember():
return $default(_that.item,_that.suggested,_that.current);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( ReviewItem item,  Decision suggested,  Decision? current)?  $default,) {final _that = this;
switch (_that) {
case _GroupMember() when $default != null:
return $default(_that.item,_that.suggested,_that.current);case _:
  return null;

}
}

}

/// @nodoc


class _GroupMember implements GroupMember {
  const _GroupMember({required this.item, required this.suggested, this.current});
  

@override final  ReviewItem item;
@override final  Decision suggested;
@override final  Decision? current;

/// Create a copy of GroupMember
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GroupMemberCopyWith<_GroupMember> get copyWith => __$GroupMemberCopyWithImpl<_GroupMember>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _GroupMember&&(identical(other.item, item) || other.item == item)&&(identical(other.suggested, suggested) || other.suggested == suggested)&&(identical(other.current, current) || other.current == current));
}


@override
int get hashCode {
    return Object.hash(runtimeType,item,suggested,current);
}

@override
String toString() {
    return 'GroupMember(item: $item, suggested: $suggested, current: $current)';
}


}

/// @nodoc
abstract mixin class _$GroupMemberCopyWith<$Res> implements $GroupMemberCopyWith<$Res> {
  factory _$GroupMemberCopyWith(_GroupMember value, $Res Function(_GroupMember) _then) = __$GroupMemberCopyWithImpl;
@override @useResult
$Res call({
 ReviewItem item, Decision suggested, Decision? current
});


@override $ReviewItemCopyWith<$Res> get item;

}
/// @nodoc
class __$GroupMemberCopyWithImpl<$Res>
    implements _$GroupMemberCopyWith<$Res> {
  __$GroupMemberCopyWithImpl(this._self, this._then);

  final _GroupMember _self;
  final $Res Function(_GroupMember) _then;

/// Create a copy of GroupMember
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? item = null,Object? suggested = null,Object? current = freezed,}) {
  return _then(_GroupMember(
item: null == item ? _self.item : item // ignore: cast_nullable_to_non_nullable
as ReviewItem,suggested: null == suggested ? _self.suggested : suggested // ignore: cast_nullable_to_non_nullable
as Decision,current: freezed == current ? _self.current : current // ignore: cast_nullable_to_non_nullable
as Decision?,
  ));
}

/// Create a copy of GroupMember
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ReviewItemCopyWith<$Res> get item {
  
  return $ReviewItemCopyWith<$Res>(_self.item, (value) {
    return _then(_self.copyWith(item: value));
  });
}
}

/// @nodoc
mixin _$DuplicateGroup {

 String get groupId; List<GroupMember> get members; int get reclaimableBytes; String? get bestShot;
/// Create a copy of DuplicateGroup
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DuplicateGroupCopyWith<DuplicateGroup> get copyWith => _$DuplicateGroupCopyWithImpl<DuplicateGroup>(this as DuplicateGroup, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as DuplicateGroup;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DuplicateGroup&&(identical(other.groupId, _this.groupId) || other.groupId == _this.groupId)&&const DeepCollectionEquality().equals(other.members, _this.members)&&(identical(other.reclaimableBytes, _this.reclaimableBytes) || other.reclaimableBytes == _this.reclaimableBytes)&&(identical(other.bestShot, _this.bestShot) || other.bestShot == _this.bestShot));
}


@override
int get hashCode {
  final _this = this as DuplicateGroup;
  return Object.hash(runtimeType,_this.groupId,const DeepCollectionEquality().hash(_this.members),_this.reclaimableBytes,_this.bestShot);
}

@override
String toString() {
  final _this = this as DuplicateGroup;
  return 'DuplicateGroup(groupId: ${_this.groupId}, members: ${_this.members}, reclaimableBytes: ${_this.reclaimableBytes}, bestShot: ${_this.bestShot})';
}


}

/// @nodoc
abstract mixin class $DuplicateGroupCopyWith<$Res>  {
  factory $DuplicateGroupCopyWith(DuplicateGroup value, $Res Function(DuplicateGroup) _then) = _$DuplicateGroupCopyWithImpl;
@useResult
$Res call({
 String groupId, List<GroupMember> members, int reclaimableBytes, String? bestShot
});




}
/// @nodoc
class _$DuplicateGroupCopyWithImpl<$Res>
    implements $DuplicateGroupCopyWith<$Res> {
  _$DuplicateGroupCopyWithImpl(this._self, this._then);

  final DuplicateGroup _self;
  final $Res Function(DuplicateGroup) _then;

/// Create a copy of DuplicateGroup
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? groupId = null,Object? members = null,Object? reclaimableBytes = null,Object? bestShot = freezed,}) {
  return _then(DuplicateGroup(
groupId: null == groupId ? _self.groupId : groupId // ignore: cast_nullable_to_non_nullable
as String,members: null == members ? _self.members : members // ignore: cast_nullable_to_non_nullable
as List<GroupMember>,reclaimableBytes: null == reclaimableBytes ? _self.reclaimableBytes : reclaimableBytes // ignore: cast_nullable_to_non_nullable
as int,bestShot: freezed == bestShot ? _self.bestShot : bestShot // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [DuplicateGroup].
extension DuplicateGroupPatterns on DuplicateGroup {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DuplicateGroup value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DuplicateGroup() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DuplicateGroup value)  $default,){
final _that = this;
switch (_that) {
case _DuplicateGroup():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DuplicateGroup value)?  $default,){
final _that = this;
switch (_that) {
case _DuplicateGroup() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String groupId,  List<GroupMember> members,  int reclaimableBytes,  String? bestShot)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DuplicateGroup() when $default != null:
return $default(_that.groupId,_that.members,_that.reclaimableBytes,_that.bestShot);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String groupId,  List<GroupMember> members,  int reclaimableBytes,  String? bestShot)  $default,) {final _that = this;
switch (_that) {
case _DuplicateGroup():
return $default(_that.groupId,_that.members,_that.reclaimableBytes,_that.bestShot);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String groupId,  List<GroupMember> members,  int reclaimableBytes,  String? bestShot)?  $default,) {final _that = this;
switch (_that) {
case _DuplicateGroup() when $default != null:
return $default(_that.groupId,_that.members,_that.reclaimableBytes,_that.bestShot);case _:
  return null;

}
}

}

/// @nodoc


class _DuplicateGroup implements DuplicateGroup {
  const _DuplicateGroup({required this.groupId, required  List<GroupMember> members, required this.reclaimableBytes, this.bestShot}): _members = members;
  

@override final  String groupId;
 final  List<GroupMember> _members;
@override List<GroupMember> get members {
  if (_members is EqualUnmodifiableListView) return _members;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_members);
}

@override final  int reclaimableBytes;
@override final  String? bestShot;

/// Create a copy of DuplicateGroup
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DuplicateGroupCopyWith<_DuplicateGroup> get copyWith => __$DuplicateGroupCopyWithImpl<_DuplicateGroup>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DuplicateGroup&&(identical(other.groupId, groupId) || other.groupId == groupId)&&const DeepCollectionEquality().equals(other.members, _members)&&(identical(other.reclaimableBytes, reclaimableBytes) || other.reclaimableBytes == reclaimableBytes)&&(identical(other.bestShot, bestShot) || other.bestShot == bestShot));
}


@override
int get hashCode {
    return Object.hash(runtimeType,groupId,const DeepCollectionEquality().hash(_members),reclaimableBytes,bestShot);
}

@override
String toString() {
    return 'DuplicateGroup(groupId: $groupId, members: $members, reclaimableBytes: $reclaimableBytes, bestShot: $bestShot)';
}


}

/// @nodoc
abstract mixin class _$DuplicateGroupCopyWith<$Res> implements $DuplicateGroupCopyWith<$Res> {
  factory _$DuplicateGroupCopyWith(_DuplicateGroup value, $Res Function(_DuplicateGroup) _then) = __$DuplicateGroupCopyWithImpl;
@override @useResult
$Res call({
 String groupId, List<GroupMember> members, int reclaimableBytes, String? bestShot
});




}
/// @nodoc
class __$DuplicateGroupCopyWithImpl<$Res>
    implements _$DuplicateGroupCopyWith<$Res> {
  __$DuplicateGroupCopyWithImpl(this._self, this._then);

  final _DuplicateGroup _self;
  final $Res Function(_DuplicateGroup) _then;

/// Create a copy of DuplicateGroup
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? groupId = null,Object? members = null,Object? reclaimableBytes = null,Object? bestShot = freezed,}) {
  return _then(_DuplicateGroup(
groupId: null == groupId ? _self.groupId : groupId // ignore: cast_nullable_to_non_nullable
as String,members: null == members ? _self._members : members // ignore: cast_nullable_to_non_nullable
as List<GroupMember>,reclaimableBytes: null == reclaimableBytes ? _self.reclaimableBytes : reclaimableBytes // ignore: cast_nullable_to_non_nullable
as int,bestShot: freezed == bestShot ? _self.bestShot : bestShot // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc
mixin _$DuplicateList {

 List<DuplicateGroup> get groups; int get notScanned;
/// Create a copy of DuplicateList
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DuplicateListCopyWith<DuplicateList> get copyWith => _$DuplicateListCopyWithImpl<DuplicateList>(this as DuplicateList, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as DuplicateList;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DuplicateList&&const DeepCollectionEquality().equals(other.groups, _this.groups)&&(identical(other.notScanned, _this.notScanned) || other.notScanned == _this.notScanned));
}


@override
int get hashCode {
  final _this = this as DuplicateList;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.groups),_this.notScanned);
}

@override
String toString() {
  final _this = this as DuplicateList;
  return 'DuplicateList(groups: ${_this.groups}, notScanned: ${_this.notScanned})';
}


}

/// @nodoc
abstract mixin class $DuplicateListCopyWith<$Res>  {
  factory $DuplicateListCopyWith(DuplicateList value, $Res Function(DuplicateList) _then) = _$DuplicateListCopyWithImpl;
@useResult
$Res call({
 List<DuplicateGroup> groups, int notScanned
});




}
/// @nodoc
class _$DuplicateListCopyWithImpl<$Res>
    implements $DuplicateListCopyWith<$Res> {
  _$DuplicateListCopyWithImpl(this._self, this._then);

  final DuplicateList _self;
  final $Res Function(DuplicateList) _then;

/// Create a copy of DuplicateList
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? groups = null,Object? notScanned = null,}) {
  return _then(DuplicateList(
groups: null == groups ? _self.groups : groups // ignore: cast_nullable_to_non_nullable
as List<DuplicateGroup>,notScanned: null == notScanned ? _self.notScanned : notScanned // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [DuplicateList].
extension DuplicateListPatterns on DuplicateList {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DuplicateList value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DuplicateList() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DuplicateList value)  $default,){
final _that = this;
switch (_that) {
case _DuplicateList():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DuplicateList value)?  $default,){
final _that = this;
switch (_that) {
case _DuplicateList() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<DuplicateGroup> groups,  int notScanned)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DuplicateList() when $default != null:
return $default(_that.groups,_that.notScanned);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<DuplicateGroup> groups,  int notScanned)  $default,) {final _that = this;
switch (_that) {
case _DuplicateList():
return $default(_that.groups,_that.notScanned);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<DuplicateGroup> groups,  int notScanned)?  $default,) {final _that = this;
switch (_that) {
case _DuplicateList() when $default != null:
return $default(_that.groups,_that.notScanned);case _:
  return null;

}
}

}

/// @nodoc


class _DuplicateList implements DuplicateList {
  const _DuplicateList({required  List<DuplicateGroup> groups, required this.notScanned}): _groups = groups;
  

 final  List<DuplicateGroup> _groups;
@override List<DuplicateGroup> get groups {
  if (_groups is EqualUnmodifiableListView) return _groups;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_groups);
}

@override final  int notScanned;

/// Create a copy of DuplicateList
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DuplicateListCopyWith<_DuplicateList> get copyWith => __$DuplicateListCopyWithImpl<_DuplicateList>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DuplicateList&&const DeepCollectionEquality().equals(other.groups, _groups)&&(identical(other.notScanned, notScanned) || other.notScanned == notScanned));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_groups),notScanned);
}

@override
String toString() {
    return 'DuplicateList(groups: $groups, notScanned: $notScanned)';
}


}

/// @nodoc
abstract mixin class _$DuplicateListCopyWith<$Res> implements $DuplicateListCopyWith<$Res> {
  factory _$DuplicateListCopyWith(_DuplicateList value, $Res Function(_DuplicateList) _then) = __$DuplicateListCopyWithImpl;
@override @useResult
$Res call({
 List<DuplicateGroup> groups, int notScanned
});




}
/// @nodoc
class __$DuplicateListCopyWithImpl<$Res>
    implements _$DuplicateListCopyWith<$Res> {
  __$DuplicateListCopyWithImpl(this._self, this._then);

  final _DuplicateList _self;
  final $Res Function(_DuplicateList) _then;

/// Create a copy of DuplicateList
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? groups = null,Object? notScanned = null,}) {
  return _then(_DuplicateList(
groups: null == groups ? _self._groups : groups // ignore: cast_nullable_to_non_nullable
as List<DuplicateGroup>,notScanned: null == notScanned ? _self.notScanned : notScanned // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
mixin _$GroupResolution {

 String get sessionId; int get kept; int get removed;
/// Create a copy of GroupResolution
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GroupResolutionCopyWith<GroupResolution> get copyWith => _$GroupResolutionCopyWithImpl<GroupResolution>(this as GroupResolution, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as GroupResolution;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GroupResolution&&(identical(other.sessionId, _this.sessionId) || other.sessionId == _this.sessionId)&&(identical(other.kept, _this.kept) || other.kept == _this.kept)&&(identical(other.removed, _this.removed) || other.removed == _this.removed));
}


@override
int get hashCode {
  final _this = this as GroupResolution;
  return Object.hash(runtimeType,_this.sessionId,_this.kept,_this.removed);
}

@override
String toString() {
  final _this = this as GroupResolution;
  return 'GroupResolution(sessionId: ${_this.sessionId}, kept: ${_this.kept}, removed: ${_this.removed})';
}


}

/// @nodoc
abstract mixin class $GroupResolutionCopyWith<$Res>  {
  factory $GroupResolutionCopyWith(GroupResolution value, $Res Function(GroupResolution) _then) = _$GroupResolutionCopyWithImpl;
@useResult
$Res call({
 String sessionId, int kept, int removed
});




}
/// @nodoc
class _$GroupResolutionCopyWithImpl<$Res>
    implements $GroupResolutionCopyWith<$Res> {
  _$GroupResolutionCopyWithImpl(this._self, this._then);

  final GroupResolution _self;
  final $Res Function(GroupResolution) _then;

/// Create a copy of GroupResolution
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? sessionId = null,Object? kept = null,Object? removed = null,}) {
  return _then(GroupResolution(
sessionId: null == sessionId ? _self.sessionId : sessionId // ignore: cast_nullable_to_non_nullable
as String,kept: null == kept ? _self.kept : kept // ignore: cast_nullable_to_non_nullable
as int,removed: null == removed ? _self.removed : removed // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [GroupResolution].
extension GroupResolutionPatterns on GroupResolution {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GroupResolution value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GroupResolution() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GroupResolution value)  $default,){
final _that = this;
switch (_that) {
case _GroupResolution():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GroupResolution value)?  $default,){
final _that = this;
switch (_that) {
case _GroupResolution() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String sessionId,  int kept,  int removed)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GroupResolution() when $default != null:
return $default(_that.sessionId,_that.kept,_that.removed);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String sessionId,  int kept,  int removed)  $default,) {final _that = this;
switch (_that) {
case _GroupResolution():
return $default(_that.sessionId,_that.kept,_that.removed);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String sessionId,  int kept,  int removed)?  $default,) {final _that = this;
switch (_that) {
case _GroupResolution() when $default != null:
return $default(_that.sessionId,_that.kept,_that.removed);case _:
  return null;

}
}

}

/// @nodoc


class _GroupResolution implements GroupResolution {
  const _GroupResolution({required this.sessionId, required this.kept, required this.removed});
  

@override final  String sessionId;
@override final  int kept;
@override final  int removed;

/// Create a copy of GroupResolution
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GroupResolutionCopyWith<_GroupResolution> get copyWith => __$GroupResolutionCopyWithImpl<_GroupResolution>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _GroupResolution&&(identical(other.sessionId, sessionId) || other.sessionId == sessionId)&&(identical(other.kept, kept) || other.kept == kept)&&(identical(other.removed, removed) || other.removed == removed));
}


@override
int get hashCode {
    return Object.hash(runtimeType,sessionId,kept,removed);
}

@override
String toString() {
    return 'GroupResolution(sessionId: $sessionId, kept: $kept, removed: $removed)';
}


}

/// @nodoc
abstract mixin class _$GroupResolutionCopyWith<$Res> implements $GroupResolutionCopyWith<$Res> {
  factory _$GroupResolutionCopyWith(_GroupResolution value, $Res Function(_GroupResolution) _then) = __$GroupResolutionCopyWithImpl;
@override @useResult
$Res call({
 String sessionId, int kept, int removed
});




}
/// @nodoc
class __$GroupResolutionCopyWithImpl<$Res>
    implements _$GroupResolutionCopyWith<$Res> {
  __$GroupResolutionCopyWithImpl(this._self, this._then);

  final _GroupResolution _self;
  final $Res Function(_GroupResolution) _then;

/// Create a copy of GroupResolution
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? sessionId = null,Object? kept = null,Object? removed = null,}) {
  return _then(_GroupResolution(
sessionId: null == sessionId ? _self.sessionId : sessionId // ignore: cast_nullable_to_non_nullable
as String,kept: null == kept ? _self.kept : kept // ignore: cast_nullable_to_non_nullable
as int,removed: null == removed ? _self.removed : removed // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
