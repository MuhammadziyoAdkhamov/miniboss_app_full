// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'worker_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Worker {

@JsonKey(fromJson: jInt) int get id;@JsonKey(name: 'filial_id', fromJson: jInt) int get branchId;@JsonKey(name: 'full_name', fromJson: jString) String get fullName;@JsonKey(fromJson: jStringN) String? get phone;@JsonKey(fromJson: jPosition) Position get position;@JsonKey(name: 'hired_at', fromJson: jDateN) DateTime? get hiredAt;@JsonKey(name: 'is_active', fromJson: jBoolTrue) bool get isActive;
/// Create a copy of Worker
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WorkerCopyWith<Worker> get copyWith => _$WorkerCopyWithImpl<Worker>(this as Worker, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as Worker;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Worker&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.branchId, _this.branchId) || other.branchId == _this.branchId)&&(identical(other.fullName, _this.fullName) || other.fullName == _this.fullName)&&(identical(other.phone, _this.phone) || other.phone == _this.phone)&&(identical(other.position, _this.position) || other.position == _this.position)&&(identical(other.hiredAt, _this.hiredAt) || other.hiredAt == _this.hiredAt)&&(identical(other.isActive, _this.isActive) || other.isActive == _this.isActive));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Worker;
  return Object.hash(runtimeType,_this.id,_this.branchId,_this.fullName,_this.phone,_this.position,_this.hiredAt,_this.isActive);
}

@override
String toString() {
  final _this = this as Worker;
  return 'Worker(id: ${_this.id}, branchId: ${_this.branchId}, fullName: ${_this.fullName}, phone: ${_this.phone}, position: ${_this.position}, hiredAt: ${_this.hiredAt}, isActive: ${_this.isActive})';
}


}

