// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'admin_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AppUser {

@JsonKey(fromJson: jInt) int get id;@JsonKey(name: 'full_name', fromJson: jString) String get fullName;/// Telefon raqami — kirish logini.
@JsonKey(fromJson: jString) String get phone;@JsonKey(fromJson: jRole) Role get role;@JsonKey(name: 'filial_id', fromJson: jIntN) int? get branchId;@JsonKey(name: 'is_active', fromJson: _blocked) bool get isBlocked;
/// Create a copy of AppUser
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AppUserCopyWith<AppUser> get copyWith => _$AppUserCopyWithImpl<AppUser>(this as AppUser, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as AppUser;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AppUser&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.fullName, _this.fullName) || other.fullName == _this.fullName)&&(identical(other.phone, _this.phone) || other.phone == _this.phone)&&(identical(other.role, _this.role) || other.role == _this.role)&&(identical(other.branchId, _this.branchId) || other.branchId == _this.branchId)&&(identical(other.isBlocked, _this.isBlocked) || other.isBlocked == _this.isBlocked));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AppUser;
  return Object.hash(runtimeType,_this.id,_this.fullName,_this.phone,_this.role,_this.branchId,_this.isBlocked);
}

@override
String toString() {
  final _this = this as AppUser;
  return 'AppUser(id: ${_this.id}, fullName: ${_this.fullName}, phone: ${_this.phone}, role: ${_this.role}, branchId: ${_this.branchId}, isBlocked: ${_this.isBlocked})';
}


}

/// @nodoc
abstract mixin class $AppUserCopyWith<$Res>  {
  factory $AppUserCopyWith(AppUser value, $Res Function(AppUser) _then) = _$AppUserCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: jInt) int id,@JsonKey(name: 'full_name', fromJson: jString) String fullName,@JsonKey(fromJson: jString) String phone,@JsonKey(fromJson: jRole) Role role,@JsonKey(name: 'filial_id', fromJson: jIntN) int? branchId,@JsonKey(name: 'is_active', fromJson: _blocked) bool isBlocked
});




}
/// @nodoc
class _$AppUserCopyWithImpl<$Res>
    implements $AppUserCopyWith<$Res> {
  _$AppUserCopyWithImpl(this._self, this._then);

  final AppUser _self;
  final $Res Function(AppUser) _then;

/// Create a copy of AppUser
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? fullName = null,Object? phone = null,Object? role = null,Object? branchId = freezed,Object? isBlocked = null,}) {
  return _then(AppUser(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,fullName: null == fullName ? _self.fullName : fullName // ignore: cast_nullable_to_non_nullable
as String,phone: null == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String,role: null == role ? _self.role : role // ignore: cast_nullable_to_non_nullable
as Role,branchId: freezed == branchId ? _self.branchId : branchId // ignore: cast_nullable_to_non_nullable
as int?,isBlocked: null == isBlocked ? _self.isBlocked : isBlocked // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [AppUser].
extension AppUserPatterns on AppUser {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AppUser value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AppUser() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AppUser value)  $default,){
final _that = this;
switch (_that) {
case _AppUser():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AppUser value)?  $default,){
final _that = this;
switch (_that) {
case _AppUser() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: jInt)  int id, @JsonKey(name: 'full_name', fromJson: jString)  String fullName, @JsonKey(fromJson: jString)  String phone, @JsonKey(fromJson: jRole)  Role role, @JsonKey(name: 'filial_id', fromJson: jIntN)  int? branchId, @JsonKey(name: 'is_active', fromJson: _blocked)  bool isBlocked)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AppUser() when $default != null:
return $default(_that.id,_that.fullName,_that.phone,_that.role,_that.branchId,_that.isBlocked);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: jInt)  int id, @JsonKey(name: 'full_name', fromJson: jString)  String fullName, @JsonKey(fromJson: jString)  String phone, @JsonKey(fromJson: jRole)  Role role, @JsonKey(name: 'filial_id', fromJson: jIntN)  int? branchId, @JsonKey(name: 'is_active', fromJson: _blocked)  bool isBlocked)  $default,) {final _that = this;
switch (_that) {
case _AppUser():
return $default(_that.id,_that.fullName,_that.phone,_that.role,_that.branchId,_that.isBlocked);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: jInt)  int id, @JsonKey(name: 'full_name', fromJson: jString)  String fullName, @JsonKey(fromJson: jString)  String phone, @JsonKey(fromJson: jRole)  Role role, @JsonKey(name: 'filial_id', fromJson: jIntN)  int? branchId, @JsonKey(name: 'is_active', fromJson: _blocked)  bool isBlocked)?  $default,) {final _that = this;
switch (_that) {
case _AppUser() when $default != null:
return $default(_that.id,_that.fullName,_that.phone,_that.role,_that.branchId,_that.isBlocked);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable(createToJson: false)

class _AppUser implements AppUser {
  const _AppUser({@JsonKey(fromJson: jInt) required this.id, @JsonKey(name: 'full_name', fromJson: jString) required this.fullName, @JsonKey(fromJson: jString) required this.phone, @JsonKey(fromJson: jRole) required this.role, @JsonKey(name: 'filial_id', fromJson: jIntN) required this.branchId, @JsonKey(name: 'is_active', fromJson: _blocked) required this.isBlocked});
  factory _AppUser.fromJson(Map<String, dynamic> json) => _$AppUserFromJson(json);

@override@JsonKey(fromJson: jInt) final  int id;
@override@JsonKey(name: 'full_name', fromJson: jString) final  String fullName;
/// Telefon raqami — kirish logini.
@override@JsonKey(fromJson: jString) final  String phone;
@override@JsonKey(fromJson: jRole) final  Role role;
@override@JsonKey(name: 'filial_id', fromJson: jIntN) final  int? branchId;
@override@JsonKey(name: 'is_active', fromJson: _blocked) final  bool isBlocked;

/// Create a copy of AppUser
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AppUserCopyWith<_AppUser> get copyWith => __$AppUserCopyWithImpl<_AppUser>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AppUser&&(identical(other.id, id) || other.id == id)&&(identical(other.fullName, fullName) || other.fullName == fullName)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.role, role) || other.role == role)&&(identical(other.branchId, branchId) || other.branchId == branchId)&&(identical(other.isBlocked, isBlocked) || other.isBlocked == isBlocked));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,fullName,phone,role,branchId,isBlocked);
}

