// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'warehouse_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$RawMaterial {

@JsonKey(fromJson: jInt) int get id;@JsonKey(name: 'filial_id', fromJson: jInt) int get branchId;@JsonKey(fromJson: jString) String get name;@JsonKey(fromJson: jStringN) String? get color;@JsonKey(name: 'weight_kg', fromJson: jDouble) double get totalKg;@JsonKey(name: 'remaining_kg', fromJson: jDouble) double get remainingKg;@JsonKey(name: 'price_per_kg', fromJson: jDouble) double get pricePerKg;@JsonKey(fromJson: jCurrency) Currency get currency;@JsonKey(fromJson: jDate) DateTime get date;@JsonKey(fromJson: jStringN) String? get note;/// Dollarda kiritilgan bo'lsa — o'sha sanadagi kurs.
@JsonKey(fromJson: jDoubleN) double? get rate;/// Jami qiymat so'mda (kg × narx × kurs).
@JsonKey(name: 'total_uzs', fromJson: jDouble) double get totalUzs;
/// Create a copy of RawMaterial
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RawMaterialCopyWith<RawMaterial> get copyWith => _$RawMaterialCopyWithImpl<RawMaterial>(this as RawMaterial, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as RawMaterial;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RawMaterial&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.branchId, _this.branchId) || other.branchId == _this.branchId)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.color, _this.color) || other.color == _this.color)&&(identical(other.totalKg, _this.totalKg) || other.totalKg == _this.totalKg)&&(identical(other.remainingKg, _this.remainingKg) || other.remainingKg == _this.remainingKg)&&(identical(other.pricePerKg, _this.pricePerKg) || other.pricePerKg == _this.pricePerKg)&&(identical(other.currency, _this.currency) || other.currency == _this.currency)&&(identical(other.date, _this.date) || other.date == _this.date)&&(identical(other.note, _this.note) || other.note == _this.note)&&(identical(other.rate, _this.rate) || other.rate == _this.rate)&&(identical(other.totalUzs, _this.totalUzs) || other.totalUzs == _this.totalUzs));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as RawMaterial;
  return Object.hash(runtimeType,_this.id,_this.branchId,_this.name,_this.color,_this.totalKg,_this.remainingKg,_this.pricePerKg,_this.currency,_this.date,_this.note,_this.rate,_this.totalUzs);
}

@override
String toString() {
  final _this = this as RawMaterial;
  return 'RawMaterial(id: ${_this.id}, branchId: ${_this.branchId}, name: ${_this.name}, color: ${_this.color}, totalKg: ${_this.totalKg}, remainingKg: ${_this.remainingKg}, pricePerKg: ${_this.pricePerKg}, currency: ${_this.currency}, date: ${_this.date}, note: ${_this.note}, rate: ${_this.rate}, totalUzs: ${_this.totalUzs})';
}


}