/// @nodoc
abstract mixin class $WorkerCopyWith<$Res>  {
  factory $WorkerCopyWith(Worker value, $Res Function(Worker) _then) = _$WorkerCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: jInt) int id,@JsonKey(name: 'filial_id', fromJson: jInt) int branchId,@JsonKey(name: 'full_name', fromJson: jString) String fullName,@JsonKey(fromJson: jStringN) String? phone,@JsonKey(fromJson: jPosition) Position position,@JsonKey(name: 'hired_at', fromJson: jDateN) DateTime? hiredAt,@JsonKey(name: 'is_active', fromJson: jBoolTrue) bool isActive
});




}
/// @nodoc
class _$WorkerCopyWithImpl<$Res>
    implements $WorkerCopyWith<$Res> {
  _$WorkerCopyWithImpl(this._self, this._then);

  final Worker _self;
  final $Res Function(Worker) _then;

/// Create a copy of Worker
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? branchId = null,Object? fullName = null,Object? phone = freezed,Object? position = null,Object? hiredAt = freezed,Object? isActive = null,}) {
  return _then(Worker(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,branchId: null == branchId ? _self.branchId : branchId // ignore: cast_nullable_to_non_nullable
as int,fullName: null == fullName ? _self.fullName : fullName // ignore: cast_nullable_to_non_nullable
as String,phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String?,position: null == position ? _self.position : position // ignore: cast_nullable_to_non_nullable
as Position,hiredAt: freezed == hiredAt ? _self.hiredAt : hiredAt // ignore: cast_nullable_to_non_nullable
as DateTime?,isActive: null == isActive ? _self.isActive : isActive // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [Worker].
extension WorkerPatterns on Worker {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Worker value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Worker() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Worker value)  $default,){
final _that = this;
switch (_that) {
case _Worker():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Worker value)?  $default,){
final _that = this;
switch (_that) {
case _Worker() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: jInt)  int id, @JsonKey(name: 'filial_id', fromJson: jInt)  int branchId, @JsonKey(name: 'full_name', fromJson: jString)  String fullName, @JsonKey(fromJson: jStringN)  String? phone, @JsonKey(fromJson: jPosition)  Position position, @JsonKey(name: 'hired_at', fromJson: jDateN)  DateTime? hiredAt, @JsonKey(name: 'is_active', fromJson: jBoolTrue)  bool isActive)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Worker() when $default != null:
return $default(_that.id,_that.branchId,_that.fullName,_that.phone,_that.position,_that.hiredAt,_that.isActive);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: jInt)  int id, @JsonKey(name: 'filial_id', fromJson: jInt)  int branchId, @JsonKey(name: 'full_name', fromJson: jString)  String fullName, @JsonKey(fromJson: jStringN)  String? phone, @JsonKey(fromJson: jPosition)  Position position, @JsonKey(name: 'hired_at', fromJson: jDateN)  DateTime? hiredAt, @JsonKey(name: 'is_active', fromJson: jBoolTrue)  bool isActive)  $default,) {final _that = this;
switch (_that) {
case _Worker():
return $default(_that.id,_that.branchId,_that.fullName,_that.phone,_that.position,_that.hiredAt,_that.isActive);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: jInt)  int id, @JsonKey(name: 'filial_id', fromJson: jInt)  int branchId, @JsonKey(name: 'full_name', fromJson: jString)  String fullName, @JsonKey(fromJson: jStringN)  String? phone, @JsonKey(fromJson: jPosition)  Position position, @JsonKey(name: 'hired_at', fromJson: jDateN)  DateTime? hiredAt, @JsonKey(name: 'is_active', fromJson: jBoolTrue)  bool isActive)?  $default,) {final _that = this;
switch (_that) {
case _Worker() when $default != null:
return $default(_that.id,_that.branchId,_that.fullName,_that.phone,_that.position,_that.hiredAt,_that.isActive);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable(createToJson: false)

class _Worker implements Worker {
  const _Worker({@JsonKey(fromJson: jInt) required this.id, @JsonKey(name: 'filial_id', fromJson: jInt) required this.branchId, @JsonKey(name: 'full_name', fromJson: jString) required this.fullName, @JsonKey(fromJson: jStringN) required this.phone, @JsonKey(fromJson: jPosition) required this.position, @JsonKey(name: 'hired_at', fromJson: jDateN) required this.hiredAt, @JsonKey(name: 'is_active', fromJson: jBoolTrue) required this.isActive});
  factory _Worker.fromJson(Map<String, dynamic> json) => _$WorkerFromJson(json);

@override@JsonKey(fromJson: jInt) final  int id;
@override@JsonKey(name: 'filial_id', fromJson: jInt) final  int branchId;
@override@JsonKey(name: 'full_name', fromJson: jString) final  String fullName;
@override@JsonKey(fromJson: jStringN) final  String? phone;
@override@JsonKey(fromJson: jPosition) final  Position position;
@override@JsonKey(name: 'hired_at', fromJson: jDateN) final  DateTime? hiredAt;
@override@JsonKey(name: 'is_active', fromJson: jBoolTrue) final  bool isActive;

/// Create a copy of Worker
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WorkerCopyWith<_Worker> get copyWith => __$WorkerCopyWithImpl<_Worker>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Worker&&(identical(other.id, id) || other.id == id)&&(identical(other.branchId, branchId) || other.branchId == branchId)&&(identical(other.fullName, fullName) || other.fullName == fullName)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.position, position) || other.position == position)&&(identical(other.hiredAt, hiredAt) || other.hiredAt == hiredAt)&&(identical(other.isActive, isActive) || other.isActive == isActive));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,branchId,fullName,phone,position,hiredAt,isActive);
}

@override
String toString() {
    return 'Worker(id: $id, branchId: $branchId, fullName: $fullName, phone: $phone, position: $position, hiredAt: $hiredAt, isActive: $isActive)';
}


}