@override
String toString() {
    return 'AppUser(id: $id, fullName: $fullName, phone: $phone, role: $role, branchId: $branchId, isBlocked: $isBlocked)';
}


}

/// @nodoc
abstract mixin class _$AppUserCopyWith<$Res> implements $AppUserCopyWith<$Res> {
  factory _$AppUserCopyWith(_AppUser value, $Res Function(_AppUser) _then) = __$AppUserCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: jInt) int id,@JsonKey(name: 'full_name', fromJson: jString) String fullName,@JsonKey(fromJson: jString) String phone,@JsonKey(fromJson: jRole) Role role,@JsonKey(name: 'filial_id', fromJson: jIntN) int? branchId,@JsonKey(name: 'is_active', fromJson: _blocked) bool isBlocked
});




}
/// @nodoc
class __$AppUserCopyWithImpl<$Res>
    implements _$AppUserCopyWith<$Res> {
  __$AppUserCopyWithImpl(this._self, this._then);

  final _AppUser _self;
  final $Res Function(_AppUser) _then;

/// Create a copy of AppUser
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? fullName = null,Object? phone = null,Object? role = null,Object? branchId = freezed,Object? isBlocked = null,}) {
  return _then(_AppUser(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,fullName: null == fullName ? _self.fullName : fullName // ignore: cast_nullable_to_non_nullable
as String,phone: null == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String,role: null == role ? _self.role : role // ignore: cast_nullable_to_non_nullable
as Role,branchId: freezed == branchId ? _self.branchId : branchId // ignore: cast_nullable_to_non_nullable
as int?,isBlocked: null == isBlocked ? _self.isBlocked : isBlocked // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc
mixin _$AppUserInput {

 String get fullName; String get phone;/// Faqat yaratishda. Tahrirlashda parol "Parolni tiklash" orqali.
 String? get password; Role get role; int? get branchId;
/// Create a copy of AppUserInput
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AppUserInputCopyWith<AppUserInput> get copyWith => _$AppUserInputCopyWithImpl<AppUserInput>(this as AppUserInput, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as AppUserInput;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AppUserInput&&(identical(other.fullName, _this.fullName) || other.fullName == _this.fullName)&&(identical(other.phone, _this.phone) || other.phone == _this.phone)&&(identical(other.password, _this.password) || other.password == _this.password)&&(identical(other.role, _this.role) || other.role == _this.role)&&(identical(other.branchId, _this.branchId) || other.branchId == _this.branchId));
}


@override
int get hashCode {
  final _this = this as AppUserInput;
  return Object.hash(runtimeType,_this.fullName,_this.phone,_this.password,_this.role,_this.branchId);
}

@override
String toString() {
  final _this = this as AppUserInput;
  return 'AppUserInput(fullName: ${_this.fullName}, phone: ${_this.phone}, password: ${_this.password}, role: ${_this.role}, branchId: ${_this.branchId})';
}


}

/// @nodoc
abstract mixin class $AppUserInputCopyWith<$Res>  {
  factory $AppUserInputCopyWith(AppUserInput value, $Res Function(AppUserInput) _then) = _$AppUserInputCopyWithImpl;
@useResult
$Res call({
 String fullName, String phone, String? password, Role role, int? branchId
});




}
/// @nodoc
class _$AppUserInputCopyWithImpl<$Res>
    implements $AppUserInputCopyWith<$Res> {
  _$AppUserInputCopyWithImpl(this._self, this._then);

  final AppUserInput _self;
  final $Res Function(AppUserInput) _then;

/// Create a copy of AppUserInput
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? fullName = null,Object? phone = null,Object? password = freezed,Object? role = null,Object? branchId = freezed,}) {
  return _then(AppUserInput(
fullName: null == fullName ? _self.fullName : fullName // ignore: cast_nullable_to_non_nullable
as String,phone: null == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String,password: freezed == password ? _self.password : password // ignore: cast_nullable_to_non_nullable
as String?,role: null == role ? _self.role : role // ignore: cast_nullable_to_non_nullable
as Role,branchId: freezed == branchId ? _self.branchId : branchId // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [AppUserInput].
extension AppUserInputPatterns on AppUserInput {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AppUserInput value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AppUserInput() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AppUserInput value)  $default,){
final _that = this;
switch (_that) {
case _AppUserInput():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AppUserInput value)?  $default,){
final _that = this;
switch (_that) {
case _AppUserInput() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String fullName,  String phone,  String? password,  Role role,  int? branchId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AppUserInput() when $default != null:
return $default(_that.fullName,_that.phone,_that.password,_that.role,_that.branchId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String fullName,  String phone,  String? password,  Role role,  int? branchId)  $default,) {final _that = this;
switch (_that) {
case _AppUserInput():
return $default(_that.fullName,_that.phone,_that.password,_that.role,_that.branchId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String fullName,  String phone,  String? password,  Role role,  int? branchId)?  $default,) {final _that = this;
switch (_that) {
case _AppUserInput() when $default != null:
return $default(_that.fullName,_that.phone,_that.password,_that.role,_that.branchId);case _:
  return null;

}
}

}

/// @nodoc


class _AppUserInput extends AppUserInput {
  const _AppUserInput({required this.fullName, required this.phone, required this.password, required this.role, required this.branchId}): super._();
  

@override final  String fullName;
@override final  String phone;
/// Faqat yaratishda. Tahrirlashda parol "Parolni tiklash" orqali.
@override final  String? password;
@override final  Role role;
@override final  int? branchId;

/// Create a copy of AppUserInput
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AppUserInputCopyWith<_AppUserInput> get copyWith => __$AppUserInputCopyWithImpl<_AppUserInput>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AppUserInput&&(identical(other.fullName, fullName) || other.fullName == fullName)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.password, password) || other.password == password)&&(identical(other.role, role) || other.role == role)&&(identical(other.branchId, branchId) || other.branchId == branchId));
}


@override
int get hashCode {
    return Object.hash(runtimeType,fullName,phone,password,role,branchId);
}

@override
String toString() {
    return 'AppUserInput(fullName: $fullName, phone: $phone, password: $password, role: $role, branchId: $branchId)';
}


}