/// @nodoc
abstract mixin class $RawMaterialCopyWith<$Res>  {
  factory $RawMaterialCopyWith(RawMaterial value, $Res Function(RawMaterial) _then) = _$RawMaterialCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: jInt) int id,@JsonKey(name: 'filial_id', fromJson: jInt) int branchId,@JsonKey(fromJson: jString) String name,@JsonKey(fromJson: jStringN) String? color,@JsonKey(name: 'weight_kg', fromJson: jDouble) double totalKg,@JsonKey(name: 'remaining_kg', fromJson: jDouble) double remainingKg,@JsonKey(name: 'price_per_kg', fromJson: jDouble) double pricePerKg,@JsonKey(fromJson: jCurrency) Currency currency,@JsonKey(fromJson: jDate) DateTime date,@JsonKey(fromJson: jStringN) String? note,@JsonKey(fromJson: jDoubleN) double? rate,@JsonKey(name: 'total_uzs', fromJson: jDouble) double totalUzs
});




}
/// @nodoc
class _$RawMaterialCopyWithImpl<$Res>
    implements $RawMaterialCopyWith<$Res> {
  _$RawMaterialCopyWithImpl(this._self, this._then);

  final RawMaterial _self;
  final $Res Function(RawMaterial) _then;

/// Create a copy of RawMaterial
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? branchId = null,Object? name = null,Object? color = freezed,Object? totalKg = null,Object? remainingKg = null,Object? pricePerKg = null,Object? currency = null,Object? date = null,Object? note = freezed,Object? rate = freezed,Object? totalUzs = null,}) {
  return _then(RawMaterial(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,branchId: null == branchId ? _self.branchId : branchId // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,color: freezed == color ? _self.color : color // ignore: cast_nullable_to_non_nullable
as String?,totalKg: null == totalKg ? _self.totalKg : totalKg // ignore: cast_nullable_to_non_nullable
as double,remainingKg: null == remainingKg ? _self.remainingKg : remainingKg // ignore: cast_nullable_to_non_nullable
as double,pricePerKg: null == pricePerKg ? _self.pricePerKg : pricePerKg // ignore: cast_nullable_to_non_nullable
as double,currency: null == currency ? _self.currency : currency // ignore: cast_nullable_to_non_nullable
as Currency,date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,rate: freezed == rate ? _self.rate : rate // ignore: cast_nullable_to_non_nullable
as double?,totalUzs: null == totalUzs ? _self.totalUzs : totalUzs // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [RawMaterial].
extension RawMaterialPatterns on RawMaterial {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RawMaterial value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RawMaterial() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RawMaterial value)  $default,){
final _that = this;
switch (_that) {
case _RawMaterial():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RawMaterial value)?  $default,){
final _that = this;
switch (_that) {
case _RawMaterial() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: jInt)  int id, @JsonKey(name: 'filial_id', fromJson: jInt)  int branchId, @JsonKey(fromJson: jString)  String name, @JsonKey(fromJson: jStringN)  String? color, @JsonKey(name: 'weight_kg', fromJson: jDouble)  double totalKg, @JsonKey(name: 'remaining_kg', fromJson: jDouble)  double remainingKg, @JsonKey(name: 'price_per_kg', fromJson: jDouble)  double pricePerKg, @JsonKey(fromJson: jCurrency)  Currency currency, @JsonKey(fromJson: jDate)  DateTime date, @JsonKey(fromJson: jStringN)  String? note, @JsonKey(fromJson: jDoubleN)  double? rate, @JsonKey(name: 'total_uzs', fromJson: jDouble)  double totalUzs)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RawMaterial() when $default != null:
return $default(_that.id,_that.branchId,_that.name,_that.color,_that.totalKg,_that.remainingKg,_that.pricePerKg,_that.currency,_that.date,_that.note,_that.rate,_that.totalUzs);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: jInt)  int id, @JsonKey(name: 'filial_id', fromJson: jInt)  int branchId, @JsonKey(fromJson: jString)  String name, @JsonKey(fromJson: jStringN)  String? color, @JsonKey(name: 'weight_kg', fromJson: jDouble)  double totalKg, @JsonKey(name: 'remaining_kg', fromJson: jDouble)  double remainingKg, @JsonKey(name: 'price_per_kg', fromJson: jDouble)  double pricePerKg, @JsonKey(fromJson: jCurrency)  Currency currency, @JsonKey(fromJson: jDate)  DateTime date, @JsonKey(fromJson: jStringN)  String? note, @JsonKey(fromJson: jDoubleN)  double? rate, @JsonKey(name: 'total_uzs', fromJson: jDouble)  double totalUzs)  $default,) {final _that = this;
switch (_that) {
case _RawMaterial():
return $default(_that.id,_that.branchId,_that.name,_that.color,_that.totalKg,_that.remainingKg,_that.pricePerKg,_that.currency,_that.date,_that.note,_that.rate,_that.totalUzs);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: jInt)  int id, @JsonKey(name: 'filial_id', fromJson: jInt)  int branchId, @JsonKey(fromJson: jString)  String name, @JsonKey(fromJson: jStringN)  String? color, @JsonKey(name: 'weight_kg', fromJson: jDouble)  double totalKg, @JsonKey(name: 'remaining_kg', fromJson: jDouble)  double remainingKg, @JsonKey(name: 'price_per_kg', fromJson: jDouble)  double pricePerKg, @JsonKey(fromJson: jCurrency)  Currency currency, @JsonKey(fromJson: jDate)  DateTime date, @JsonKey(fromJson: jStringN)  String? note, @JsonKey(fromJson: jDoubleN)  double? rate, @JsonKey(name: 'total_uzs', fromJson: jDouble)  double totalUzs)?  $default,) {final _that = this;
switch (_that) {
case _RawMaterial() when $default != null:
return $default(_that.id,_that.branchId,_that.name,_that.color,_that.totalKg,_that.remainingKg,_that.pricePerKg,_that.currency,_that.date,_that.note,_that.rate,_that.totalUzs);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable(createToJson: false)

class _RawMaterial extends RawMaterial {
  const _RawMaterial({@JsonKey(fromJson: jInt) required this.id, @JsonKey(name: 'filial_id', fromJson: jInt) required this.branchId, @JsonKey(fromJson: jString) required this.name, @JsonKey(fromJson: jStringN) required this.color, @JsonKey(name: 'weight_kg', fromJson: jDouble) required this.totalKg, @JsonKey(name: 'remaining_kg', fromJson: jDouble) required this.remainingKg, @JsonKey(name: 'price_per_kg', fromJson: jDouble) required this.pricePerKg, @JsonKey(fromJson: jCurrency) required this.currency, @JsonKey(fromJson: jDate) required this.date, @JsonKey(fromJson: jStringN) required this.note, @JsonKey(fromJson: jDoubleN) this.rate, @JsonKey(name: 'total_uzs', fromJson: jDouble) this.totalUzs = 0}): super._();
  factory _RawMaterial.fromJson(Map<String, dynamic> json) => _$RawMaterialFromJson(json);

@override@JsonKey(fromJson: jInt) final  int id;
@override@JsonKey(name: 'filial_id', fromJson: jInt) final  int branchId;
@override@JsonKey(fromJson: jString) final  String name;
@override@JsonKey(fromJson: jStringN) final  String? color;
@override@JsonKey(name: 'weight_kg', fromJson: jDouble) final  double totalKg;
@override@JsonKey(name: 'remaining_kg', fromJson: jDouble) final  double remainingKg;
@override@JsonKey(name: 'price_per_kg', fromJson: jDouble) final  double pricePerKg;
@override@JsonKey(fromJson: jCurrency) final  Currency currency;
@override@JsonKey(fromJson: jDate) final  DateTime date;
@override@JsonKey(fromJson: jStringN) final  String? note;
/// Dollarda kiritilgan bo'lsa — o'sha sanadagi kurs.
@override@JsonKey(fromJson: jDoubleN) final  double? rate;
/// Jami qiymat so'mda (kg × narx × kurs).
@override@JsonKey(name: 'total_uzs', fromJson: jDouble) final  double totalUzs;

/// Create a copy of RawMaterial
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RawMaterialCopyWith<_RawMaterial> get copyWith => __$RawMaterialCopyWithImpl<_RawMaterial>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RawMaterial&&(identical(other.id, id) || other.id == id)&&(identical(other.branchId, branchId) || other.branchId == branchId)&&(identical(other.name, name) || other.name == name)&&(identical(other.color, color) || other.color == color)&&(identical(other.totalKg, totalKg) || other.totalKg == totalKg)&&(identical(other.remainingKg, remainingKg) || other.remainingKg == remainingKg)&&(identical(other.pricePerKg, pricePerKg) || other.pricePerKg == pricePerKg)&&(identical(other.currency, currency) || other.currency == currency)&&(identical(other.date, date) || other.date == date)&&(identical(other.note, note) || other.note == note)&&(identical(other.rate, rate) || other.rate == rate)&&(identical(other.totalUzs, totalUzs) || other.totalUzs == totalUzs));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,branchId,name,color,totalKg,remainingKg,pricePerKg,currency,date,note,rate,totalUzs);
}

@override
String toString() {
    return 'RawMaterial(id: $id, branchId: $branchId, name: $name, color: $color, totalKg: $totalKg, remainingKg: $remainingKg, pricePerKg: $pricePerKg, currency: $currency, date: $date, note: $note, rate: $rate, totalUzs: $totalUzs)';
}


}

