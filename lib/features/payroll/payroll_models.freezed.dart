// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'payroll_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PayrollRow {

@JsonKey(name: 'worker_id', fromJson: jInt) int get workerId;@JsonKey(name: 'full_name', fromJson: jString) String get fullName;@JsonKey(fromJson: jPosition) Position get position;/// O'tgan oydan qoldiq.
@JsonKey(name: 'opening_uzs', fromJson: jDouble) double get carryOver;/// Shu oy ishladi.
@JsonKey(name: 'earned_uzs', fromJson: jDouble) double get earned;@JsonKey(name: 'advances_uzs', fromJson: jDouble) double get advance;/// Berildi (oylik).
@JsonKey(name: 'paid_uzs', fromJson: jDouble) double get paid;/// Qoldiq = o'tgan oydan + ishladi − avans − berildi. Serverdan keladi.
@JsonKey(name: 'closing_uzs', fromJson: jDouble) double get balance;
/// Create a copy of PayrollRow
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PayrollRowCopyWith<PayrollRow> get copyWith => _$PayrollRowCopyWithImpl<PayrollRow>(this as PayrollRow, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as PayrollRow;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PayrollRow&&(identical(other.workerId, _this.workerId) || other.workerId == _this.workerId)&&(identical(other.fullName, _this.fullName) || other.fullName == _this.fullName)&&(identical(other.position, _this.position) || other.position == _this.position)&&(identical(other.carryOver, _this.carryOver) || other.carryOver == _this.carryOver)&&(identical(other.earned, _this.earned) || other.earned == _this.earned)&&(identical(other.advance, _this.advance) || other.advance == _this.advance)&&(identical(other.paid, _this.paid) || other.paid == _this.paid)&&(identical(other.balance, _this.balance) || other.balance == _this.balance));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PayrollRow;
  return Object.hash(runtimeType,_this.workerId,_this.fullName,_this.position,_this.carryOver,_this.earned,_this.advance,_this.paid,_this.balance);
}

@override
String toString() {
  final _this = this as PayrollRow;
  return 'PayrollRow(workerId: ${_this.workerId}, fullName: ${_this.fullName}, position: ${_this.position}, carryOver: ${_this.carryOver}, earned: ${_this.earned}, advance: ${_this.advance}, paid: ${_this.paid}, balance: ${_this.balance})';
}


}