/// @nodoc
abstract mixin class _$AppUserInputCopyWith<$Res> implements $AppUserInputCopyWith<$Res> {
  factory _$AppUserInputCopyWith(_AppUserInput value, $Res Function(_AppUserInput) _then) = __$AppUserInputCopyWithImpl;
@override @useResult
$Res call({
 String fullName, String phone, String? password, Role role, int? branchId
});




}
/// @nodoc
class __$AppUserInputCopyWithImpl<$Res>
    implements _$AppUserInputCopyWith<$Res> {
  __$AppUserInputCopyWithImpl(this._self, this._then);

  final _AppUserInput _self;
  final $Res Function(_AppUserInput) _then;

/// Create a copy of AppUserInput
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? fullName = null,Object? phone = null,Object? password = freezed,Object? role = null,Object? branchId = freezed,}) {
  return _then(_AppUserInput(
fullName: null == fullName ? _self.fullName : fullName // ignore: cast_nullable_to_non_nullable
as String,phone: null == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String,password: freezed == password ? _self.password : password // ignore: cast_nullable_to_non_nullable
as String?,role: null == role ? _self.role : role // ignore: cast_nullable_to_non_nullable
as Role,branchId: freezed == branchId ? _self.branchId : branchId // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}


/// @nodoc
mixin _$ActivityEntry {

@JsonKey(fromJson: jInt) int get id;@JsonKey(name: 'user_name', fromJson: jStringDash) String get userName;@JsonKey(fromJson: jRole) Role get role;@JsonKey(name: 'filial_id', fromJson: jIntN) int? get branchId;@JsonKey(name: 'text', fromJson: jString) String get action;@JsonKey(name: 'at', fromJson: jDate) DateTime get createdAt;/// Tahrirlangan yozuvda oldingi va yangi qiymatlar.
@JsonKey(fromJson: jMap) Map<String, dynamic> get before;@JsonKey(fromJson: jMap) Map<String, dynamic> get after;
/// Create a copy of ActivityEntry
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ActivityEntryCopyWith<ActivityEntry> get copyWith => _$ActivityEntryCopyWithImpl<ActivityEntry>(this as ActivityEntry, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ActivityEntry;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ActivityEntry&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.userName, _this.userName) || other.userName == _this.userName)&&(identical(other.role, _this.role) || other.role == _this.role)&&(identical(other.branchId, _this.branchId) || other.branchId == _this.branchId)&&(identical(other.action, _this.action) || other.action == _this.action)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&const DeepCollectionEquality().equals(other.before, _this.before)&&const DeepCollectionEquality().equals(other.after, _this.after));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ActivityEntry;
  return Object.hash(runtimeType,_this.id,_this.userName,_this.role,_this.branchId,_this.action,_this.createdAt,const DeepCollectionEquality().hash(_this.before),const DeepCollectionEquality().hash(_this.after));
}

@override
String toString() {
  final _this = this as ActivityEntry;
  return 'ActivityEntry(id: ${_this.id}, userName: ${_this.userName}, role: ${_this.role}, branchId: ${_this.branchId}, action: ${_this.action}, createdAt: ${_this.createdAt}, before: ${_this.before}, after: ${_this.after})';
}


}