/// @nodoc
abstract mixin class _$RawMaterialCopyWith<$Res> implements $RawMaterialCopyWith<$Res> {
  factory _$RawMaterialCopyWith(_RawMaterial value, $Res Function(_RawMaterial) _then) = __$RawMaterialCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: jInt) int id,@JsonKey(name: 'filial_id', fromJson: jInt) int branchId,@JsonKey(fromJson: jString) String name,@JsonKey(fromJson: jStringN) String? color,@JsonKey(name: 'weight_kg', fromJson: jDouble) double totalKg,@JsonKey(name: 'remaining_kg', fromJson: jDouble) double remainingKg,@JsonKey(name: 'price_per_kg', fromJson: jDouble) double pricePerKg,@JsonKey(fromJson: jCurrency) Currency currency,@JsonKey(fromJson: jDate) DateTime date,@JsonKey(fromJson: jStringN) String? note,@JsonKey(fromJson: jDoubleN) double? rate,@JsonKey(name: 'total_uzs', fromJson: jDouble) double totalUzs
});




}
/// @nodoc
class __$RawMaterialCopyWithImpl<$Res>
    implements _$RawMaterialCopyWith<$Res> {
  __$RawMaterialCopyWithImpl(this._self, this._then);

  final _RawMaterial _self;
  final $Res Function(_RawMaterial) _then;

/// Create a copy of RawMaterial
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? branchId = null,Object? name = null,Object? color = freezed,Object? totalKg = null,Object? remainingKg = null,Object? pricePerKg = null,Object? currency = null,Object? date = null,Object? note = freezed,Object? rate = freezed,Object? totalUzs = null,}) {
  return _then(_RawMaterial(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,branchId: null == branchId ? _self.branchId : branchId // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,color: freezed == color ? _self.color : color // ignore: cast_nullable_to_non_nullable
as String?,totalKg: null == totalKg ? _self.totalKg : totalKg // ignore: cast_nullable_to_non_nullable
as double,remainingKg: null == remainingKg ? _self.remainingKg : remainingKg // ignore: cast_nullable_to_non_nullable
as double,pricePerKg: null == pricePerKg ? _self.pricePerKg : pricePerKg // ignore: cast_nullable_to_non_nullable
as double,currency: null == currency ? _self.currency : currency // ignore: cast_nullable_to_non_nullable
as Currency,date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,rate: freezed == rate ? _self.rate : rate // ignore: cast_nullable_to_non_nullable
as double?,totalUzs: null == totalUzs ? _self.totalUzs : totalUzs // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}

/// @nodoc
mixin _$RawMaterialInput {

 int get branchId; String get name; String? get color; double get kg; double get pricePerKg; Currency get currency; DateTime get date; String? get note;
/// Create a copy of RawMaterialInput
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RawMaterialInputCopyWith<RawMaterialInput> get copyWith => _$RawMaterialInputCopyWithImpl<RawMaterialInput>(this as RawMaterialInput, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as RawMaterialInput;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RawMaterialInput&&(identical(other.branchId, _this.branchId) || other.branchId == _this.branchId)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.color, _this.color) || other.color == _this.color)&&(identical(other.kg, _this.kg) || other.kg == _this.kg)&&(identical(other.pricePerKg, _this.pricePerKg) || other.pricePerKg == _this.pricePerKg)&&(identical(other.currency, _this.currency) || other.currency == _this.currency)&&(identical(other.date, _this.date) || other.date == _this.date)&&(identical(other.note, _this.note) || other.note == _this.note));
}


@override
int get hashCode {
  final _this = this as RawMaterialInput;
  return Object.hash(runtimeType,_this.branchId,_this.name,_this.color,_this.kg,_this.pricePerKg,_this.currency,_this.date,_this.note);
}

@override
String toString() {
  final _this = this as RawMaterialInput;
  return 'RawMaterialInput(branchId: ${_this.branchId}, name: ${_this.name}, color: ${_this.color}, kg: ${_this.kg}, pricePerKg: ${_this.pricePerKg}, currency: ${_this.currency}, date: ${_this.date}, note: ${_this.note})';
}


}

/// @nodoc
abstract mixin class $RawMaterialInputCopyWith<$Res>  {
  factory $RawMaterialInputCopyWith(RawMaterialInput value, $Res Function(RawMaterialInput) _then) = _$RawMaterialInputCopyWithImpl;
@useResult
$Res call({
 int branchId, String name, String? color, double kg, double pricePerKg, Currency currency, DateTime date, String? note
});




}
/// @nodoc
class _$RawMaterialInputCopyWithImpl<$Res>
    implements $RawMaterialInputCopyWith<$Res> {
  _$RawMaterialInputCopyWithImpl(this._self, this._then);

  final RawMaterialInput _self;
  final $Res Function(RawMaterialInput) _then;

/// Create a copy of RawMaterialInput
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? branchId = null,Object? name = null,Object? color = freezed,Object? kg = null,Object? pricePerKg = null,Object? currency = null,Object? date = null,Object? note = freezed,}) {
  return _then(RawMaterialInput(
branchId: null == branchId ? _self.branchId : branchId // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,color: freezed == color ? _self.color : color // ignore: cast_nullable_to_non_nullable
as String?,kg: null == kg ? _self.kg : kg // ignore: cast_nullable_to_non_nullable
as double,pricePerKg: null == pricePerKg ? _self.pricePerKg : pricePerKg // ignore: cast_nullable_to_non_nullable
as double,currency: null == currency ? _self.currency : currency // ignore: cast_nullable_to_non_nullable
as Currency,date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [RawMaterialInput].
extension RawMaterialInputPatterns on RawMaterialInput {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RawMaterialInput value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RawMaterialInput() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RawMaterialInput value)  $default,){
final _that = this;
switch (_that) {
case _RawMaterialInput():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RawMaterialInput value)?  $default,){
final _that = this;
switch (_that) {
case _RawMaterialInput() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int branchId,  String name,  String? color,  double kg,  double pricePerKg,  Currency currency,  DateTime date,  String? note)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RawMaterialInput() when $default != null:
return $default(_that.branchId,_that.name,_that.color,_that.kg,_that.pricePerKg,_that.currency,_that.date,_that.note);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int branchId,  String name,  String? color,  double kg,  double pricePerKg,  Currency currency,  DateTime date,  String? note)  $default,) {final _that = this;
switch (_that) {
case _RawMaterialInput():
return $default(_that.branchId,_that.name,_that.color,_that.kg,_that.pricePerKg,_that.currency,_that.date,_that.note);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int branchId,  String name,  String? color,  double kg,  double pricePerKg,  Currency currency,  DateTime date,  String? note)?  $default,) {final _that = this;
switch (_that) {
case _RawMaterialInput() when $default != null:
return $default(_that.branchId,_that.name,_that.color,_that.kg,_that.pricePerKg,_that.currency,_that.date,_that.note);case _:
  return null;

}
}

}

/// @nodoc


class _RawMaterialInput extends RawMaterialInput {
  const _RawMaterialInput({required this.branchId, required this.name, required this.color, required this.kg, required this.pricePerKg, required this.currency, required this.date, required this.note}): super._();
  

@override final  int branchId;
@override final  String name;
@override final  String? color;
@override final  double kg;
@override final  double pricePerKg;
@override final  Currency currency;
@override final  DateTime date;
@override final  String? note;

/// Create a copy of RawMaterialInput
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RawMaterialInputCopyWith<_RawMaterialInput> get copyWith => __$RawMaterialInputCopyWithImpl<_RawMaterialInput>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RawMaterialInput&&(identical(other.branchId, branchId) || other.branchId == branchId)&&(identical(other.name, name) || other.name == name)&&(identical(other.color, color) || other.color == color)&&(identical(other.kg, kg) || other.kg == kg)&&(identical(other.pricePerKg, pricePerKg) || other.pricePerKg == pricePerKg)&&(identical(other.currency, currency) || other.currency == currency)&&(identical(other.date, date) || other.date == date)&&(identical(other.note, note) || other.note == note));
}


@override
int get hashCode {
    return Object.hash(runtimeType,branchId,name,color,kg,pricePerKg,currency,date,note);
}

@override
String toString() {
    return 'RawMaterialInput(branchId: $branchId, name: $name, color: $color, kg: $kg, pricePerKg: $pricePerKg, currency: $currency, date: $date, note: $note)';
}


}