/// @nodoc
abstract mixin class $PayrollRowCopyWith<$Res>  {
  factory $PayrollRowCopyWith(PayrollRow value, $Res Function(PayrollRow) _then) = _$PayrollRowCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'worker_id', fromJson: jInt) int workerId,@JsonKey(name: 'full_name', fromJson: jString) String fullName,@JsonKey(fromJson: jPosition) Position position,@JsonKey(name: 'opening_uzs', fromJson: jDouble) double carryOver,@JsonKey(name: 'earned_uzs', fromJson: jDouble) double earned,@JsonKey(name: 'advances_uzs', fromJson: jDouble) double advance,@JsonKey(name: 'paid_uzs', fromJson: jDouble) double paid,@JsonKey(name: 'closing_uzs', fromJson: jDouble) double balance
});




}
/// @nodoc
class _$PayrollRowCopyWithImpl<$Res>
    implements $PayrollRowCopyWith<$Res> {
  _$PayrollRowCopyWithImpl(this._self, this._then);

  final PayrollRow _self;
  final $Res Function(PayrollRow) _then;

/// Create a copy of PayrollRow
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? workerId = null,Object? fullName = null,Object? position = null,Object? carryOver = null,Object? earned = null,Object? advance = null,Object? paid = null,Object? balance = null,}) {
  return _then(PayrollRow(
workerId: null == workerId ? _self.workerId : workerId // ignore: cast_nullable_to_non_nullable
as int,fullName: null == fullName ? _self.fullName : fullName // ignore: cast_nullable_to_non_nullable
as String,position: null == position ? _self.position : position // ignore: cast_nullable_to_non_nullable
as Position,carryOver: null == carryOver ? _self.carryOver : carryOver // ignore: cast_nullable_to_non_nullable
as double,earned: null == earned ? _self.earned : earned // ignore: cast_nullable_to_non_nullable
as double,advance: null == advance ? _self.advance : advance // ignore: cast_nullable_to_non_nullable
as double,paid: null == paid ? _self.paid : paid // ignore: cast_nullable_to_non_nullable
as double,balance: null == balance ? _self.balance : balance // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [PayrollRow].
extension PayrollRowPatterns on PayrollRow {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PayrollRow value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PayrollRow() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PayrollRow value)  $default,){
final _that = this;
switch (_that) {
case _PayrollRow():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PayrollRow value)?  $default,){
final _that = this;
switch (_that) {
case _PayrollRow() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'worker_id', fromJson: jInt)  int workerId, @JsonKey(name: 'full_name', fromJson: jString)  String fullName, @JsonKey(fromJson: jPosition)  Position position, @JsonKey(name: 'opening_uzs', fromJson: jDouble)  double carryOver, @JsonKey(name: 'earned_uzs', fromJson: jDouble)  double earned, @JsonKey(name: 'advances_uzs', fromJson: jDouble)  double advance, @JsonKey(name: 'paid_uzs', fromJson: jDouble)  double paid, @JsonKey(name: 'closing_uzs', fromJson: jDouble)  double balance)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PayrollRow() when $default != null:
return $default(_that.workerId,_that.fullName,_that.position,_that.carryOver,_that.earned,_that.advance,_that.paid,_that.balance);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'worker_id', fromJson: jInt)  int workerId, @JsonKey(name: 'full_name', fromJson: jString)  String fullName, @JsonKey(fromJson: jPosition)  Position position, @JsonKey(name: 'opening_uzs', fromJson: jDouble)  double carryOver, @JsonKey(name: 'earned_uzs', fromJson: jDouble)  double earned, @JsonKey(name: 'advances_uzs', fromJson: jDouble)  double advance, @JsonKey(name: 'paid_uzs', fromJson: jDouble)  double paid, @JsonKey(name: 'closing_uzs', fromJson: jDouble)  double balance)  $default,) {final _that = this;
switch (_that) {
case _PayrollRow():
return $default(_that.workerId,_that.fullName,_that.position,_that.carryOver,_that.earned,_that.advance,_that.paid,_that.balance);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'worker_id', fromJson: jInt)  int workerId, @JsonKey(name: 'full_name', fromJson: jString)  String fullName, @JsonKey(fromJson: jPosition)  Position position, @JsonKey(name: 'opening_uzs', fromJson: jDouble)  double carryOver, @JsonKey(name: 'earned_uzs', fromJson: jDouble)  double earned, @JsonKey(name: 'advances_uzs', fromJson: jDouble)  double advance, @JsonKey(name: 'paid_uzs', fromJson: jDouble)  double paid, @JsonKey(name: 'closing_uzs', fromJson: jDouble)  double balance)?  $default,) {final _that = this;
switch (_that) {
case _PayrollRow() when $default != null:
return $default(_that.workerId,_that.fullName,_that.position,_that.carryOver,_that.earned,_that.advance,_that.paid,_that.balance);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable(createToJson: false)

class _PayrollRow implements PayrollRow {
  const _PayrollRow({@JsonKey(name: 'worker_id', fromJson: jInt) required this.workerId, @JsonKey(name: 'full_name', fromJson: jString) required this.fullName, @JsonKey(fromJson: jPosition) required this.position, @JsonKey(name: 'opening_uzs', fromJson: jDouble) required this.carryOver, @JsonKey(name: 'earned_uzs', fromJson: jDouble) required this.earned, @JsonKey(name: 'advances_uzs', fromJson: jDouble) required this.advance, @JsonKey(name: 'paid_uzs', fromJson: jDouble) required this.paid, @JsonKey(name: 'closing_uzs', fromJson: jDouble) required this.balance});
  factory _PayrollRow.fromJson(Map<String, dynamic> json) => _$PayrollRowFromJson(json);

@override@JsonKey(name: 'worker_id', fromJson: jInt) final  int workerId;
@override@JsonKey(name: 'full_name', fromJson: jString) final  String fullName;
@override@JsonKey(fromJson: jPosition) final  Position position;
/// O'tgan oydan qoldiq.
@override@JsonKey(name: 'opening_uzs', fromJson: jDouble) final  double carryOver;
/// Shu oy ishladi.
@override@JsonKey(name: 'earned_uzs', fromJson: jDouble) final  double earned;
@override@JsonKey(name: 'advances_uzs', fromJson: jDouble) final  double advance;
/// Berildi (oylik).
@override@JsonKey(name: 'paid_uzs', fromJson: jDouble) final  double paid;
/// Qoldiq = o'tgan oydan + ishladi − avans − berildi. Serverdan keladi.
@override@JsonKey(name: 'closing_uzs', fromJson: jDouble) final  double balance;

/// Create a copy of PayrollRow
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PayrollRowCopyWith<_PayrollRow> get copyWith => __$PayrollRowCopyWithImpl<_PayrollRow>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PayrollRow&&(identical(other.workerId, workerId) || other.workerId == workerId)&&(identical(other.fullName, fullName) || other.fullName == fullName)&&(identical(other.position, position) || other.position == position)&&(identical(other.carryOver, carryOver) || other.carryOver == carryOver)&&(identical(other.earned, earned) || other.earned == earned)&&(identical(other.advance, advance) || other.advance == advance)&&(identical(other.paid, paid) || other.paid == paid)&&(identical(other.balance, balance) || other.balance == balance));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,workerId,fullName,position,carryOver,earned,advance,paid,balance);
}