/// @nodoc
abstract mixin class $ActivityEntryCopyWith<$Res>  {
  factory $ActivityEntryCopyWith(ActivityEntry value, $Res Function(ActivityEntry) _then) = _$ActivityEntryCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: jInt) int id,@JsonKey(name: 'user_name', fromJson: jStringDash) String userName,@JsonKey(fromJson: jRole) Role role,@JsonKey(name: 'filial_id', fromJson: jIntN) int? branchId,@JsonKey(name: 'text', fromJson: jString) String action,@JsonKey(name: 'at', fromJson: jDate) DateTime createdAt,@JsonKey(fromJson: jMap) Map<String, dynamic> before,@JsonKey(fromJson: jMap) Map<String, dynamic> after
});




}
/// @nodoc
class _$ActivityEntryCopyWithImpl<$Res>
    implements $ActivityEntryCopyWith<$Res> {
  _$ActivityEntryCopyWithImpl(this._self, this._then);

  final ActivityEntry _self;
  final $Res Function(ActivityEntry) _then;

/// Create a copy of ActivityEntry
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? userName = null,Object? role = null,Object? branchId = freezed,Object? action = null,Object? createdAt = null,Object? before = null,Object? after = null,}) {
  return _then(ActivityEntry(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,userName: null == userName ? _self.userName : userName // ignore: cast_nullable_to_non_nullable
as String,role: null == role ? _self.role : role // ignore: cast_nullable_to_non_nullable
as Role,branchId: freezed == branchId ? _self.branchId : branchId // ignore: cast_nullable_to_non_nullable
as int?,action: null == action ? _self.action : action // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,before: null == before ? _self.before : before // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,after: null == after ? _self.after : after // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,
  ));
}

}