/// @nodoc
abstract mixin class _$WorkerCopyWith<$Res> implements $WorkerCopyWith<$Res> {
  factory _$WorkerCopyWith(_Worker value, $Res Function(_Worker) _then) = __$WorkerCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: jInt) int id,@JsonKey(name: 'filial_id', fromJson: jInt) int branchId,@JsonKey(name: 'full_name', fromJson: jString) String fullName,@JsonKey(fromJson: jStringN) String? phone,@JsonKey(fromJson: jPosition) Position position,@JsonKey(name: 'hired_at', fromJson: jDateN) DateTime? hiredAt,@JsonKey(name: 'is_active', fromJson: jBoolTrue) bool isActive
});




}
/// @nodoc
class __$WorkerCopyWithImpl<$Res>
    implements _$WorkerCopyWith<$Res> {
  __$WorkerCopyWithImpl(this._self, this._then);

  final _Worker _self;
  final $Res Function(_Worker) _then;

/// Create a copy of Worker
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? branchId = null,Object? fullName = null,Object? phone = freezed,Object? position = null,Object? hiredAt = freezed,Object? isActive = null,}) {
  return _then(_Worker(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,branchId: null == branchId ? _self.branchId : branchId // ignore: cast_nullable_to_non_nullable
as int,fullName: null == fullName ? _self.fullName : fullName // ignore: cast_nullable_to_non_nullable
as String,phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String?,position: null == position ? _self.position : position // ignore: cast_nullable_to_non_nullable
as Position,hiredAt: freezed == hiredAt ? _self.hiredAt : hiredAt // ignore: cast_nullable_to_non_nullable
as DateTime?,isActive: null == isActive ? _self.isActive : isActive // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc
mixin _$WorkerInput {

 int get branchId; String get fullName; String? get phone; Position get position; DateTime? get hiredAt;
/// Create a copy of WorkerInput
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WorkerInputCopyWith<WorkerInput> get copyWith => _$WorkerInputCopyWithImpl<WorkerInput>(this as WorkerInput, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as WorkerInput;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WorkerInput&&(identical(other.branchId, _this.branchId) || other.branchId == _this.branchId)&&(identical(other.fullName, _this.fullName) || other.fullName == _this.fullName)&&(identical(other.phone, _this.phone) || other.phone == _this.phone)&&(identical(other.position, _this.position) || other.position == _this.position)&&(identical(other.hiredAt, _this.hiredAt) || other.hiredAt == _this.hiredAt));
}


@override
int get hashCode {
  final _this = this as WorkerInput;
  return Object.hash(runtimeType,_this.branchId,_this.fullName,_this.phone,_this.position,_this.hiredAt);
}

@override
String toString() {
  final _this = this as WorkerInput;
  return 'WorkerInput(branchId: ${_this.branchId}, fullName: ${_this.fullName}, phone: ${_this.phone}, position: ${_this.position}, hiredAt: ${_this.hiredAt})';
}


}

/// @nodoc
abstract mixin class $WorkerInputCopyWith<$Res>  {
  factory $WorkerInputCopyWith(WorkerInput value, $Res Function(WorkerInput) _then) = _$WorkerInputCopyWithImpl;
@useResult
$Res call({
 int branchId, String fullName, String? phone, Position position, DateTime? hiredAt
});




}
/// @nodoc
class _$WorkerInputCopyWithImpl<$Res>
    implements $WorkerInputCopyWith<$Res> {
  _$WorkerInputCopyWithImpl(this._self, this._then);

  final WorkerInput _self;
  final $Res Function(WorkerInput) _then;

/// Create a copy of WorkerInput
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? branchId = null,Object? fullName = null,Object? phone = freezed,Object? position = null,Object? hiredAt = freezed,}) {
  return _then(WorkerInput(
branchId: null == branchId ? _self.branchId : branchId // ignore: cast_nullable_to_non_nullable
as int,fullName: null == fullName ? _self.fullName : fullName // ignore: cast_nullable_to_non_nullable
as String,phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String?,position: null == position ? _self.position : position // ignore: cast_nullable_to_non_nullable
as Position,hiredAt: freezed == hiredAt ? _self.hiredAt : hiredAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [WorkerInput].
extension WorkerInputPatterns on WorkerInput {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WorkerInput value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WorkerInput() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WorkerInput value)  $default,){
final _that = this;
switch (_that) {
case _WorkerInput():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WorkerInput value)?  $default,){
final _that = this;
switch (_that) {
case _WorkerInput() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int branchId,  String fullName,  String? phone,  Position position,  DateTime? hiredAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WorkerInput() when $default != null:
return $default(_that.branchId,_that.fullName,_that.phone,_that.position,_that.hiredAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int branchId,  String fullName,  String? phone,  Position position,  DateTime? hiredAt)  $default,) {final _that = this;
switch (_that) {
case _WorkerInput():
return $default(_that.branchId,_that.fullName,_that.phone,_that.position,_that.hiredAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int branchId,  String fullName,  String? phone,  Position position,  DateTime? hiredAt)?  $default,) {final _that = this;
switch (_that) {
case _WorkerInput() when $default != null:
return $default(_that.branchId,_that.fullName,_that.phone,_that.position,_that.hiredAt);case _:
  return null;

}
}

}

/// @nodoc


class _WorkerInput extends WorkerInput {
  const _WorkerInput({required this.branchId, required this.fullName, required this.phone, required this.position, required this.hiredAt}): super._();
  

@override final  int branchId;
@override final  String fullName;
@override final  String? phone;
@override final  Position position;
@override final  DateTime? hiredAt;

/// Create a copy of WorkerInput
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WorkerInputCopyWith<_WorkerInput> get copyWith => __$WorkerInputCopyWithImpl<_WorkerInput>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WorkerInput&&(identical(other.branchId, branchId) || other.branchId == branchId)&&(identical(other.fullName, fullName) || other.fullName == fullName)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.position, position) || other.position == position)&&(identical(other.hiredAt, hiredAt) || other.hiredAt == hiredAt));
}


@override
int get hashCode {
    return Object.hash(runtimeType,branchId,fullName,phone,position,hiredAt);
}

@override
String toString() {
    return 'WorkerInput(branchId: $branchId, fullName: $fullName, phone: $phone, position: $position, hiredAt: $hiredAt)';
}


}