@override
String toString() {
    return 'PayrollRow(workerId: $workerId, fullName: $fullName, position: $position, carryOver: $carryOver, earned: $earned, advance: $advance, paid: $paid, balance: $balance)';
}


}

/// @nodoc
abstract mixin class _$PayrollRowCopyWith<$Res> implements $PayrollRowCopyWith<$Res> {
  factory _$PayrollRowCopyWith(_PayrollRow value, $Res Function(_PayrollRow) _then) = __$PayrollRowCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'worker_id', fromJson: jInt) int workerId,@JsonKey(name: 'full_name', fromJson: jString) String fullName,@JsonKey(fromJson: jPosition) Position position,@JsonKey(name: 'opening_uzs', fromJson: jDouble) double carryOver,@JsonKey(name: 'earned_uzs', fromJson: jDouble) double earned,@JsonKey(name: 'advances_uzs', fromJson: jDouble) double advance,@JsonKey(name: 'paid_uzs', fromJson: jDouble) double paid,@JsonKey(name: 'closing_uzs', fromJson: jDouble) double balance
});




}
/// @nodoc
class __$PayrollRowCopyWithImpl<$Res>
    implements _$PayrollRowCopyWith<$Res> {
  __$PayrollRowCopyWithImpl(this._self, this._then);

  final _PayrollRow _self;
  final $Res Function(_PayrollRow) _then;

/// Create a copy of PayrollRow
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? workerId = null,Object? fullName = null,Object? position = null,Object? carryOver = null,Object? earned = null,Object? advance = null,Object? paid = null,Object? balance = null,}) {
  return _then(_PayrollRow(
workerId: null == workerId ? _self.workerId : workerId // ignore: cast_nullable_to_non_nullable
as int,fullName: null == fullName ? _self.fullName : fullName // ignore: cast_nullable_to_non_nullable
as String,position: null == position ? _self.position : position // ignore: cast_nullable_to_non_nullable
as Position,carryOver: null == carryOver ? _self.carryOver : carryOver // ignore: cast_nullable_to_non_nullable
as double,earned: null == earned ? _self.earned : earned // ignore: cast_nullable_to_non_nullable
as double,advance: null == advance ? _self.advance : advance // ignore: cast_nullable_to_non_nullable
as double,paid: null == paid ? _self.paid : paid // ignore: cast_nullable_to_non_nullable
as double,balance: null == balance ? _self.balance : balance // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}


/// @nodoc
mixin _$PayrollDetail {

@JsonKey(fromJson: jDate) DateTime get date;@JsonKey(name: 'batch_code', fromJson: jString) String get batchCode;@JsonKey(name: 'model_name', fromJson: jStringDash) String get modelName;@JsonKey(fromJson: jStage) Stage get stage;@JsonKey(fromJson: jInt) int get qty;@JsonKey(name: 'rate_uzs', fromJson: jDouble) double get rate;@JsonKey(name: 'amount_uzs', fromJson: jDouble) double get amount;
/// Create a copy of PayrollDetail
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PayrollDetailCopyWith<PayrollDetail> get copyWith => _$PayrollDetailCopyWithImpl<PayrollDetail>(this as PayrollDetail, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as PayrollDetail;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PayrollDetail&&(identical(other.date, _this.date) || other.date == _this.date)&&(identical(other.batchCode, _this.batchCode) || other.batchCode == _this.batchCode)&&(identical(other.modelName, _this.modelName) || other.modelName == _this.modelName)&&(identical(other.stage, _this.stage) || other.stage == _this.stage)&&(identical(other.qty, _this.qty) || other.qty == _this.qty)&&(identical(other.rate, _this.rate) || other.rate == _this.rate)&&(identical(other.amount, _this.amount) || other.amount == _this.amount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PayrollDetail;
  return Object.hash(runtimeType,_this.date,_this.batchCode,_this.modelName,_this.stage,_this.qty,_this.rate,_this.amount);
}

@override
String toString() {
  final _this = this as PayrollDetail;
  return 'PayrollDetail(date: ${_this.date}, batchCode: ${_this.batchCode}, modelName: ${_this.modelName}, stage: ${_this.stage}, qty: ${_this.qty}, rate: ${_this.rate}, amount: ${_this.amount})';
}


}

/// @nodoc
abstract mixin class $PayrollDetailCopyWith<$Res>  {
  factory $PayrollDetailCopyWith(PayrollDetail value, $Res Function(PayrollDetail) _then) = _$PayrollDetailCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: jDate) DateTime date,@JsonKey(name: 'batch_code', fromJson: jString) String batchCode,@JsonKey(name: 'model_name', fromJson: jStringDash) String modelName,@JsonKey(fromJson: jStage) Stage stage,@JsonKey(fromJson: jInt) int qty,@JsonKey(name: 'rate_uzs', fromJson: jDouble) double rate,@JsonKey(name: 'amount_uzs', fromJson: jDouble) double amount
});




}
/// @nodoc
class _$PayrollDetailCopyWithImpl<$Res>
    implements $PayrollDetailCopyWith<$Res> {
  _$PayrollDetailCopyWithImpl(this._self, this._then);

  final PayrollDetail _self;
  final $Res Function(PayrollDetail) _then;

/// Create a copy of PayrollDetail
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? date = null,Object? batchCode = null,Object? modelName = null,Object? stage = null,Object? qty = null,Object? rate = null,Object? amount = null,}) {
  return _then(PayrollDetail(
date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime,batchCode: null == batchCode ? _self.batchCode : batchCode // ignore: cast_nullable_to_non_nullable
as String,modelName: null == modelName ? _self.modelName : modelName // ignore: cast_nullable_to_non_nullable
as String,stage: null == stage ? _self.stage : stage // ignore: cast_nullable_to_non_nullable
as Stage,qty: null == qty ? _self.qty : qty // ignore: cast_nullable_to_non_nullable
as int,rate: null == rate ? _self.rate : rate // ignore: cast_nullable_to_non_nullable
as double,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [PayrollDetail].
extension PayrollDetailPatterns on PayrollDetail {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PayrollDetail value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PayrollDetail() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PayrollDetail value)  $default,){
final _that = this;
switch (_that) {
case _PayrollDetail():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PayrollDetail value)?  $default,){
final _that = this;
switch (_that) {
case _PayrollDetail() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: jDate)  DateTime date, @JsonKey(name: 'batch_code', fromJson: jString)  String batchCode, @JsonKey(name: 'model_name', fromJson: jStringDash)  String modelName, @JsonKey(fromJson: jStage)  Stage stage, @JsonKey(fromJson: jInt)  int qty, @JsonKey(name: 'rate_uzs', fromJson: jDouble)  double rate, @JsonKey(name: 'amount_uzs', fromJson: jDouble)  double amount)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PayrollDetail() when $default != null:
return $default(_that.date,_that.batchCode,_that.modelName,_that.stage,_that.qty,_that.rate,_that.amount);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: jDate)  DateTime date, @JsonKey(name: 'batch_code', fromJson: jString)  String batchCode, @JsonKey(name: 'model_name', fromJson: jStringDash)  String modelName, @JsonKey(fromJson: jStage)  Stage stage, @JsonKey(fromJson: jInt)  int qty, @JsonKey(name: 'rate_uzs', fromJson: jDouble)  double rate, @JsonKey(name: 'amount_uzs', fromJson: jDouble)  double amount)  $default,) {final _that = this;
switch (_that) {
case _PayrollDetail():
return $default(_that.date,_that.batchCode,_that.modelName,_that.stage,_that.qty,_that.rate,_that.amount);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: jDate)  DateTime date, @JsonKey(name: 'batch_code', fromJson: jString)  String batchCode, @JsonKey(name: 'model_name', fromJson: jStringDash)  String modelName, @JsonKey(fromJson: jStage)  Stage stage, @JsonKey(fromJson: jInt)  int qty, @JsonKey(name: 'rate_uzs', fromJson: jDouble)  double rate, @JsonKey(name: 'amount_uzs', fromJson: jDouble)  double amount)?  $default,) {final _that = this;
switch (_that) {
case _PayrollDetail() when $default != null:
return $default(_that.date,_that.batchCode,_that.modelName,_that.stage,_that.qty,_that.rate,_that.amount);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable(createToJson: false)

class _PayrollDetail implements PayrollDetail {
  const _PayrollDetail({@JsonKey(fromJson: jDate) required this.date, @JsonKey(name: 'batch_code', fromJson: jString) required this.batchCode, @JsonKey(name: 'model_name', fromJson: jStringDash) required this.modelName, @JsonKey(fromJson: jStage) required this.stage, @JsonKey(fromJson: jInt) required this.qty, @JsonKey(name: 'rate_uzs', fromJson: jDouble) required this.rate, @JsonKey(name: 'amount_uzs', fromJson: jDouble) required this.amount});
  factory _PayrollDetail.fromJson(Map<String, dynamic> json) => _$PayrollDetailFromJson(json);

@override@JsonKey(fromJson: jDate) final  DateTime date;
@override@JsonKey(name: 'batch_code', fromJson: jString) final  String batchCode;
@override@JsonKey(name: 'model_name', fromJson: jStringDash) final  String modelName;
@override@JsonKey(fromJson: jStage) final  Stage stage;
@override@JsonKey(fromJson: jInt) final  int qty;
@override@JsonKey(name: 'rate_uzs', fromJson: jDouble) final  double rate;
@override@JsonKey(name: 'amount_uzs', fromJson: jDouble) final  double amount;

/// Create a copy of PayrollDetail
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PayrollDetailCopyWith<_PayrollDetail> get copyWith => __$PayrollDetailCopyWithImpl<_PayrollDetail>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PayrollDetail&&(identical(other.date, date) || other.date == date)&&(identical(other.batchCode, batchCode) || other.batchCode == batchCode)&&(identical(other.modelName, modelName) || other.modelName == modelName)&&(identical(other.stage, stage) || other.stage == stage)&&(identical(other.qty, qty) || other.qty == qty)&&(identical(other.rate, rate) || other.rate == rate)&&(identical(other.amount, amount) || other.amount == amount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,date,batchCode,modelName,stage,qty,rate,amount);
}

@override
String toString() {
    return 'PayrollDetail(date: $date, batchCode: $batchCode, modelName: $modelName, stage: $stage, qty: $qty, rate: $rate, amount: $amount)';
}


}

/// @nodoc
abstract mixin class _$PayrollDetailCopyWith<$Res> implements $PayrollDetailCopyWith<$Res> {
  factory _$PayrollDetailCopyWith(_PayrollDetail value, $Res Function(_PayrollDetail) _then) = __$PayrollDetailCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: jDate) DateTime date,@JsonKey(name: 'batch_code', fromJson: jString) String batchCode,@JsonKey(name: 'model_name', fromJson: jStringDash) String modelName,@JsonKey(fromJson: jStage) Stage stage,@JsonKey(fromJson: jInt) int qty,@JsonKey(name: 'rate_uzs', fromJson: jDouble) double rate,@JsonKey(name: 'amount_uzs', fromJson: jDouble) double amount
});




}
/// @nodoc
class __$PayrollDetailCopyWithImpl<$Res>
    implements _$PayrollDetailCopyWith<$Res> {
  __$PayrollDetailCopyWithImpl(this._self, this._then);

  final _PayrollDetail _self;
  final $Res Function(_PayrollDetail) _then;

/// Create a copy of PayrollDetail
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? date = null,Object? batchCode = null,Object? modelName = null,Object? stage = null,Object? qty = null,Object? rate = null,Object? amount = null,}) {
  return _then(_PayrollDetail(
date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime,batchCode: null == batchCode ? _self.batchCode : batchCode // ignore: cast_nullable_to_non_nullable
as String,modelName: null == modelName ? _self.modelName : modelName // ignore: cast_nullable_to_non_nullable
as String,stage: null == stage ? _self.stage : stage // ignore: cast_nullable_to_non_nullable
as Stage,qty: null == qty ? _self.qty : qty // ignore: cast_nullable_to_non_nullable
as int,rate: null == rate ? _self.rate : rate // ignore: cast_nullable_to_non_nullable
as double,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}

/// @nodoc
mixin _$Payment {

 int get id; bool get isAdvance; double get amount; DateTime get date; String? get note;
/// Create a copy of Payment
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PaymentCopyWith<Payment> get copyWith => _$PaymentCopyWithImpl<Payment>(this as Payment, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as Payment;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Payment&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.isAdvance, _this.isAdvance) || other.isAdvance == _this.isAdvance)&&(identical(other.amount, _this.amount) || other.amount == _this.amount)&&(identical(other.date, _this.date) || other.date == _this.date)&&(identical(other.note, _this.note) || other.note == _this.note));
}