/// Adds pattern-matching-related methods to [ActivityEntry].
extension ActivityEntryPatterns on ActivityEntry {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ActivityEntry value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ActivityEntry() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ActivityEntry value)  $default,){
final _that = this;
switch (_that) {
case _ActivityEntry():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ActivityEntry value)?  $default,){
final _that = this;
switch (_that) {
case _ActivityEntry() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: jInt)  int id, @JsonKey(name: 'user_name', fromJson: jStringDash)  String userName, @JsonKey(fromJson: jRole)  Role role, @JsonKey(name: 'filial_id', fromJson: jIntN)  int? branchId, @JsonKey(name: 'text', fromJson: jString)  String action, @JsonKey(name: 'at', fromJson: jDate)  DateTime createdAt, @JsonKey(fromJson: jMap)  Map<String, dynamic> before, @JsonKey(fromJson: jMap)  Map<String, dynamic> after)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ActivityEntry() when $default != null:
return $default(_that.id,_that.userName,_that.role,_that.branchId,_that.action,_that.createdAt,_that.before,_that.after);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: jInt)  int id, @JsonKey(name: 'user_name', fromJson: jStringDash)  String userName, @JsonKey(fromJson: jRole)  Role role, @JsonKey(name: 'filial_id', fromJson: jIntN)  int? branchId, @JsonKey(name: 'text', fromJson: jString)  String action, @JsonKey(name: 'at', fromJson: jDate)  DateTime createdAt, @JsonKey(fromJson: jMap)  Map<String, dynamic> before, @JsonKey(fromJson: jMap)  Map<String, dynamic> after)  $default,) {final _that = this;
switch (_that) {
case _ActivityEntry():
return $default(_that.id,_that.userName,_that.role,_that.branchId,_that.action,_that.createdAt,_that.before,_that.after);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: jInt)  int id, @JsonKey(name: 'user_name', fromJson: jStringDash)  String userName, @JsonKey(fromJson: jRole)  Role role, @JsonKey(name: 'filial_id', fromJson: jIntN)  int? branchId, @JsonKey(name: 'text', fromJson: jString)  String action, @JsonKey(name: 'at', fromJson: jDate)  DateTime createdAt, @JsonKey(fromJson: jMap)  Map<String, dynamic> before, @JsonKey(fromJson: jMap)  Map<String, dynamic> after)?  $default,) {final _that = this;
switch (_that) {
case _ActivityEntry() when $default != null:
return $default(_that.id,_that.userName,_that.role,_that.branchId,_that.action,_that.createdAt,_that.before,_that.after);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable(createToJson: false)

class _ActivityEntry extends ActivityEntry {
  const _ActivityEntry({@JsonKey(fromJson: jInt) required this.id, @JsonKey(name: 'user_name', fromJson: jStringDash) required this.userName, @JsonKey(fromJson: jRole) required this.role, @JsonKey(name: 'filial_id', fromJson: jIntN) required this.branchId, @JsonKey(name: 'text', fromJson: jString) required this.action, @JsonKey(name: 'at', fromJson: jDate) required this.createdAt, @JsonKey(fromJson: jMap) required  Map<String, dynamic> before, @JsonKey(fromJson: jMap) required  Map<String, dynamic> after}): _before = before,_after = after,super._();
  factory _ActivityEntry.fromJson(Map<String, dynamic> json) => _$ActivityEntryFromJson(json);

@override@JsonKey(fromJson: jInt) final  int id;
@override@JsonKey(name: 'user_name', fromJson: jStringDash) final  String userName;
@override@JsonKey(fromJson: jRole) final  Role role;
@override@JsonKey(name: 'filial_id', fromJson: jIntN) final  int? branchId;
@override@JsonKey(name: 'text', fromJson: jString) final  String action;
@override@JsonKey(name: 'at', fromJson: jDate) final  DateTime createdAt;
/// Tahrirlangan yozuvda oldingi va yangi qiymatlar.
 final  Map<String, dynamic> _before;
/// Tahrirlangan yozuvda oldingi va yangi qiymatlar.
@override@JsonKey(fromJson: jMap) Map<String, dynamic> get before {
  if (_before is EqualUnmodifiableMapView) return _before;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_before);
}

 final  Map<String, dynamic> _after;
@override@JsonKey(fromJson: jMap) Map<String, dynamic> get after {
  if (_after is EqualUnmodifiableMapView) return _after;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_after);
}


/// Create a copy of ActivityEntry
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ActivityEntryCopyWith<_ActivityEntry> get copyWith => __$ActivityEntryCopyWithImpl<_ActivityEntry>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ActivityEntry&&(identical(other.id, id) || other.id == id)&&(identical(other.userName, userName) || other.userName == userName)&&(identical(other.role, role) || other.role == role)&&(identical(other.branchId, branchId) || other.branchId == branchId)&&(identical(other.action, action) || other.action == action)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&const DeepCollectionEquality().equals(other.before, _before)&&const DeepCollectionEquality().equals(other.after, _after));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,userName,role,branchId,action,createdAt,const DeepCollectionEquality().hash(_before),const DeepCollectionEquality().hash(_after));
}