/// @nodoc
abstract mixin class _$RawMaterialInputCopyWith<$Res> implements $RawMaterialInputCopyWith<$Res> {
  factory _$RawMaterialInputCopyWith(_RawMaterialInput value, $Res Function(_RawMaterialInput) _then) = __$RawMaterialInputCopyWithImpl;
@override @useResult
$Res call({
 int branchId, String name, String? color, double kg, double pricePerKg, Currency currency, DateTime date, String? note
});




}
/// @nodoc
class __$RawMaterialInputCopyWithImpl<$Res>
    implements _$RawMaterialInputCopyWith<$Res> {
  __$RawMaterialInputCopyWithImpl(this._self, this._then);

  final _RawMaterialInput _self;
  final $Res Function(_RawMaterialInput) _then;

/// Create a copy of RawMaterialInput
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? branchId = null,Object? name = null,Object? color = freezed,Object? kg = null,Object? pricePerKg = null,Object? currency = null,Object? date = null,Object? note = freezed,}) {
  return _then(_RawMaterialInput(
branchId: null == branchId ? _self.branchId : branchId // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,color: freezed == color ? _self.color : color // ignore: cast_nullable_to_non_nullable
as String?,kg: null == kg ? _self.kg : kg // ignore: cast_nullable_to_non_nullable
as double,pricePerKg: null == pricePerKg ? _self.pricePerKg : pricePerKg // ignore: cast_nullable_to_non_nullable
as double,currency: null == currency ? _self.currency : currency // ignore: cast_nullable_to_non_nullable
as Currency,date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$Expense {

@JsonKey(fromJson: jInt) int get id;@JsonKey(name: 'filial_id', fromJson: jInt) int get branchId;@JsonKey(fromJson: jString) String get name;@JsonKey(fromJson: jDouble) double get amount;@JsonKey(fromJson: jCurrency) Currency get currency;@JsonKey(name: 'amount_uzs', fromJson: jDouble) double get amountUzs;@JsonKey(fromJson: jDate) DateTime get date;@JsonKey(fromJson: jStringN) String? get note;
/// Create a copy of Expense
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ExpenseCopyWith<Expense> get copyWith => _$ExpenseCopyWithImpl<Expense>(this as Expense, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as Expense;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Expense&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.branchId, _this.branchId) || other.branchId == _this.branchId)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.amount, _this.amount) || other.amount == _this.amount)&&(identical(other.currency, _this.currency) || other.currency == _this.currency)&&(identical(other.amountUzs, _this.amountUzs) || other.amountUzs == _this.amountUzs)&&(identical(other.date, _this.date) || other.date == _this.date)&&(identical(other.note, _this.note) || other.note == _this.note));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Expense;
  return Object.hash(runtimeType,_this.id,_this.branchId,_this.name,_this.amount,_this.currency,_this.amountUzs,_this.date,_this.note);
}

@override
String toString() {
  final _this = this as Expense;
  return 'Expense(id: ${_this.id}, branchId: ${_this.branchId}, name: ${_this.name}, amount: ${_this.amount}, currency: ${_this.currency}, amountUzs: ${_this.amountUzs}, date: ${_this.date}, note: ${_this.note})';
}


}

/// @nodoc
abstract mixin class $ExpenseCopyWith<$Res>  {
  factory $ExpenseCopyWith(Expense value, $Res Function(Expense) _then) = _$ExpenseCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: jInt) int id,@JsonKey(name: 'filial_id', fromJson: jInt) int branchId,@JsonKey(fromJson: jString) String name,@JsonKey(fromJson: jDouble) double amount,@JsonKey(fromJson: jCurrency) Currency currency,@JsonKey(name: 'amount_uzs', fromJson: jDouble) double amountUzs,@JsonKey(fromJson: jDate) DateTime date,@JsonKey(fromJson: jStringN) String? note
});




}
/// @nodoc
class _$ExpenseCopyWithImpl<$Res>
    implements $ExpenseCopyWith<$Res> {
  _$ExpenseCopyWithImpl(this._self, this._then);

  final Expense _self;
  final $Res Function(Expense) _then;

/// Create a copy of Expense
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? branchId = null,Object? name = null,Object? amount = null,Object? currency = null,Object? amountUzs = null,Object? date = null,Object? note = freezed,}) {
  return _then(Expense(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,branchId: null == branchId ? _self.branchId : branchId // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as double,currency: null == currency ? _self.currency : currency // ignore: cast_nullable_to_non_nullable
as Currency,amountUzs: null == amountUzs ? _self.amountUzs : amountUzs // ignore: cast_nullable_to_non_nullable
as double,date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [Expense].
extension ExpensePatterns on Expense {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Expense value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Expense() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Expense value)  $default,){
final _that = this;
switch (_that) {
case _Expense():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Expense value)?  $default,){
final _that = this;
switch (_that) {
case _Expense() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: jInt)  int id, @JsonKey(name: 'filial_id', fromJson: jInt)  int branchId, @JsonKey(fromJson: jString)  String name, @JsonKey(fromJson: jDouble)  double amount, @JsonKey(fromJson: jCurrency)  Currency currency, @JsonKey(name: 'amount_uzs', fromJson: jDouble)  double amountUzs, @JsonKey(fromJson: jDate)  DateTime date, @JsonKey(fromJson: jStringN)  String? note)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Expense() when $default != null:
return $default(_that.id,_that.branchId,_that.name,_that.amount,_that.currency,_that.amountUzs,_that.date,_that.note);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: jInt)  int id, @JsonKey(name: 'filial_id', fromJson: jInt)  int branchId, @JsonKey(fromJson: jString)  String name, @JsonKey(fromJson: jDouble)  double amount, @JsonKey(fromJson: jCurrency)  Currency currency, @JsonKey(name: 'amount_uzs', fromJson: jDouble)  double amountUzs, @JsonKey(fromJson: jDate)  DateTime date, @JsonKey(fromJson: jStringN)  String? note)  $default,) {final _that = this;
switch (_that) {
case _Expense():
return $default(_that.id,_that.branchId,_that.name,_that.amount,_that.currency,_that.amountUzs,_that.date,_that.note);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: jInt)  int id, @JsonKey(name: 'filial_id', fromJson: jInt)  int branchId, @JsonKey(fromJson: jString)  String name, @JsonKey(fromJson: jDouble)  double amount, @JsonKey(fromJson: jCurrency)  Currency currency, @JsonKey(name: 'amount_uzs', fromJson: jDouble)  double amountUzs, @JsonKey(fromJson: jDate)  DateTime date, @JsonKey(fromJson: jStringN)  String? note)?  $default,) {final _that = this;
switch (_that) {
case _Expense() when $default != null:
return $default(_that.id,_that.branchId,_that.name,_that.amount,_that.currency,_that.amountUzs,_that.date,_that.note);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable(createToJson: false)

class _Expense implements Expense {
  const _Expense({@JsonKey(fromJson: jInt) required this.id, @JsonKey(name: 'filial_id', fromJson: jInt) required this.branchId, @JsonKey(fromJson: jString) required this.name, @JsonKey(fromJson: jDouble) required this.amount, @JsonKey(fromJson: jCurrency) required this.currency, @JsonKey(name: 'amount_uzs', fromJson: jDouble) required this.amountUzs, @JsonKey(fromJson: jDate) required this.date, @JsonKey(fromJson: jStringN) required this.note});
  factory _Expense.fromJson(Map<String, dynamic> json) => _$ExpenseFromJson(json);

@override@JsonKey(fromJson: jInt) final  int id;
@override@JsonKey(name: 'filial_id', fromJson: jInt) final  int branchId;
@override@JsonKey(fromJson: jString) final  String name;
@override@JsonKey(fromJson: jDouble) final  double amount;
@override@JsonKey(fromJson: jCurrency) final  Currency currency;
@override@JsonKey(name: 'amount_uzs', fromJson: jDouble) final  double amountUzs;
@override@JsonKey(fromJson: jDate) final  DateTime date;
@override@JsonKey(fromJson: jStringN) final  String? note;

/// Create a copy of Expense
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ExpenseCopyWith<_Expense> get copyWith => __$ExpenseCopyWithImpl<_Expense>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Expense&&(identical(other.id, id) || other.id == id)&&(identical(other.branchId, branchId) || other.branchId == branchId)&&(identical(other.name, name) || other.name == name)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.currency, currency) || other.currency == currency)&&(identical(other.amountUzs, amountUzs) || other.amountUzs == amountUzs)&&(identical(other.date, date) || other.date == date)&&(identical(other.note, note) || other.note == note));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,branchId,name,amount,currency,amountUzs,date,note);
}