@override
int get hashCode {
  final _this = this as Payment;
  return Object.hash(runtimeType,_this.id,_this.isAdvance,_this.amount,_this.date,_this.note);
}

@override
String toString() {
  final _this = this as Payment;
  return 'Payment(id: ${_this.id}, isAdvance: ${_this.isAdvance}, amount: ${_this.amount}, date: ${_this.date}, note: ${_this.note})';
}


}

/// @nodoc
abstract mixin class $PaymentCopyWith<$Res>  {
  factory $PaymentCopyWith(Payment value, $Res Function(Payment) _then) = _$PaymentCopyWithImpl;
@useResult
$Res call({
 int id, bool isAdvance, double amount, DateTime date, String? note
});




}
/// @nodoc
class _$PaymentCopyWithImpl<$Res>
    implements $PaymentCopyWith<$Res> {
  _$PaymentCopyWithImpl(this._self, this._then);

  final Payment _self;
  final $Res Function(Payment) _then;

/// Create a copy of Payment
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? isAdvance = null,Object? amount = null,Object? date = null,Object? note = freezed,}) {
  return _then(Payment(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,isAdvance: null == isAdvance ? _self.isAdvance : isAdvance // ignore: cast_nullable_to_non_nullable
as bool,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as double,date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [Payment].
extension PaymentPatterns on Payment {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Payment value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Payment() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Payment value)  $default,){
final _that = this;
switch (_that) {
case _Payment():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Payment value)?  $default,){
final _that = this;
switch (_that) {
case _Payment() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  bool isAdvance,  double amount,  DateTime date,  String? note)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Payment() when $default != null:
return $default(_that.id,_that.isAdvance,_that.amount,_that.date,_that.note);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  bool isAdvance,  double amount,  DateTime date,  String? note)  $default,) {final _that = this;
switch (_that) {
case _Payment():
return $default(_that.id,_that.isAdvance,_that.amount,_that.date,_that.note);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  bool isAdvance,  double amount,  DateTime date,  String? note)?  $default,) {final _that = this;
switch (_that) {
case _Payment() when $default != null:
return $default(_that.id,_that.isAdvance,_that.amount,_that.date,_that.note);case _:
  return null;

}
}

}