@override
String toString() {
    return 'ActivityEntry(id: $id, userName: $userName, role: $role, branchId: $branchId, action: $action, createdAt: $createdAt, before: $before, after: $after)';
}


}

/// @nodoc
abstract mixin class _$ActivityEntryCopyWith<$Res> implements $ActivityEntryCopyWith<$Res> {
  factory _$ActivityEntryCopyWith(_ActivityEntry value, $Res Function(_ActivityEntry) _then) = __$ActivityEntryCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: jInt) int id,@JsonKey(name: 'user_name', fromJson: jStringDash) String userName,@JsonKey(fromJson: jRole) Role role,@JsonKey(name: 'filial_id', fromJson: jIntN) int? branchId,@JsonKey(name: 'text', fromJson: jString) String action,@JsonKey(name: 'at', fromJson: jDate) DateTime createdAt,@JsonKey(fromJson: jMap) Map<String, dynamic> before,@JsonKey(fromJson: jMap) Map<String, dynamic> after
});




}
/// @nodoc
class __$ActivityEntryCopyWithImpl<$Res>
    implements _$ActivityEntryCopyWith<$Res> {
  __$ActivityEntryCopyWithImpl(this._self, this._then);

  final _ActivityEntry _self;
  final $Res Function(_ActivityEntry) _then;

/// Create a copy of ActivityEntry
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? userName = null,Object? role = null,Object? branchId = freezed,Object? action = null,Object? createdAt = null,Object? before = null,Object? after = null,}) {
  return _then(_ActivityEntry(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,userName: null == userName ? _self.userName : userName // ignore: cast_nullable_to_non_nullable
as String,role: null == role ? _self.role : role // ignore: cast_nullable_to_non_nullable
as Role,branchId: freezed == branchId ? _self.branchId : branchId // ignore: cast_nullable_to_non_nullable
as int?,action: null == action ? _self.action : action // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,before: null == before ? _self._before : before // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,after: null == after ? _self._after : after // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,
  ));
}


}

// dart format on