/// @nodoc
abstract mixin class _$WorkerInputCopyWith<$Res> implements $WorkerInputCopyWith<$Res> {
  factory _$WorkerInputCopyWith(_WorkerInput value, $Res Function(_WorkerInput) _then) = __$WorkerInputCopyWithImpl;
@override @useResult
$Res call({
 int branchId, String fullName, String? phone, Position position, DateTime? hiredAt
});




}
/// @nodoc
class __$WorkerInputCopyWithImpl<$Res>
    implements _$WorkerInputCopyWith<$Res> {
  __$WorkerInputCopyWithImpl(this._self, this._then);

  final _WorkerInput _self;
  final $Res Function(_WorkerInput) _then;

/// Create a copy of WorkerInput
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? branchId = null,Object? fullName = null,Object? phone = freezed,Object? position = null,Object? hiredAt = freezed,}) {
  return _then(_WorkerInput(
branchId: null == branchId ? _self.branchId : branchId // ignore: cast_nullable_to_non_nullable
as int,fullName: null == fullName ? _self.fullName : fullName // ignore: cast_nullable_to_non_nullable
as String,phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String?,position: null == position ? _self.position : position // ignore: cast_nullable_to_non_nullable
as Position,hiredAt: freezed == hiredAt ? _self.hiredAt : hiredAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}


/// @nodoc
mixin _$WorkerMonthSummary {

@JsonKey(fromJson: jInt) int get qty;@JsonKey(name: 'earned_uzs', fromJson: jDouble) double get earned;@JsonKey(name: 'advances_uzs', fromJson: jDouble) double get advance;@JsonKey(name: 'closing_uzs', fromJson: jDouble) double get balance;
/// Create a copy of WorkerMonthSummary
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WorkerMonthSummaryCopyWith<WorkerMonthSummary> get copyWith => _$WorkerMonthSummaryCopyWithImpl<WorkerMonthSummary>(this as WorkerMonthSummary, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as WorkerMonthSummary;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WorkerMonthSummary&&(identical(other.qty, _this.qty) || other.qty == _this.qty)&&(identical(other.earned, _this.earned) || other.earned == _this.earned)&&(identical(other.advance, _this.advance) || other.advance == _this.advance)&&(identical(other.balance, _this.balance) || other.balance == _this.balance));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WorkerMonthSummary;
  return Object.hash(runtimeType,_this.qty,_this.earned,_this.advance,_this.balance);
}

@override
String toString() {
  final _this = this as WorkerMonthSummary;
  return 'WorkerMonthSummary(qty: ${_this.qty}, earned: ${_this.earned}, advance: ${_this.advance}, balance: ${_this.balance})';
}


}

/// @nodoc
abstract mixin class $WorkerMonthSummaryCopyWith<$Res>  {
  factory $WorkerMonthSummaryCopyWith(WorkerMonthSummary value, $Res Function(WorkerMonthSummary) _then) = _$WorkerMonthSummaryCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: jInt) int qty,@JsonKey(name: 'earned_uzs', fromJson: jDouble) double earned,@JsonKey(name: 'advances_uzs', fromJson: jDouble) double advance,@JsonKey(name: 'closing_uzs', fromJson: jDouble) double balance
});




}
/// @nodoc
class _$WorkerMonthSummaryCopyWithImpl<$Res>
    implements $WorkerMonthSummaryCopyWith<$Res> {
  _$WorkerMonthSummaryCopyWithImpl(this._self, this._then);

  final WorkerMonthSummary _self;
  final $Res Function(WorkerMonthSummary) _then;

/// Create a copy of WorkerMonthSummary
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? qty = null,Object? earned = null,Object? advance = null,Object? balance = null,}) {
  return _then(WorkerMonthSummary(
qty: null == qty ? _self.qty : qty // ignore: cast_nullable_to_non_nullable
as int,earned: null == earned ? _self.earned : earned // ignore: cast_nullable_to_non_nullable
as double,advance: null == advance ? _self.advance : advance // ignore: cast_nullable_to_non_nullable
as double,balance: null == balance ? _self.balance : balance // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [WorkerMonthSummary].
extension WorkerMonthSummaryPatterns on WorkerMonthSummary {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WorkerMonthSummary value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WorkerMonthSummary() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WorkerMonthSummary value)  $default,){
final _that = this;
switch (_that) {
case _WorkerMonthSummary():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WorkerMonthSummary value)?  $default,){
final _that = this;
switch (_that) {
case _WorkerMonthSummary() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: jInt)  int qty, @JsonKey(name: 'earned_uzs', fromJson: jDouble)  double earned, @JsonKey(name: 'advances_uzs', fromJson: jDouble)  double advance, @JsonKey(name: 'closing_uzs', fromJson: jDouble)  double balance)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WorkerMonthSummary() when $default != null:
return $default(_that.qty,_that.earned,_that.advance,_that.balance);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: jInt)  int qty, @JsonKey(name: 'earned_uzs', fromJson: jDouble)  double earned, @JsonKey(name: 'advances_uzs', fromJson: jDouble)  double advance, @JsonKey(name: 'closing_uzs', fromJson: jDouble)  double balance)  $default,) {final _that = this;
switch (_that) {
case _WorkerMonthSummary():
return $default(_that.qty,_that.earned,_that.advance,_that.balance);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: jInt)  int qty, @JsonKey(name: 'earned_uzs', fromJson: jDouble)  double earned, @JsonKey(name: 'advances_uzs', fromJson: jDouble)  double advance, @JsonKey(name: 'closing_uzs', fromJson: jDouble)  double balance)?  $default,) {final _that = this;
switch (_that) {
case _WorkerMonthSummary() when $default != null:
return $default(_that.qty,_that.earned,_that.advance,_that.balance);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable(createToJson: false)

class _WorkerMonthSummary implements WorkerMonthSummary {
  const _WorkerMonthSummary({@JsonKey(fromJson: jInt) required this.qty, @JsonKey(name: 'earned_uzs', fromJson: jDouble) required this.earned, @JsonKey(name: 'advances_uzs', fromJson: jDouble) required this.advance, @JsonKey(name: 'closing_uzs', fromJson: jDouble) required this.balance});
  factory _WorkerMonthSummary.fromJson(Map<String, dynamic> json) => _$WorkerMonthSummaryFromJson(json);

@override@JsonKey(fromJson: jInt) final  int qty;
@override@JsonKey(name: 'earned_uzs', fromJson: jDouble) final  double earned;
@override@JsonKey(name: 'advances_uzs', fromJson: jDouble) final  double advance;
@override@JsonKey(name: 'closing_uzs', fromJson: jDouble) final  double balance;

/// Create a copy of WorkerMonthSummary
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WorkerMonthSummaryCopyWith<_WorkerMonthSummary> get copyWith => __$WorkerMonthSummaryCopyWithImpl<_WorkerMonthSummary>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WorkerMonthSummary&&(identical(other.qty, qty) || other.qty == qty)&&(identical(other.earned, earned) || other.earned == earned)&&(identical(other.advance, advance) || other.advance == advance)&&(identical(other.balance, balance) || other.balance == balance));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,qty,earned,advance,balance);
}