/// @nodoc


class _Payment implements Payment {
  const _Payment({required this.id, required this.isAdvance, required this.amount, required this.date, required this.note});
  

@override final  int id;
@override final  bool isAdvance;
@override final  double amount;
@override final  DateTime date;
@override final  String? note;

/// Create a copy of Payment
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PaymentCopyWith<_Payment> get copyWith => __$PaymentCopyWithImpl<_Payment>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Payment&&(identical(other.id, id) || other.id == id)&&(identical(other.isAdvance, isAdvance) || other.isAdvance == isAdvance)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.date, date) || other.date == date)&&(identical(other.note, note) || other.note == note));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,isAdvance,amount,date,note);
}

@override
String toString() {
    return 'Payment(id: $id, isAdvance: $isAdvance, amount: $amount, date: $date, note: $note)';
}


}

/// @nodoc
abstract mixin class _$PaymentCopyWith<$Res> implements $PaymentCopyWith<$Res> {
  factory _$PaymentCopyWith(_Payment value, $Res Function(_Payment) _then) = __$PaymentCopyWithImpl;
@override @useResult
$Res call({
 int id, bool isAdvance, double amount, DateTime date, String? note
});




}
/// @nodoc
class __$PaymentCopyWithImpl<$Res>
    implements _$PaymentCopyWith<$Res> {
  __$PaymentCopyWithImpl(this._self, this._then);

  final _Payment _self;
  final $Res Function(_Payment) _then;

/// Create a copy of Payment
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? isAdvance = null,Object? amount = null,Object? date = null,Object? note = freezed,}) {
  return _then(_Payment(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,isAdvance: null == isAdvance ? _self.isAdvance : isAdvance // ignore: cast_nullable_to_non_nullable
as bool,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as double,date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc
mixin _$WorkerPayroll {

 PayrollRow get summary; List<PayrollDetail> get works; List<Payment> get payments;
/// Create a copy of WorkerPayroll
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WorkerPayrollCopyWith<WorkerPayroll> get copyWith => _$WorkerPayrollCopyWithImpl<WorkerPayroll>(this as WorkerPayroll, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as WorkerPayroll;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WorkerPayroll&&(identical(other.summary, _this.summary) || other.summary == _this.summary)&&const DeepCollectionEquality().equals(other.works, _this.works)&&const DeepCollectionEquality().equals(other.payments, _this.payments));
}


@override
int get hashCode {
  final _this = this as WorkerPayroll;
  return Object.hash(runtimeType,_this.summary,const DeepCollectionEquality().hash(_this.works),const DeepCollectionEquality().hash(_this.payments));
}

@override
String toString() {
  final _this = this as WorkerPayroll;
  return 'WorkerPayroll(summary: ${_this.summary}, works: ${_this.works}, payments: ${_this.payments})';
}


}

/// @nodoc
abstract mixin class $WorkerPayrollCopyWith<$Res>  {
  factory $WorkerPayrollCopyWith(WorkerPayroll value, $Res Function(WorkerPayroll) _then) = _$WorkerPayrollCopyWithImpl;
@useResult
$Res call({
 PayrollRow summary, List<PayrollDetail> works, List<Payment> payments
});


$PayrollRowCopyWith<$Res> get summary;

}
/// @nodoc
class _$WorkerPayrollCopyWithImpl<$Res>
    implements $WorkerPayrollCopyWith<$Res> {
  _$WorkerPayrollCopyWithImpl(this._self, this._then);

  final WorkerPayroll _self;
  final $Res Function(WorkerPayroll) _then;

/// Create a copy of WorkerPayroll
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? summary = null,Object? works = null,Object? payments = null,}) {
  return _then(WorkerPayroll(
summary: null == summary ? _self.summary : summary // ignore: cast_nullable_to_non_nullable
as PayrollRow,works: null == works ? _self.works : works // ignore: cast_nullable_to_non_nullable
as List<PayrollDetail>,payments: null == payments ? _self.payments : payments // ignore: cast_nullable_to_non_nullable
as List<Payment>,
  ));
}
/// Create a copy of WorkerPayroll
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PayrollRowCopyWith<$Res> get summary {
  
  return $PayrollRowCopyWith<$Res>(_self.summary, (value) {
    return _then(_self.copyWith(summary: value));
  });
}
}