@override
String toString() {
    return 'Expense(id: $id, branchId: $branchId, name: $name, amount: $amount, currency: $currency, amountUzs: $amountUzs, date: $date, note: $note)';
}


}

/// @nodoc
abstract mixin class _$ExpenseCopyWith<$Res> implements $ExpenseCopyWith<$Res> {
  factory _$ExpenseCopyWith(_Expense value, $Res Function(_Expense) _then) = __$ExpenseCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: jInt) int id,@JsonKey(name: 'filial_id', fromJson: jInt) int branchId,@JsonKey(fromJson: jString) String name,@JsonKey(fromJson: jDouble) double amount,@JsonKey(fromJson: jCurrency) Currency currency,@JsonKey(name: 'amount_uzs', fromJson: jDouble) double amountUzs,@JsonKey(fromJson: jDate) DateTime date,@JsonKey(fromJson: jStringN) String? note
});




}
/// @nodoc
class __$ExpenseCopyWithImpl<$Res>
    implements _$ExpenseCopyWith<$Res> {
  __$ExpenseCopyWithImpl(this._self, this._then);

  final _Expense _self;
  final $Res Function(_Expense) _then;

/// Create a copy of Expense
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? branchId = null,Object? name = null,Object? amount = null,Object? currency = null,Object? amountUzs = null,Object? date = null,Object? note = freezed,}) {
  return _then(_Expense(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,branchId: null == branchId ? _self.branchId : branchId // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as double,currency: null == currency ? _self.currency : currency // ignore: cast_nullable_to_non_nullable
as Currency,amountUzs: null == amountUzs ? _self.amountUzs : amountUzs // ignore: cast_nullable_to_non_nullable
as double,date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc
mixin _$ExpenseInput {

 int get branchId; String get name; double get amount; Currency get currency; DateTime get date; String? get note;
/// Create a copy of ExpenseInput
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ExpenseInputCopyWith<ExpenseInput> get copyWith => _$ExpenseInputCopyWithImpl<ExpenseInput>(this as ExpenseInput, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ExpenseInput;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ExpenseInput&&(identical(other.branchId, _this.branchId) || other.branchId == _this.branchId)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.amount, _this.amount) || other.amount == _this.amount)&&(identical(other.currency, _this.currency) || other.currency == _this.currency)&&(identical(other.date, _this.date) || other.date == _this.date)&&(identical(other.note, _this.note) || other.note == _this.note));
}


@override
int get hashCode {
  final _this = this as ExpenseInput;
  return Object.hash(runtimeType,_this.branchId,_this.name,_this.amount,_this.currency,_this.date,_this.note);
}

@override
String toString() {
  final _this = this as ExpenseInput;
  return 'ExpenseInput(branchId: ${_this.branchId}, name: ${_this.name}, amount: ${_this.amount}, currency: ${_this.currency}, date: ${_this.date}, note: ${_this.note})';
}


}

/// @nodoc
abstract mixin class $ExpenseInputCopyWith<$Res>  {
  factory $ExpenseInputCopyWith(ExpenseInput value, $Res Function(ExpenseInput) _then) = _$ExpenseInputCopyWithImpl;
@useResult
$Res call({
 int branchId, String name, double amount, Currency currency, DateTime date, String? note
});




}
/// @nodoc
class _$ExpenseInputCopyWithImpl<$Res>
    implements $ExpenseInputCopyWith<$Res> {
  _$ExpenseInputCopyWithImpl(this._self, this._then);

  final ExpenseInput _self;
  final $Res Function(ExpenseInput) _then;

/// Create a copy of ExpenseInput
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? branchId = null,Object? name = null,Object? amount = null,Object? currency = null,Object? date = null,Object? note = freezed,}) {
  return _then(ExpenseInput(
branchId: null == branchId ? _self.branchId : branchId // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as double,currency: null == currency ? _self.currency : currency // ignore: cast_nullable_to_non_nullable
as Currency,date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ExpenseInput].
extension ExpenseInputPatterns on ExpenseInput {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ExpenseInput value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ExpenseInput() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ExpenseInput value)  $default,){
final _that = this;
switch (_that) {
case _ExpenseInput():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ExpenseInput value)?  $default,){
final _that = this;
switch (_that) {
case _ExpenseInput() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int branchId,  String name,  double amount,  Currency currency,  DateTime date,  String? note)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ExpenseInput() when $default != null:
return $default(_that.branchId,_that.name,_that.amount,_that.currency,_that.date,_that.note);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int branchId,  String name,  double amount,  Currency currency,  DateTime date,  String? note)  $default,) {final _that = this;
switch (_that) {
case _ExpenseInput():
return $default(_that.branchId,_that.name,_that.amount,_that.currency,_that.date,_that.note);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int branchId,  String name,  double amount,  Currency currency,  DateTime date,  String? note)?  $default,) {final _that = this;
switch (_that) {
case _ExpenseInput() when $default != null:
return $default(_that.branchId,_that.name,_that.amount,_that.currency,_that.date,_that.note);case _:
  return null;

}
}

}

/// @nodoc


class _ExpenseInput extends ExpenseInput {
  const _ExpenseInput({required this.branchId, required this.name, required this.amount, required this.currency, required this.date, required this.note}): super._();
  

@override final  int branchId;
@override final  String name;
@override final  double amount;
@override final  Currency currency;
@override final  DateTime date;
@override final  String? note;

/// Create a copy of ExpenseInput
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ExpenseInputCopyWith<_ExpenseInput> get copyWith => __$ExpenseInputCopyWithImpl<_ExpenseInput>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ExpenseInput&&(identical(other.branchId, branchId) || other.branchId == branchId)&&(identical(other.name, name) || other.name == name)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.currency, currency) || other.currency == currency)&&(identical(other.date, date) || other.date == date)&&(identical(other.note, note) || other.note == note));
}


@override
int get hashCode {
    return Object.hash(runtimeType,branchId,name,amount,currency,date,note);
}

@override
String toString() {
    return 'ExpenseInput(branchId: $branchId, name: $name, amount: $amount, currency: $currency, date: $date, note: $note)';
}


}