@override
String toString() {
    return 'WorkerMonthSummary(qty: $qty, earned: $earned, advance: $advance, balance: $balance)';
}


}

/// @nodoc
abstract mixin class _$WorkerMonthSummaryCopyWith<$Res> implements $WorkerMonthSummaryCopyWith<$Res> {
  factory _$WorkerMonthSummaryCopyWith(_WorkerMonthSummary value, $Res Function(_WorkerMonthSummary) _then) = __$WorkerMonthSummaryCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: jInt) int qty,@JsonKey(name: 'earned_uzs', fromJson: jDouble) double earned,@JsonKey(name: 'advances_uzs', fromJson: jDouble) double advance,@JsonKey(name: 'closing_uzs', fromJson: jDouble) double balance
});




}
/// @nodoc
class __$WorkerMonthSummaryCopyWithImpl<$Res>
    implements _$WorkerMonthSummaryCopyWith<$Res> {
  __$WorkerMonthSummaryCopyWithImpl(this._self, this._then);

  final _WorkerMonthSummary _self;
  final $Res Function(_WorkerMonthSummary) _then;

/// Create a copy of WorkerMonthSummary
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? qty = null,Object? earned = null,Object? advance = null,Object? balance = null,}) {
  return _then(_WorkerMonthSummary(
qty: null == qty ? _self.qty : qty // ignore: cast_nullable_to_non_nullable
as int,earned: null == earned ? _self.earned : earned // ignore: cast_nullable_to_non_nullable
as double,advance: null == advance ? _self.advance : advance // ignore: cast_nullable_to_non_nullable
as double,balance: null == balance ? _self.balance : balance // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}

// dart format on