/// Adds pattern-matching-related methods to [WorkerPayroll].
extension WorkerPayrollPatterns on WorkerPayroll {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WorkerPayroll value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WorkerPayroll() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WorkerPayroll value)  $default,){
final _that = this;
switch (_that) {
case _WorkerPayroll():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WorkerPayroll value)?  $default,){
final _that = this;
switch (_that) {
case _WorkerPayroll() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( PayrollRow summary,  List<PayrollDetail> works,  List<Payment> payments)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WorkerPayroll() when $default != null:
return $default(_that.summary,_that.works,_that.payments);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( PayrollRow summary,  List<PayrollDetail> works,  List<Payment> payments)  $default,) {final _that = this;
switch (_that) {
case _WorkerPayroll():
return $default(_that.summary,_that.works,_that.payments);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( PayrollRow summary,  List<PayrollDetail> works,  List<Payment> payments)?  $default,) {final _that = this;
switch (_that) {
case _WorkerPayroll() when $default != null:
return $default(_that.summary,_that.works,_that.payments);case _:
  return null;

}
}

}

/// @nodoc


class _WorkerPayroll implements WorkerPayroll {
  const _WorkerPayroll({required this.summary, required  List<PayrollDetail> works, required  List<Payment> payments}): _works = works,_payments = payments;
  

@override final  PayrollRow summary;
 final  List<PayrollDetail> _works;
@override List<PayrollDetail> get works {
  if (_works is EqualUnmodifiableListView) return _works;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_works);
}

 final  List<Payment> _payments;
@override List<Payment> get payments {
  if (_payments is EqualUnmodifiableListView) return _payments;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_payments);
}