/// @nodoc
abstract mixin class _$ExpenseInputCopyWith<$Res> implements $ExpenseInputCopyWith<$Res> {
  factory _$ExpenseInputCopyWith(_ExpenseInput value, $Res Function(_ExpenseInput) _then) = __$ExpenseInputCopyWithImpl;
@override @useResult
$Res call({
 int branchId, String name, double amount, Currency currency, DateTime date, String? note
});




}
/// @nodoc
class __$ExpenseInputCopyWithImpl<$Res>
    implements _$ExpenseInputCopyWith<$Res> {
  __$ExpenseInputCopyWithImpl(this._self, this._then);

  final _ExpenseInput _self;
  final $Res Function(_ExpenseInput) _then;

/// Create a copy of ExpenseInput
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? branchId = null,Object? name = null,Object? amount = null,Object? currency = null,Object? date = null,Object? note = freezed,}) {
  return _then(_ExpenseInput(
branchId: null == branchId ? _self.branchId : branchId // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as double,currency: null == currency ? _self.currency : currency // ignore: cast_nullable_to_non_nullable
as Currency,date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$CurrencyRate {

@JsonKey(fromJson: jDate) DateTime get date;@JsonKey(name: 'usd_uzs', fromJson: jDouble) double get usdToUzs;
/// Create a copy of CurrencyRate
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CurrencyRateCopyWith<CurrencyRate> get copyWith => _$CurrencyRateCopyWithImpl<CurrencyRate>(this as CurrencyRate, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as CurrencyRate;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CurrencyRate&&(identical(other.date, _this.date) || other.date == _this.date)&&(identical(other.usdToUzs, _this.usdToUzs) || other.usdToUzs == _this.usdToUzs));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CurrencyRate;
  return Object.hash(runtimeType,_this.date,_this.usdToUzs);
}

@override
String toString() {
  final _this = this as CurrencyRate;
  return 'CurrencyRate(date: ${_this.date}, usdToUzs: ${_this.usdToUzs})';
}


}

/// @nodoc
abstract mixin class $CurrencyRateCopyWith<$Res>  {
  factory $CurrencyRateCopyWith(CurrencyRate value, $Res Function(CurrencyRate) _then) = _$CurrencyRateCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: jDate) DateTime date,@JsonKey(name: 'usd_uzs', fromJson: jDouble) double usdToUzs
});




}
/// @nodoc
class _$CurrencyRateCopyWithImpl<$Res>
    implements $CurrencyRateCopyWith<$Res> {
  _$CurrencyRateCopyWithImpl(this._self, this._then);

  final CurrencyRate _self;
  final $Res Function(CurrencyRate) _then;

/// Create a copy of CurrencyRate
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? date = null,Object? usdToUzs = null,}) {
  return _then(CurrencyRate(
date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime,usdToUzs: null == usdToUzs ? _self.usdToUzs : usdToUzs // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [CurrencyRate].
extension CurrencyRatePatterns on CurrencyRate {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CurrencyRate value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CurrencyRate() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CurrencyRate value)  $default,){
final _that = this;
switch (_that) {
case _CurrencyRate():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CurrencyRate value)?  $default,){
final _that = this;
switch (_that) {
case _CurrencyRate() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: jDate)  DateTime date, @JsonKey(name: 'usd_uzs', fromJson: jDouble)  double usdToUzs)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CurrencyRate() when $default != null:
return $default(_that.date,_that.usdToUzs);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: jDate)  DateTime date, @JsonKey(name: 'usd_uzs', fromJson: jDouble)  double usdToUzs)  $default,) {final _that = this;
switch (_that) {
case _CurrencyRate():
return $default(_that.date,_that.usdToUzs);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: jDate)  DateTime date, @JsonKey(name: 'usd_uzs', fromJson: jDouble)  double usdToUzs)?  $default,) {final _that = this;
switch (_that) {
case _CurrencyRate() when $default != null:
return $default(_that.date,_that.usdToUzs);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable(createToJson: false)

class _CurrencyRate implements CurrencyRate {
  const _CurrencyRate({@JsonKey(fromJson: jDate) required this.date, @JsonKey(name: 'usd_uzs', fromJson: jDouble) required this.usdToUzs});
  factory _CurrencyRate.fromJson(Map<String, dynamic> json) => _$CurrencyRateFromJson(json);

@override@JsonKey(fromJson: jDate) final  DateTime date;
@override@JsonKey(name: 'usd_uzs', fromJson: jDouble) final  double usdToUzs;

/// Create a copy of CurrencyRate
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CurrencyRateCopyWith<_CurrencyRate> get copyWith => __$CurrencyRateCopyWithImpl<_CurrencyRate>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CurrencyRate&&(identical(other.date, date) || other.date == date)&&(identical(other.usdToUzs, usdToUzs) || other.usdToUzs == usdToUzs));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,date,usdToUzs);
}

@override
String toString() {
    return 'CurrencyRate(date: $date, usdToUzs: $usdToUzs)';
}


}

/// @nodoc
abstract mixin class _$CurrencyRateCopyWith<$Res> implements $CurrencyRateCopyWith<$Res> {
  factory _$CurrencyRateCopyWith(_CurrencyRate value, $Res Function(_CurrencyRate) _then) = __$CurrencyRateCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: jDate) DateTime date,@JsonKey(name: 'usd_uzs', fromJson: jDouble) double usdToUzs
});




}
/// @nodoc
class __$CurrencyRateCopyWithImpl<$Res>
    implements _$CurrencyRateCopyWith<$Res> {
  __$CurrencyRateCopyWithImpl(this._self, this._then);

  final _CurrencyRate _self;
  final $Res Function(_CurrencyRate) _then;

/// Create a copy of CurrencyRate
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? date = null,Object? usdToUzs = null,}) {
  return _then(_CurrencyRate(
date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime,usdToUzs: null == usdToUzs ? _self.usdToUzs : usdToUzs // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}


/// @nodoc
mixin _$FinishedStock {

@JsonKey(name: 'model_id', fromJson: jInt) int get modelId;@JsonKey(name: 'model_name', fromJson: jString) String get modelName;@JsonKey(name: 'thumb_url', fromJson: jMediaUrl) String? get imageUrl;@JsonKey(fromJson: jInt) int get qty;
/// Create a copy of FinishedStock
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FinishedStockCopyWith<FinishedStock> get copyWith => _$FinishedStockCopyWithImpl<FinishedStock>(this as FinishedStock, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as FinishedStock;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FinishedStock&&(identical(other.modelId, _this.modelId) || other.modelId == _this.modelId)&&(identical(other.modelName, _this.modelName) || other.modelName == _this.modelName)&&(identical(other.imageUrl, _this.imageUrl) || other.imageUrl == _this.imageUrl)&&(identical(other.qty, _this.qty) || other.qty == _this.qty));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as FinishedStock;
  return Object.hash(runtimeType,_this.modelId,_this.modelName,_this.imageUrl,_this.qty);
}

@override
String toString() {
  final _this = this as FinishedStock;
  return 'FinishedStock(modelId: ${_this.modelId}, modelName: ${_this.modelName}, imageUrl: ${_this.imageUrl}, qty: ${_this.qty})';
}


}

/// @nodoc
abstract mixin class $FinishedStockCopyWith<$Res>  {
  factory $FinishedStockCopyWith(FinishedStock value, $Res Function(FinishedStock) _then) = _$FinishedStockCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'model_id', fromJson: jInt) int modelId,@JsonKey(name: 'model_name', fromJson: jString) String modelName,@JsonKey(name: 'thumb_url', fromJson: jMediaUrl) String? imageUrl,@JsonKey(fromJson: jInt) int qty
});




}
/// @nodoc
class _$FinishedStockCopyWithImpl<$Res>
    implements $FinishedStockCopyWith<$Res> {
  _$FinishedStockCopyWithImpl(this._self, this._then);

  final FinishedStock _self;
  final $Res Function(FinishedStock) _then;

/// Create a copy of FinishedStock
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? modelId = null,Object? modelName = null,Object? imageUrl = freezed,Object? qty = null,}) {
  return _then(FinishedStock(
modelId: null == modelId ? _self.modelId : modelId // ignore: cast_nullable_to_non_nullable
as int,modelName: null == modelName ? _self.modelName : modelName // ignore: cast_nullable_to_non_nullable
as String,imageUrl: freezed == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String?,qty: null == qty ? _self.qty : qty // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [FinishedStock].
extension FinishedStockPatterns on FinishedStock {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FinishedStock value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FinishedStock() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FinishedStock value)  $default,){
final _that = this;
switch (_that) {
case _FinishedStock():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FinishedStock value)?  $default,){
final _that = this;
switch (_that) {
case _FinishedStock() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'model_id', fromJson: jInt)  int modelId, @JsonKey(name: 'model_name', fromJson: jString)  String modelName, @JsonKey(name: 'thumb_url', fromJson: jMediaUrl)  String? imageUrl, @JsonKey(fromJson: jInt)  int qty)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FinishedStock() when $default != null:
return $default(_that.modelId,_that.modelName,_that.imageUrl,_that.qty);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'model_id', fromJson: jInt)  int modelId, @JsonKey(name: 'model_name', fromJson: jString)  String modelName, @JsonKey(name: 'thumb_url', fromJson: jMediaUrl)  String? imageUrl, @JsonKey(fromJson: jInt)  int qty)  $default,) {final _that = this;
switch (_that) {
case _FinishedStock():
return $default(_that.modelId,_that.modelName,_that.imageUrl,_that.qty);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'model_id', fromJson: jInt)  int modelId, @JsonKey(name: 'model_name', fromJson: jString)  String modelName, @JsonKey(name: 'thumb_url', fromJson: jMediaUrl)  String? imageUrl, @JsonKey(fromJson: jInt)  int qty)?  $default,) {final _that = this;
switch (_that) {
case _FinishedStock() when $default != null:
return $default(_that.modelId,_that.modelName,_that.imageUrl,_that.qty);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable(createToJson: false)

class _FinishedStock implements FinishedStock {
  const _FinishedStock({@JsonKey(name: 'model_id', fromJson: jInt) required this.modelId, @JsonKey(name: 'model_name', fromJson: jString) required this.modelName, @JsonKey(name: 'thumb_url', fromJson: jMediaUrl) required this.imageUrl, @JsonKey(fromJson: jInt) required this.qty});
  factory _FinishedStock.fromJson(Map<String, dynamic> json) => _$FinishedStockFromJson(json);

@override@JsonKey(name: 'model_id', fromJson: jInt) final  int modelId;
@override@JsonKey(name: 'model_name', fromJson: jString) final  String modelName;
@override@JsonKey(name: 'thumb_url', fromJson: jMediaUrl) final  String? imageUrl;
@override@JsonKey(fromJson: jInt) final  int qty;

/// Create a copy of FinishedStock
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FinishedStockCopyWith<_FinishedStock> get copyWith => __$FinishedStockCopyWithImpl<_FinishedStock>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _FinishedStock&&(identical(other.modelId, modelId) || other.modelId == modelId)&&(identical(other.modelName, modelName) || other.modelName == modelName)&&(identical(other.imageUrl, imageUrl) || other.imageUrl == imageUrl)&&(identical(other.qty, qty) || other.qty == qty));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,modelId,modelName,imageUrl,qty);
}

@override
String toString() {
    return 'FinishedStock(modelId: $modelId, modelName: $modelName, imageUrl: $imageUrl, qty: $qty)';
}


}