/// Create a copy of WorkerPayroll
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WorkerPayrollCopyWith<_WorkerPayroll> get copyWith => __$WorkerPayrollCopyWithImpl<_WorkerPayroll>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WorkerPayroll&&(identical(other.summary, summary) || other.summary == summary)&&const DeepCollectionEquality().equals(other.works, _works)&&const DeepCollectionEquality().equals(other.payments, _payments));
}


@override
int get hashCode {
    return Object.hash(runtimeType,summary,const DeepCollectionEquality().hash(_works),const DeepCollectionEquality().hash(_payments));
}

@override
String toString() {
    return 'WorkerPayroll(summary: $summary, works: $works, payments: $payments)';
}


}

/// @nodoc
abstract mixin class _$WorkerPayrollCopyWith<$Res> implements $WorkerPayrollCopyWith<$Res> {
  factory _$WorkerPayrollCopyWith(_WorkerPayroll value, $Res Function(_WorkerPayroll) _then) = __$WorkerPayrollCopyWithImpl;
@override @useResult
$Res call({
 PayrollRow summary, List<PayrollDetail> works, List<Payment> payments
});


@override $PayrollRowCopyWith<$Res> get summary;

}
/// @nodoc
class __$WorkerPayrollCopyWithImpl<$Res>
    implements _$WorkerPayrollCopyWith<$Res> {
  __$WorkerPayrollCopyWithImpl(this._self, this._then);

  final _WorkerPayroll _self;
  final $Res Function(_WorkerPayroll) _then;

/// Create a copy of WorkerPayroll
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? summary = null,Object? works = null,Object? payments = null,}) {
  return _then(_WorkerPayroll(
summary: null == summary ? _self.summary : summary // ignore: cast_nullable_to_non_nullable
as PayrollRow,works: null == works ? _self._works : works // ignore: cast_nullable_to_non_nullable
as List<PayrollDetail>,payments: null == payments ? _self._payments : payments // ignore: cast_nullable_to_non_nullable
as List<Payment>,
  ));
}

/// Create a copy of WorkerPayroll
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PayrollRowCopyWith<$Res> get summary {
  
  return $PayrollRowCopyWith<$Res>(_self.summary, (value) {
    return _then(_self.copyWith(summary: value));
  });
}
}

// dart format on