/// @nodoc
abstract mixin class _$FinishedStockCopyWith<$Res> implements $FinishedStockCopyWith<$Res> {
  factory _$FinishedStockCopyWith(_FinishedStock value, $Res Function(_FinishedStock) _then) = __$FinishedStockCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'model_id', fromJson: jInt) int modelId,@JsonKey(name: 'model_name', fromJson: jString) String modelName,@JsonKey(name: 'thumb_url', fromJson: jMediaUrl) String? imageUrl,@JsonKey(fromJson: jInt) int qty
});




}
/// @nodoc
class __$FinishedStockCopyWithImpl<$Res>
    implements _$FinishedStockCopyWith<$Res> {
  __$FinishedStockCopyWithImpl(this._self, this._then);

  final _FinishedStock _self;
  final $Res Function(_FinishedStock) _then;

/// Create a copy of FinishedStock
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? modelId = null,Object? modelName = null,Object? imageUrl = freezed,Object? qty = null,}) {
  return _then(_FinishedStock(
modelId: null == modelId ? _self.modelId : modelId // ignore: cast_nullable_to_non_nullable
as int,modelName: null == modelName ? _self.modelName : modelName // ignore: cast_nullable_to_non_nullable
as String,imageUrl: freezed == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String?,qty: null == qty ? _self.qty : qty // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$StockMovement {

@JsonKey(fromJson: jInt) int get id;@JsonKey(fromJson: jDate) DateTime get date;/// Kirim musbat, chiqim manfiy.
@JsonKey(name: 'qty_delta', fromJson: jInt) int get qtyDelta;@JsonKey(fromJson: _reason) MoveReason get reason;/// Partiya yoki sotuv raqami.
@JsonKey(name: 'ref_id', fromJson: jIntN) int? get refId;@JsonKey(name: 'filial_id', fromJson: jIntN) int? get branchId;
/// Create a copy of StockMovement
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StockMovementCopyWith<StockMovement> get copyWith => _$StockMovementCopyWithImpl<StockMovement>(this as StockMovement, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as StockMovement;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StockMovement&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.date, _this.date) || other.date == _this.date)&&(identical(other.qtyDelta, _this.qtyDelta) || other.qtyDelta == _this.qtyDelta)&&(identical(other.reason, _this.reason) || other.reason == _this.reason)&&(identical(other.refId, _this.refId) || other.refId == _this.refId)&&(identical(other.branchId, _this.branchId) || other.branchId == _this.branchId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as StockMovement;
  return Object.hash(runtimeType,_this.id,_this.date,_this.qtyDelta,_this.reason,_this.refId,_this.branchId);
}

@override
String toString() {
  final _this = this as StockMovement;
  return 'StockMovement(id: ${_this.id}, date: ${_this.date}, qtyDelta: ${_this.qtyDelta}, reason: ${_this.reason}, refId: ${_this.refId}, branchId: ${_this.branchId})';
}


}

/// @nodoc
abstract mixin class $StockMovementCopyWith<$Res>  {
  factory $StockMovementCopyWith(StockMovement value, $Res Function(StockMovement) _then) = _$StockMovementCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: jInt) int id,@JsonKey(fromJson: jDate) DateTime date,@JsonKey(name: 'qty_delta', fromJson: jInt) int qtyDelta,@JsonKey(fromJson: _reason) MoveReason reason,@JsonKey(name: 'ref_id', fromJson: jIntN) int? refId,@JsonKey(name: 'filial_id', fromJson: jIntN) int? branchId
});




}
/// @nodoc
class _$StockMovementCopyWithImpl<$Res>
    implements $StockMovementCopyWith<$Res> {
  _$StockMovementCopyWithImpl(this._self, this._then);

  final StockMovement _self;
  final $Res Function(StockMovement) _then;

/// Create a copy of StockMovement
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? date = null,Object? qtyDelta = null,Object? reason = null,Object? refId = freezed,Object? branchId = freezed,}) {
  return _then(StockMovement(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime,qtyDelta: null == qtyDelta ? _self.qtyDelta : qtyDelta // ignore: cast_nullable_to_non_nullable
as int,reason: null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as MoveReason,refId: freezed == refId ? _self.refId : refId // ignore: cast_nullable_to_non_nullable
as int?,branchId: freezed == branchId ? _self.branchId : branchId // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [StockMovement].
extension StockMovementPatterns on StockMovement {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StockMovement value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StockMovement() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StockMovement value)  $default,){
final _that = this;
switch (_that) {
case _StockMovement():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StockMovement value)?  $default,){
final _that = this;
switch (_that) {
case _StockMovement() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: jInt)  int id, @JsonKey(fromJson: jDate)  DateTime date, @JsonKey(name: 'qty_delta', fromJson: jInt)  int qtyDelta, @JsonKey(fromJson: _reason)  MoveReason reason, @JsonKey(name: 'ref_id', fromJson: jIntN)  int? refId, @JsonKey(name: 'filial_id', fromJson: jIntN)  int? branchId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StockMovement() when $default != null:
return $default(_that.id,_that.date,_that.qtyDelta,_that.reason,_that.refId,_that.branchId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: jInt)  int id, @JsonKey(fromJson: jDate)  DateTime date, @JsonKey(name: 'qty_delta', fromJson: jInt)  int qtyDelta, @JsonKey(fromJson: _reason)  MoveReason reason, @JsonKey(name: 'ref_id', fromJson: jIntN)  int? refId, @JsonKey(name: 'filial_id', fromJson: jIntN)  int? branchId)  $default,) {final _that = this;
switch (_that) {
case _StockMovement():
return $default(_that.id,_that.date,_that.qtyDelta,_that.reason,_that.refId,_that.branchId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: jInt)  int id, @JsonKey(fromJson: jDate)  DateTime date, @JsonKey(name: 'qty_delta', fromJson: jInt)  int qtyDelta, @JsonKey(fromJson: _reason)  MoveReason reason, @JsonKey(name: 'ref_id', fromJson: jIntN)  int? refId, @JsonKey(name: 'filial_id', fromJson: jIntN)  int? branchId)?  $default,) {final _that = this;
switch (_that) {
case _StockMovement() when $default != null:
return $default(_that.id,_that.date,_that.qtyDelta,_that.reason,_that.refId,_that.branchId);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable(createToJson: false)

class _StockMovement extends StockMovement {
  const _StockMovement({@JsonKey(fromJson: jInt) required this.id, @JsonKey(fromJson: jDate) required this.date, @JsonKey(name: 'qty_delta', fromJson: jInt) required this.qtyDelta, @JsonKey(fromJson: _reason) required this.reason, @JsonKey(name: 'ref_id', fromJson: jIntN) required this.refId, @JsonKey(name: 'filial_id', fromJson: jIntN) required this.branchId}): super._();
  factory _StockMovement.fromJson(Map<String, dynamic> json) => _$StockMovementFromJson(json);

@override@JsonKey(fromJson: jInt) final  int id;
@override@JsonKey(fromJson: jDate) final  DateTime date;
/// Kirim musbat, chiqim manfiy.
@override@JsonKey(name: 'qty_delta', fromJson: jInt) final  int qtyDelta;
@override@JsonKey(fromJson: _reason) final  MoveReason reason;
/// Partiya yoki sotuv raqami.
@override@JsonKey(name: 'ref_id', fromJson: jIntN) final  int? refId;
@override@JsonKey(name: 'filial_id', fromJson: jIntN) final  int? branchId;

/// Create a copy of StockMovement
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StockMovementCopyWith<_StockMovement> get copyWith => __$StockMovementCopyWithImpl<_StockMovement>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StockMovement&&(identical(other.id, id) || other.id == id)&&(identical(other.date, date) || other.date == date)&&(identical(other.qtyDelta, qtyDelta) || other.qtyDelta == qtyDelta)&&(identical(other.reason, reason) || other.reason == reason)&&(identical(other.refId, refId) || other.refId == refId)&&(identical(other.branchId, branchId) || other.branchId == branchId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,date,qtyDelta,reason,refId,branchId);
}

@override
String toString() {
    return 'StockMovement(id: $id, date: $date, qtyDelta: $qtyDelta, reason: $reason, refId: $refId, branchId: $branchId)';
}


}

/// @nodoc
abstract mixin class _$StockMovementCopyWith<$Res> implements $StockMovementCopyWith<$Res> {
  factory _$StockMovementCopyWith(_StockMovement value, $Res Function(_StockMovement) _then) = __$StockMovementCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: jInt) int id,@JsonKey(fromJson: jDate) DateTime date,@JsonKey(name: 'qty_delta', fromJson: jInt) int qtyDelta,@JsonKey(fromJson: _reason) MoveReason reason,@JsonKey(name: 'ref_id', fromJson: jIntN) int? refId,@JsonKey(name: 'filial_id', fromJson: jIntN) int? branchId
});




}
/// @nodoc
class __$StockMovementCopyWithImpl<$Res>
    implements _$StockMovementCopyWith<$Res> {
  __$StockMovementCopyWithImpl(this._self, this._then);

  final _StockMovement _self;
  final $Res Function(_StockMovement) _then;

/// Create a copy of StockMovement
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? date = null,Object? qtyDelta = null,Object? reason = null,Object? refId = freezed,Object? branchId = freezed,}) {
  return _then(_StockMovement(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime,qtyDelta: null == qtyDelta ? _self.qtyDelta : qtyDelta // ignore: cast_nullable_to_non_nullable
as int,reason: null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as MoveReason,refId: freezed == refId ? _self.refId : refId // ignore: cast_nullable_to_non_nullable
as int?,branchId: freezed == branchId ? _self.branchId : branchId // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

// dart format on
