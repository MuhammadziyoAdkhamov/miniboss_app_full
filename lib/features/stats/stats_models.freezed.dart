// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'stats_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SeriesPoint {

/// `2026-12-14` yoki `2026-12`.
 String get label; double get value;/// Ikkinchi qiymat (masalan, sotuvda so'm).
 double get value2;
/// Create a copy of SeriesPoint
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SeriesPointCopyWith<SeriesPoint> get copyWith => _$SeriesPointCopyWithImpl<SeriesPoint>(this as SeriesPoint, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as SeriesPoint;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SeriesPoint&&(identical(other.label, _this.label) || other.label == _this.label)&&(identical(other.value, _this.value) || other.value == _this.value)&&(identical(other.value2, _this.value2) || other.value2 == _this.value2));
}


@override
int get hashCode {
  final _this = this as SeriesPoint;
  return Object.hash(runtimeType,_this.label,_this.value,_this.value2);
}

@override
String toString() {
  final _this = this as SeriesPoint;
  return 'SeriesPoint(label: ${_this.label}, value: ${_this.value}, value2: ${_this.value2})';
}


}

/// @nodoc
abstract mixin class $SeriesPointCopyWith<$Res>  {
  factory $SeriesPointCopyWith(SeriesPoint value, $Res Function(SeriesPoint) _then) = _$SeriesPointCopyWithImpl;
@useResult
$Res call({
 String label, double value, double value2
});




}
/// @nodoc
class _$SeriesPointCopyWithImpl<$Res>
    implements $SeriesPointCopyWith<$Res> {
  _$SeriesPointCopyWithImpl(this._self, this._then);

  final SeriesPoint _self;
  final $Res Function(SeriesPoint) _then;

/// Create a copy of SeriesPoint
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? label = null,Object? value = null,Object? value2 = null,}) {
  return _then(SeriesPoint(
label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,value: null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as double,value2: null == value2 ? _self.value2 : value2 // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [SeriesPoint].
extension SeriesPointPatterns on SeriesPoint {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SeriesPoint value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SeriesPoint() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SeriesPoint value)  $default,){
final _that = this;
switch (_that) {
case _SeriesPoint():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SeriesPoint value)?  $default,){
final _that = this;
switch (_that) {
case _SeriesPoint() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String label,  double value,  double value2)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SeriesPoint() when $default != null:
return $default(_that.label,_that.value,_that.value2);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String label,  double value,  double value2)  $default,) {final _that = this;
switch (_that) {
case _SeriesPoint():
return $default(_that.label,_that.value,_that.value2);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String label,  double value,  double value2)?  $default,) {final _that = this;
switch (_that) {
case _SeriesPoint() when $default != null:
return $default(_that.label,_that.value,_that.value2);case _:
  return null;

}
}

}

/// @nodoc


class _SeriesPoint implements SeriesPoint {
  const _SeriesPoint({required this.label, required this.value, this.value2 = 0});
  

/// `2026-12-14` yoki `2026-12`.
@override final  String label;
@override final  double value;
/// Ikkinchi qiymat (masalan, sotuvda so'm).
@override@JsonKey() final  double value2;

/// Create a copy of SeriesPoint
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SeriesPointCopyWith<_SeriesPoint> get copyWith => __$SeriesPointCopyWithImpl<_SeriesPoint>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SeriesPoint&&(identical(other.label, label) || other.label == label)&&(identical(other.value, value) || other.value == value)&&(identical(other.value2, value2) || other.value2 == value2));
}


@override
int get hashCode {
    return Object.hash(runtimeType,label,value,value2);
}

@override
String toString() {
    return 'SeriesPoint(label: $label, value: $value, value2: $value2)';
}


}

/// @nodoc
abstract mixin class _$SeriesPointCopyWith<$Res> implements $SeriesPointCopyWith<$Res> {
  factory _$SeriesPointCopyWith(_SeriesPoint value, $Res Function(_SeriesPoint) _then) = __$SeriesPointCopyWithImpl;
@override @useResult
$Res call({
 String label, double value, double value2
});




}
/// @nodoc
class __$SeriesPointCopyWithImpl<$Res>
    implements _$SeriesPointCopyWith<$Res> {
  __$SeriesPointCopyWithImpl(this._self, this._then);

  final _SeriesPoint _self;
  final $Res Function(_SeriesPoint) _then;

/// Create a copy of SeriesPoint
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? label = null,Object? value = null,Object? value2 = null,}) {
  return _then(_SeriesPoint(
label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,value: null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as double,value2: null == value2 ? _self.value2 : value2 // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}

/// @nodoc
mixin _$NamedValue {

 String get name; double get qty; double get amount; String? get extra;
/// Create a copy of NamedValue
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NamedValueCopyWith<NamedValue> get copyWith => _$NamedValueCopyWithImpl<NamedValue>(this as NamedValue, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as NamedValue;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NamedValue&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.qty, _this.qty) || other.qty == _this.qty)&&(identical(other.amount, _this.amount) || other.amount == _this.amount)&&(identical(other.extra, _this.extra) || other.extra == _this.extra));
}


@override
int get hashCode {
  final _this = this as NamedValue;
  return Object.hash(runtimeType,_this.name,_this.qty,_this.amount,_this.extra);
}

@override
String toString() {
  final _this = this as NamedValue;
  return 'NamedValue(name: ${_this.name}, qty: ${_this.qty}, amount: ${_this.amount}, extra: ${_this.extra})';
}


}

/// @nodoc
abstract mixin class $NamedValueCopyWith<$Res>  {
  factory $NamedValueCopyWith(NamedValue value, $Res Function(NamedValue) _then) = _$NamedValueCopyWithImpl;
@useResult
$Res call({
 String name, double qty, double amount, String? extra
});




}
/// @nodoc
class _$NamedValueCopyWithImpl<$Res>
    implements $NamedValueCopyWith<$Res> {
  _$NamedValueCopyWithImpl(this._self, this._then);

  final NamedValue _self;
  final $Res Function(NamedValue) _then;

/// Create a copy of NamedValue
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? qty = null,Object? amount = null,Object? extra = freezed,}) {
  return _then(NamedValue(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,qty: null == qty ? _self.qty : qty // ignore: cast_nullable_to_non_nullable
as double,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as double,extra: freezed == extra ? _self.extra : extra // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [NamedValue].
extension NamedValuePatterns on NamedValue {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NamedValue value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NamedValue() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NamedValue value)  $default,){
final _that = this;
switch (_that) {
case _NamedValue():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NamedValue value)?  $default,){
final _that = this;
switch (_that) {
case _NamedValue() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name,  double qty,  double amount,  String? extra)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NamedValue() when $default != null:
return $default(_that.name,_that.qty,_that.amount,_that.extra);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name,  double qty,  double amount,  String? extra)  $default,) {final _that = this;
switch (_that) {
case _NamedValue():
return $default(_that.name,_that.qty,_that.amount,_that.extra);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name,  double qty,  double amount,  String? extra)?  $default,) {final _that = this;
switch (_that) {
case _NamedValue() when $default != null:
return $default(_that.name,_that.qty,_that.amount,_that.extra);case _:
  return null;

}
}

}

/// @nodoc


class _NamedValue implements NamedValue {
  const _NamedValue({required this.name, required this.qty, this.amount = 0, this.extra});
  

@override final  String name;
@override final  double qty;
@override@JsonKey() final  double amount;
@override final  String? extra;

/// Create a copy of NamedValue
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NamedValueCopyWith<_NamedValue> get copyWith => __$NamedValueCopyWithImpl<_NamedValue>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _NamedValue&&(identical(other.name, name) || other.name == name)&&(identical(other.qty, qty) || other.qty == qty)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.extra, extra) || other.extra == extra));
}


@override
int get hashCode {
    return Object.hash(runtimeType,name,qty,amount,extra);
}

@override
String toString() {
    return 'NamedValue(name: $name, qty: $qty, amount: $amount, extra: $extra)';
}


}

/// @nodoc
abstract mixin class _$NamedValueCopyWith<$Res> implements $NamedValueCopyWith<$Res> {
  factory _$NamedValueCopyWith(_NamedValue value, $Res Function(_NamedValue) _then) = __$NamedValueCopyWithImpl;
@override @useResult
$Res call({
 String name, double qty, double amount, String? extra
});




}
/// @nodoc
class __$NamedValueCopyWithImpl<$Res>
    implements _$NamedValueCopyWith<$Res> {
  __$NamedValueCopyWithImpl(this._self, this._then);

  final _NamedValue _self;
  final $Res Function(_NamedValue) _then;

/// Create a copy of NamedValue
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? qty = null,Object? amount = null,Object? extra = freezed,}) {
  return _then(_NamedValue(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,qty: null == qty ? _self.qty : qty // ignore: cast_nullable_to_non_nullable
as double,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as double,extra: freezed == extra ? _self.extra : extra // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$StatsOverview {

@JsonKey(name: 'produced_qty', readValue: _fromTotals, fromJson: jInt) int get producedQty;@JsonKey(name: 'sold_qty', readValue: _fromTotals, fromJson: jInt) int get soldQty;@JsonKey(name: 'revenue_uzs', readValue: _fromTotals, fromJson: jDouble) double get soldUzs;@JsonKey(name: 'raw_purchase_uzs', readValue: _fromTotals, fromJson: jDouble) double get materialUzs;@JsonKey(name: 'expenses_uzs', readValue: _fromTotals, fromJson: jDouble) double get expenseUzs;@JsonKey(name: 'wages_uzs', readValue: _fromTotals, fromJson: jDouble) double get payrollUzs;/// Sodda foyda = tushum − xomashyo − xarajat − ish haqi. Server hisoblaydi.
@JsonKey(name: 'simple_profit_uzs', readValue: _fromTotals, fromJson: jDouble) double get profitUzs;/// Sof foyda = tushum − sotilgan mahsulot tannarxi.
@JsonKey(name: 'net_profit_uzs', readValue: _fromTotals, fromJson: jDouble) double get netProfitUzs;/// Sotilgan mahsulot tannarxi.
@JsonKey(name: 'cost_of_goods_uzs', readValue: _fromTotals, fromJson: jDouble) double get costOfGoodsUzs;
/// Create a copy of StatsOverview
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StatsOverviewCopyWith<StatsOverview> get copyWith => _$StatsOverviewCopyWithImpl<StatsOverview>(this as StatsOverview, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as StatsOverview;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StatsOverview&&(identical(other.producedQty, _this.producedQty) || other.producedQty == _this.producedQty)&&(identical(other.soldQty, _this.soldQty) || other.soldQty == _this.soldQty)&&(identical(other.soldUzs, _this.soldUzs) || other.soldUzs == _this.soldUzs)&&(identical(other.materialUzs, _this.materialUzs) || other.materialUzs == _this.materialUzs)&&(identical(other.expenseUzs, _this.expenseUzs) || other.expenseUzs == _this.expenseUzs)&&(identical(other.payrollUzs, _this.payrollUzs) || other.payrollUzs == _this.payrollUzs)&&(identical(other.profitUzs, _this.profitUzs) || other.profitUzs == _this.profitUzs)&&(identical(other.netProfitUzs, _this.netProfitUzs) || other.netProfitUzs == _this.netProfitUzs)&&(identical(other.costOfGoodsUzs, _this.costOfGoodsUzs) || other.costOfGoodsUzs == _this.costOfGoodsUzs));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as StatsOverview;
  return Object.hash(runtimeType,_this.producedQty,_this.soldQty,_this.soldUzs,_this.materialUzs,_this.expenseUzs,_this.payrollUzs,_this.profitUzs,_this.netProfitUzs,_this.costOfGoodsUzs);
}

@override
String toString() {
  final _this = this as StatsOverview;
  return 'StatsOverview(producedQty: ${_this.producedQty}, soldQty: ${_this.soldQty}, soldUzs: ${_this.soldUzs}, materialUzs: ${_this.materialUzs}, expenseUzs: ${_this.expenseUzs}, payrollUzs: ${_this.payrollUzs}, profitUzs: ${_this.profitUzs}, netProfitUzs: ${_this.netProfitUzs}, costOfGoodsUzs: ${_this.costOfGoodsUzs})';
}


}

/// @nodoc
abstract mixin class $StatsOverviewCopyWith<$Res>  {
  factory $StatsOverviewCopyWith(StatsOverview value, $Res Function(StatsOverview) _then) = _$StatsOverviewCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'produced_qty', readValue: _fromTotals, fromJson: jInt) int producedQty,@JsonKey(name: 'sold_qty', readValue: _fromTotals, fromJson: jInt) int soldQty,@JsonKey(name: 'revenue_uzs', readValue: _fromTotals, fromJson: jDouble) double soldUzs,@JsonKey(name: 'raw_purchase_uzs', readValue: _fromTotals, fromJson: jDouble) double materialUzs,@JsonKey(name: 'expenses_uzs', readValue: _fromTotals, fromJson: jDouble) double expenseUzs,@JsonKey(name: 'wages_uzs', readValue: _fromTotals, fromJson: jDouble) double payrollUzs,@JsonKey(name: 'simple_profit_uzs', readValue: _fromTotals, fromJson: jDouble) double profitUzs,@JsonKey(name: 'net_profit_uzs', readValue: _fromTotals, fromJson: jDouble) double netProfitUzs,@JsonKey(name: 'cost_of_goods_uzs', readValue: _fromTotals, fromJson: jDouble) double costOfGoodsUzs
});




}
/// @nodoc
class _$StatsOverviewCopyWithImpl<$Res>
    implements $StatsOverviewCopyWith<$Res> {
  _$StatsOverviewCopyWithImpl(this._self, this._then);

  final StatsOverview _self;
  final $Res Function(StatsOverview) _then;

/// Create a copy of StatsOverview
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? producedQty = null,Object? soldQty = null,Object? soldUzs = null,Object? materialUzs = null,Object? expenseUzs = null,Object? payrollUzs = null,Object? profitUzs = null,Object? netProfitUzs = null,Object? costOfGoodsUzs = null,}) {
  return _then(StatsOverview(
producedQty: null == producedQty ? _self.producedQty : producedQty // ignore: cast_nullable_to_non_nullable
as int,soldQty: null == soldQty ? _self.soldQty : soldQty // ignore: cast_nullable_to_non_nullable
as int,soldUzs: null == soldUzs ? _self.soldUzs : soldUzs // ignore: cast_nullable_to_non_nullable
as double,materialUzs: null == materialUzs ? _self.materialUzs : materialUzs // ignore: cast_nullable_to_non_nullable
as double,expenseUzs: null == expenseUzs ? _self.expenseUzs : expenseUzs // ignore: cast_nullable_to_non_nullable
as double,payrollUzs: null == payrollUzs ? _self.payrollUzs : payrollUzs // ignore: cast_nullable_to_non_nullable
as double,profitUzs: null == profitUzs ? _self.profitUzs : profitUzs // ignore: cast_nullable_to_non_nullable
as double,netProfitUzs: null == netProfitUzs ? _self.netProfitUzs : netProfitUzs // ignore: cast_nullable_to_non_nullable
as double,costOfGoodsUzs: null == costOfGoodsUzs ? _self.costOfGoodsUzs : costOfGoodsUzs // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [StatsOverview].
extension StatsOverviewPatterns on StatsOverview {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StatsOverview value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StatsOverview() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StatsOverview value)  $default,){
final _that = this;
switch (_that) {
case _StatsOverview():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StatsOverview value)?  $default,){
final _that = this;
switch (_that) {
case _StatsOverview() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'produced_qty', readValue: _fromTotals, fromJson: jInt)  int producedQty, @JsonKey(name: 'sold_qty', readValue: _fromTotals, fromJson: jInt)  int soldQty, @JsonKey(name: 'revenue_uzs', readValue: _fromTotals, fromJson: jDouble)  double soldUzs, @JsonKey(name: 'raw_purchase_uzs', readValue: _fromTotals, fromJson: jDouble)  double materialUzs, @JsonKey(name: 'expenses_uzs', readValue: _fromTotals, fromJson: jDouble)  double expenseUzs, @JsonKey(name: 'wages_uzs', readValue: _fromTotals, fromJson: jDouble)  double payrollUzs, @JsonKey(name: 'simple_profit_uzs', readValue: _fromTotals, fromJson: jDouble)  double profitUzs, @JsonKey(name: 'net_profit_uzs', readValue: _fromTotals, fromJson: jDouble)  double netProfitUzs, @JsonKey(name: 'cost_of_goods_uzs', readValue: _fromTotals, fromJson: jDouble)  double costOfGoodsUzs)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StatsOverview() when $default != null:
return $default(_that.producedQty,_that.soldQty,_that.soldUzs,_that.materialUzs,_that.expenseUzs,_that.payrollUzs,_that.profitUzs,_that.netProfitUzs,_that.costOfGoodsUzs);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'produced_qty', readValue: _fromTotals, fromJson: jInt)  int producedQty, @JsonKey(name: 'sold_qty', readValue: _fromTotals, fromJson: jInt)  int soldQty, @JsonKey(name: 'revenue_uzs', readValue: _fromTotals, fromJson: jDouble)  double soldUzs, @JsonKey(name: 'raw_purchase_uzs', readValue: _fromTotals, fromJson: jDouble)  double materialUzs, @JsonKey(name: 'expenses_uzs', readValue: _fromTotals, fromJson: jDouble)  double expenseUzs, @JsonKey(name: 'wages_uzs', readValue: _fromTotals, fromJson: jDouble)  double payrollUzs, @JsonKey(name: 'simple_profit_uzs', readValue: _fromTotals, fromJson: jDouble)  double profitUzs, @JsonKey(name: 'net_profit_uzs', readValue: _fromTotals, fromJson: jDouble)  double netProfitUzs, @JsonKey(name: 'cost_of_goods_uzs', readValue: _fromTotals, fromJson: jDouble)  double costOfGoodsUzs)  $default,) {final _that = this;
switch (_that) {
case _StatsOverview():
return $default(_that.producedQty,_that.soldQty,_that.soldUzs,_that.materialUzs,_that.expenseUzs,_that.payrollUzs,_that.profitUzs,_that.netProfitUzs,_that.costOfGoodsUzs);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'produced_qty', readValue: _fromTotals, fromJson: jInt)  int producedQty, @JsonKey(name: 'sold_qty', readValue: _fromTotals, fromJson: jInt)  int soldQty, @JsonKey(name: 'revenue_uzs', readValue: _fromTotals, fromJson: jDouble)  double soldUzs, @JsonKey(name: 'raw_purchase_uzs', readValue: _fromTotals, fromJson: jDouble)  double materialUzs, @JsonKey(name: 'expenses_uzs', readValue: _fromTotals, fromJson: jDouble)  double expenseUzs, @JsonKey(name: 'wages_uzs', readValue: _fromTotals, fromJson: jDouble)  double payrollUzs, @JsonKey(name: 'simple_profit_uzs', readValue: _fromTotals, fromJson: jDouble)  double profitUzs, @JsonKey(name: 'net_profit_uzs', readValue: _fromTotals, fromJson: jDouble)  double netProfitUzs, @JsonKey(name: 'cost_of_goods_uzs', readValue: _fromTotals, fromJson: jDouble)  double costOfGoodsUzs)?  $default,) {final _that = this;
switch (_that) {
case _StatsOverview() when $default != null:
return $default(_that.producedQty,_that.soldQty,_that.soldUzs,_that.materialUzs,_that.expenseUzs,_that.payrollUzs,_that.profitUzs,_that.netProfitUzs,_that.costOfGoodsUzs);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable(createToJson: false)

class _StatsOverview implements StatsOverview {
  const _StatsOverview({@JsonKey(name: 'produced_qty', readValue: _fromTotals, fromJson: jInt) required this.producedQty, @JsonKey(name: 'sold_qty', readValue: _fromTotals, fromJson: jInt) required this.soldQty, @JsonKey(name: 'revenue_uzs', readValue: _fromTotals, fromJson: jDouble) required this.soldUzs, @JsonKey(name: 'raw_purchase_uzs', readValue: _fromTotals, fromJson: jDouble) required this.materialUzs, @JsonKey(name: 'expenses_uzs', readValue: _fromTotals, fromJson: jDouble) required this.expenseUzs, @JsonKey(name: 'wages_uzs', readValue: _fromTotals, fromJson: jDouble) required this.payrollUzs, @JsonKey(name: 'simple_profit_uzs', readValue: _fromTotals, fromJson: jDouble) required this.profitUzs, @JsonKey(name: 'net_profit_uzs', readValue: _fromTotals, fromJson: jDouble) this.netProfitUzs = 0, @JsonKey(name: 'cost_of_goods_uzs', readValue: _fromTotals, fromJson: jDouble) this.costOfGoodsUzs = 0});
  factory _StatsOverview.fromJson(Map<String, dynamic> json) => _$StatsOverviewFromJson(json);

@override@JsonKey(name: 'produced_qty', readValue: _fromTotals, fromJson: jInt) final  int producedQty;
@override@JsonKey(name: 'sold_qty', readValue: _fromTotals, fromJson: jInt) final  int soldQty;
@override@JsonKey(name: 'revenue_uzs', readValue: _fromTotals, fromJson: jDouble) final  double soldUzs;
@override@JsonKey(name: 'raw_purchase_uzs', readValue: _fromTotals, fromJson: jDouble) final  double materialUzs;
@override@JsonKey(name: 'expenses_uzs', readValue: _fromTotals, fromJson: jDouble) final  double expenseUzs;
@override@JsonKey(name: 'wages_uzs', readValue: _fromTotals, fromJson: jDouble) final  double payrollUzs;
/// Sodda foyda = tushum − xomashyo − xarajat − ish haqi. Server hisoblaydi.
@override@JsonKey(name: 'simple_profit_uzs', readValue: _fromTotals, fromJson: jDouble) final  double profitUzs;
/// Sof foyda = tushum − sotilgan mahsulot tannarxi.
@override@JsonKey(name: 'net_profit_uzs', readValue: _fromTotals, fromJson: jDouble) final  double netProfitUzs;
/// Sotilgan mahsulot tannarxi.
@override@JsonKey(name: 'cost_of_goods_uzs', readValue: _fromTotals, fromJson: jDouble) final  double costOfGoodsUzs;

/// Create a copy of StatsOverview
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StatsOverviewCopyWith<_StatsOverview> get copyWith => __$StatsOverviewCopyWithImpl<_StatsOverview>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StatsOverview&&(identical(other.producedQty, producedQty) || other.producedQty == producedQty)&&(identical(other.soldQty, soldQty) || other.soldQty == soldQty)&&(identical(other.soldUzs, soldUzs) || other.soldUzs == soldUzs)&&(identical(other.materialUzs, materialUzs) || other.materialUzs == materialUzs)&&(identical(other.expenseUzs, expenseUzs) || other.expenseUzs == expenseUzs)&&(identical(other.payrollUzs, payrollUzs) || other.payrollUzs == payrollUzs)&&(identical(other.profitUzs, profitUzs) || other.profitUzs == profitUzs)&&(identical(other.netProfitUzs, netProfitUzs) || other.netProfitUzs == netProfitUzs)&&(identical(other.costOfGoodsUzs, costOfGoodsUzs) || other.costOfGoodsUzs == costOfGoodsUzs));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,producedQty,soldQty,soldUzs,materialUzs,expenseUzs,payrollUzs,profitUzs,netProfitUzs,costOfGoodsUzs);
}

@override
String toString() {
    return 'StatsOverview(producedQty: $producedQty, soldQty: $soldQty, soldUzs: $soldUzs, materialUzs: $materialUzs, expenseUzs: $expenseUzs, payrollUzs: $payrollUzs, profitUzs: $profitUzs, netProfitUzs: $netProfitUzs, costOfGoodsUzs: $costOfGoodsUzs)';
}


}

/// @nodoc
abstract mixin class _$StatsOverviewCopyWith<$Res> implements $StatsOverviewCopyWith<$Res> {
  factory _$StatsOverviewCopyWith(_StatsOverview value, $Res Function(_StatsOverview) _then) = __$StatsOverviewCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'produced_qty', readValue: _fromTotals, fromJson: jInt) int producedQty,@JsonKey(name: 'sold_qty', readValue: _fromTotals, fromJson: jInt) int soldQty,@JsonKey(name: 'revenue_uzs', readValue: _fromTotals, fromJson: jDouble) double soldUzs,@JsonKey(name: 'raw_purchase_uzs', readValue: _fromTotals, fromJson: jDouble) double materialUzs,@JsonKey(name: 'expenses_uzs', readValue: _fromTotals, fromJson: jDouble) double expenseUzs,@JsonKey(name: 'wages_uzs', readValue: _fromTotals, fromJson: jDouble) double payrollUzs,@JsonKey(name: 'simple_profit_uzs', readValue: _fromTotals, fromJson: jDouble) double profitUzs,@JsonKey(name: 'net_profit_uzs', readValue: _fromTotals, fromJson: jDouble) double netProfitUzs,@JsonKey(name: 'cost_of_goods_uzs', readValue: _fromTotals, fromJson: jDouble) double costOfGoodsUzs
});




}
/// @nodoc
class __$StatsOverviewCopyWithImpl<$Res>
    implements _$StatsOverviewCopyWith<$Res> {
  __$StatsOverviewCopyWithImpl(this._self, this._then);

  final _StatsOverview _self;
  final $Res Function(_StatsOverview) _then;

/// Create a copy of StatsOverview
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? producedQty = null,Object? soldQty = null,Object? soldUzs = null,Object? materialUzs = null,Object? expenseUzs = null,Object? payrollUzs = null,Object? profitUzs = null,Object? netProfitUzs = null,Object? costOfGoodsUzs = null,}) {
  return _then(_StatsOverview(
producedQty: null == producedQty ? _self.producedQty : producedQty // ignore: cast_nullable_to_non_nullable
as int,soldQty: null == soldQty ? _self.soldQty : soldQty // ignore: cast_nullable_to_non_nullable
as int,soldUzs: null == soldUzs ? _self.soldUzs : soldUzs // ignore: cast_nullable_to_non_nullable
as double,materialUzs: null == materialUzs ? _self.materialUzs : materialUzs // ignore: cast_nullable_to_non_nullable
as double,expenseUzs: null == expenseUzs ? _self.expenseUzs : expenseUzs // ignore: cast_nullable_to_non_nullable
as double,payrollUzs: null == payrollUzs ? _self.payrollUzs : payrollUzs // ignore: cast_nullable_to_non_nullable
as double,profitUzs: null == profitUzs ? _self.profitUzs : profitUzs // ignore: cast_nullable_to_non_nullable
as double,netProfitUzs: null == netProfitUzs ? _self.netProfitUzs : netProfitUzs // ignore: cast_nullable_to_non_nullable
as double,costOfGoodsUzs: null == costOfGoodsUzs ? _self.costOfGoodsUzs : costOfGoodsUzs // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}

/// @nodoc
mixin _$StatsProduction {

 List<SeriesPoint> get daily; Map<Stage, int> get waiting; List<NamedValue> get byModel; Map<Stage, int> get defects;
/// Create a copy of StatsProduction
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StatsProductionCopyWith<StatsProduction> get copyWith => _$StatsProductionCopyWithImpl<StatsProduction>(this as StatsProduction, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as StatsProduction;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StatsProduction&&const DeepCollectionEquality().equals(other.daily, _this.daily)&&const DeepCollectionEquality().equals(other.waiting, _this.waiting)&&const DeepCollectionEquality().equals(other.byModel, _this.byModel)&&const DeepCollectionEquality().equals(other.defects, _this.defects));
}


@override
int get hashCode {
  final _this = this as StatsProduction;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.daily),const DeepCollectionEquality().hash(_this.waiting),const DeepCollectionEquality().hash(_this.byModel),const DeepCollectionEquality().hash(_this.defects));
}

@override
String toString() {
  final _this = this as StatsProduction;
  return 'StatsProduction(daily: ${_this.daily}, waiting: ${_this.waiting}, byModel: ${_this.byModel}, defects: ${_this.defects})';
}


}

/// @nodoc
abstract mixin class $StatsProductionCopyWith<$Res>  {
  factory $StatsProductionCopyWith(StatsProduction value, $Res Function(StatsProduction) _then) = _$StatsProductionCopyWithImpl;
@useResult
$Res call({
 List<SeriesPoint> daily, Map<Stage, int> waiting, List<NamedValue> byModel, Map<Stage, int> defects
});




}
/// @nodoc
class _$StatsProductionCopyWithImpl<$Res>
    implements $StatsProductionCopyWith<$Res> {
  _$StatsProductionCopyWithImpl(this._self, this._then);

  final StatsProduction _self;
  final $Res Function(StatsProduction) _then;

/// Create a copy of StatsProduction
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? daily = null,Object? waiting = null,Object? byModel = null,Object? defects = null,}) {
  return _then(StatsProduction(
daily: null == daily ? _self.daily : daily // ignore: cast_nullable_to_non_nullable
as List<SeriesPoint>,waiting: null == waiting ? _self.waiting : waiting // ignore: cast_nullable_to_non_nullable
as Map<Stage, int>,byModel: null == byModel ? _self.byModel : byModel // ignore: cast_nullable_to_non_nullable
as List<NamedValue>,defects: null == defects ? _self.defects : defects // ignore: cast_nullable_to_non_nullable
as Map<Stage, int>,
  ));
}

}


/// Adds pattern-matching-related methods to [StatsProduction].
extension StatsProductionPatterns on StatsProduction {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StatsProduction value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StatsProduction() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StatsProduction value)  $default,){
final _that = this;
switch (_that) {
case _StatsProduction():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StatsProduction value)?  $default,){
final _that = this;
switch (_that) {
case _StatsProduction() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<SeriesPoint> daily,  Map<Stage, int> waiting,  List<NamedValue> byModel,  Map<Stage, int> defects)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StatsProduction() when $default != null:
return $default(_that.daily,_that.waiting,_that.byModel,_that.defects);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<SeriesPoint> daily,  Map<Stage, int> waiting,  List<NamedValue> byModel,  Map<Stage, int> defects)  $default,) {final _that = this;
switch (_that) {
case _StatsProduction():
return $default(_that.daily,_that.waiting,_that.byModel,_that.defects);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<SeriesPoint> daily,  Map<Stage, int> waiting,  List<NamedValue> byModel,  Map<Stage, int> defects)?  $default,) {final _that = this;
switch (_that) {
case _StatsProduction() when $default != null:
return $default(_that.daily,_that.waiting,_that.byModel,_that.defects);case _:
  return null;

}
}

}

/// @nodoc


class _StatsProduction implements StatsProduction {
  const _StatsProduction({required  List<SeriesPoint> daily, required  Map<Stage, int> waiting, required  List<NamedValue> byModel, required  Map<Stage, int> defects}): _daily = daily,_waiting = waiting,_byModel = byModel,_defects = defects;
  

 final  List<SeriesPoint> _daily;
@override List<SeriesPoint> get daily {
  if (_daily is EqualUnmodifiableListView) return _daily;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_daily);
}

 final  Map<Stage, int> _waiting;
@override Map<Stage, int> get waiting {
  if (_waiting is EqualUnmodifiableMapView) return _waiting;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_waiting);
}

 final  List<NamedValue> _byModel;
@override List<NamedValue> get byModel {
  if (_byModel is EqualUnmodifiableListView) return _byModel;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_byModel);
}

 final  Map<Stage, int> _defects;
@override Map<Stage, int> get defects {
  if (_defects is EqualUnmodifiableMapView) return _defects;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_defects);
}


/// Create a copy of StatsProduction
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StatsProductionCopyWith<_StatsProduction> get copyWith => __$StatsProductionCopyWithImpl<_StatsProduction>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StatsProduction&&const DeepCollectionEquality().equals(other.daily, _daily)&&const DeepCollectionEquality().equals(other.waiting, _waiting)&&const DeepCollectionEquality().equals(other.byModel, _byModel)&&const DeepCollectionEquality().equals(other.defects, _defects));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_daily),const DeepCollectionEquality().hash(_waiting),const DeepCollectionEquality().hash(_byModel),const DeepCollectionEquality().hash(_defects));
}

@override
String toString() {
    return 'StatsProduction(daily: $daily, waiting: $waiting, byModel: $byModel, defects: $defects)';
}


}

/// @nodoc
abstract mixin class _$StatsProductionCopyWith<$Res> implements $StatsProductionCopyWith<$Res> {
  factory _$StatsProductionCopyWith(_StatsProduction value, $Res Function(_StatsProduction) _then) = __$StatsProductionCopyWithImpl;
@override @useResult
$Res call({
 List<SeriesPoint> daily, Map<Stage, int> waiting, List<NamedValue> byModel, Map<Stage, int> defects
});




}
/// @nodoc
class __$StatsProductionCopyWithImpl<$Res>
    implements _$StatsProductionCopyWith<$Res> {
  __$StatsProductionCopyWithImpl(this._self, this._then);

  final _StatsProduction _self;
  final $Res Function(_StatsProduction) _then;

/// Create a copy of StatsProduction
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? daily = null,Object? waiting = null,Object? byModel = null,Object? defects = null,}) {
  return _then(_StatsProduction(
daily: null == daily ? _self._daily : daily // ignore: cast_nullable_to_non_nullable
as List<SeriesPoint>,waiting: null == waiting ? _self._waiting : waiting // ignore: cast_nullable_to_non_nullable
as Map<Stage, int>,byModel: null == byModel ? _self._byModel : byModel // ignore: cast_nullable_to_non_nullable
as List<NamedValue>,defects: null == defects ? _self._defects : defects // ignore: cast_nullable_to_non_nullable
as Map<Stage, int>,
  ));
}


}


/// @nodoc
mixin _$WorkerRank {

@JsonKey(name: 'full_name', fromJson: jString) String get name;@JsonKey(fromJson: jPosition) Position get position;@JsonKey(fromJson: jInt) int get qty;@JsonKey(name: 'earned_uzs', fromJson: jDouble) double get earned;@JsonKey(name: 'advances_uzs', fromJson: jDouble) double get advance;@JsonKey(name: 'filial_id', fromJson: jIntN) int? get branchId;
/// Create a copy of WorkerRank
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WorkerRankCopyWith<WorkerRank> get copyWith => _$WorkerRankCopyWithImpl<WorkerRank>(this as WorkerRank, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as WorkerRank;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WorkerRank&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.position, _this.position) || other.position == _this.position)&&(identical(other.qty, _this.qty) || other.qty == _this.qty)&&(identical(other.earned, _this.earned) || other.earned == _this.earned)&&(identical(other.advance, _this.advance) || other.advance == _this.advance)&&(identical(other.branchId, _this.branchId) || other.branchId == _this.branchId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WorkerRank;
  return Object.hash(runtimeType,_this.name,_this.position,_this.qty,_this.earned,_this.advance,_this.branchId);
}

@override
String toString() {
  final _this = this as WorkerRank;
  return 'WorkerRank(name: ${_this.name}, position: ${_this.position}, qty: ${_this.qty}, earned: ${_this.earned}, advance: ${_this.advance}, branchId: ${_this.branchId})';
}


}

/// @nodoc
abstract mixin class $WorkerRankCopyWith<$Res>  {
  factory $WorkerRankCopyWith(WorkerRank value, $Res Function(WorkerRank) _then) = _$WorkerRankCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'full_name', fromJson: jString) String name,@JsonKey(fromJson: jPosition) Position position,@JsonKey(fromJson: jInt) int qty,@JsonKey(name: 'earned_uzs', fromJson: jDouble) double earned,@JsonKey(name: 'advances_uzs', fromJson: jDouble) double advance,@JsonKey(name: 'filial_id', fromJson: jIntN) int? branchId
});




}
/// @nodoc
class _$WorkerRankCopyWithImpl<$Res>
    implements $WorkerRankCopyWith<$Res> {
  _$WorkerRankCopyWithImpl(this._self, this._then);

  final WorkerRank _self;
  final $Res Function(WorkerRank) _then;

/// Create a copy of WorkerRank
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? position = null,Object? qty = null,Object? earned = null,Object? advance = null,Object? branchId = freezed,}) {
  return _then(WorkerRank(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,position: null == position ? _self.position : position // ignore: cast_nullable_to_non_nullable
as Position,qty: null == qty ? _self.qty : qty // ignore: cast_nullable_to_non_nullable
as int,earned: null == earned ? _self.earned : earned // ignore: cast_nullable_to_non_nullable
as double,advance: null == advance ? _self.advance : advance // ignore: cast_nullable_to_non_nullable
as double,branchId: freezed == branchId ? _self.branchId : branchId // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [WorkerRank].
extension WorkerRankPatterns on WorkerRank {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WorkerRank value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WorkerRank() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WorkerRank value)  $default,){
final _that = this;
switch (_that) {
case _WorkerRank():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WorkerRank value)?  $default,){
final _that = this;
switch (_that) {
case _WorkerRank() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'full_name', fromJson: jString)  String name, @JsonKey(fromJson: jPosition)  Position position, @JsonKey(fromJson: jInt)  int qty, @JsonKey(name: 'earned_uzs', fromJson: jDouble)  double earned, @JsonKey(name: 'advances_uzs', fromJson: jDouble)  double advance, @JsonKey(name: 'filial_id', fromJson: jIntN)  int? branchId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WorkerRank() when $default != null:
return $default(_that.name,_that.position,_that.qty,_that.earned,_that.advance,_that.branchId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'full_name', fromJson: jString)  String name, @JsonKey(fromJson: jPosition)  Position position, @JsonKey(fromJson: jInt)  int qty, @JsonKey(name: 'earned_uzs', fromJson: jDouble)  double earned, @JsonKey(name: 'advances_uzs', fromJson: jDouble)  double advance, @JsonKey(name: 'filial_id', fromJson: jIntN)  int? branchId)  $default,) {final _that = this;
switch (_that) {
case _WorkerRank():
return $default(_that.name,_that.position,_that.qty,_that.earned,_that.advance,_that.branchId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'full_name', fromJson: jString)  String name, @JsonKey(fromJson: jPosition)  Position position, @JsonKey(fromJson: jInt)  int qty, @JsonKey(name: 'earned_uzs', fromJson: jDouble)  double earned, @JsonKey(name: 'advances_uzs', fromJson: jDouble)  double advance, @JsonKey(name: 'filial_id', fromJson: jIntN)  int? branchId)?  $default,) {final _that = this;
switch (_that) {
case _WorkerRank() when $default != null:
return $default(_that.name,_that.position,_that.qty,_that.earned,_that.advance,_that.branchId);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable(createToJson: false)

class _WorkerRank implements WorkerRank {
  const _WorkerRank({@JsonKey(name: 'full_name', fromJson: jString) required this.name, @JsonKey(fromJson: jPosition) required this.position, @JsonKey(fromJson: jInt) required this.qty, @JsonKey(name: 'earned_uzs', fromJson: jDouble) required this.earned, @JsonKey(name: 'advances_uzs', fromJson: jDouble) required this.advance, @JsonKey(name: 'filial_id', fromJson: jIntN) this.branchId});
  factory _WorkerRank.fromJson(Map<String, dynamic> json) => _$WorkerRankFromJson(json);

@override@JsonKey(name: 'full_name', fromJson: jString) final  String name;
@override@JsonKey(fromJson: jPosition) final  Position position;
@override@JsonKey(fromJson: jInt) final  int qty;
@override@JsonKey(name: 'earned_uzs', fromJson: jDouble) final  double earned;
@override@JsonKey(name: 'advances_uzs', fromJson: jDouble) final  double advance;
@override@JsonKey(name: 'filial_id', fromJson: jIntN) final  int? branchId;

/// Create a copy of WorkerRank
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WorkerRankCopyWith<_WorkerRank> get copyWith => __$WorkerRankCopyWithImpl<_WorkerRank>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WorkerRank&&(identical(other.name, name) || other.name == name)&&(identical(other.position, position) || other.position == position)&&(identical(other.qty, qty) || other.qty == qty)&&(identical(other.earned, earned) || other.earned == earned)&&(identical(other.advance, advance) || other.advance == advance)&&(identical(other.branchId, branchId) || other.branchId == branchId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,name,position,qty,earned,advance,branchId);
}

@override
String toString() {
    return 'WorkerRank(name: $name, position: $position, qty: $qty, earned: $earned, advance: $advance, branchId: $branchId)';
}


}

/// @nodoc
abstract mixin class _$WorkerRankCopyWith<$Res> implements $WorkerRankCopyWith<$Res> {
  factory _$WorkerRankCopyWith(_WorkerRank value, $Res Function(_WorkerRank) _then) = __$WorkerRankCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'full_name', fromJson: jString) String name,@JsonKey(fromJson: jPosition) Position position,@JsonKey(fromJson: jInt) int qty,@JsonKey(name: 'earned_uzs', fromJson: jDouble) double earned,@JsonKey(name: 'advances_uzs', fromJson: jDouble) double advance,@JsonKey(name: 'filial_id', fromJson: jIntN) int? branchId
});




}
/// @nodoc
class __$WorkerRankCopyWithImpl<$Res>
    implements _$WorkerRankCopyWith<$Res> {
  __$WorkerRankCopyWithImpl(this._self, this._then);

  final _WorkerRank _self;
  final $Res Function(_WorkerRank) _then;

/// Create a copy of WorkerRank
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? position = null,Object? qty = null,Object? earned = null,Object? advance = null,Object? branchId = freezed,}) {
  return _then(_WorkerRank(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,position: null == position ? _self.position : position // ignore: cast_nullable_to_non_nullable
as Position,qty: null == qty ? _self.qty : qty // ignore: cast_nullable_to_non_nullable
as int,earned: null == earned ? _self.earned : earned // ignore: cast_nullable_to_non_nullable
as double,advance: null == advance ? _self.advance : advance // ignore: cast_nullable_to_non_nullable
as double,branchId: freezed == branchId ? _self.branchId : branchId // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

/// @nodoc
mixin _$StatsWorkers {

 List<NamedValue> get byBranch; Map<Position, int> get byPosition; List<WorkerRank> get ranking; List<WorkerRank> get idle;
/// Create a copy of StatsWorkers
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StatsWorkersCopyWith<StatsWorkers> get copyWith => _$StatsWorkersCopyWithImpl<StatsWorkers>(this as StatsWorkers, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as StatsWorkers;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StatsWorkers&&const DeepCollectionEquality().equals(other.byBranch, _this.byBranch)&&const DeepCollectionEquality().equals(other.byPosition, _this.byPosition)&&const DeepCollectionEquality().equals(other.ranking, _this.ranking)&&const DeepCollectionEquality().equals(other.idle, _this.idle));
}


@override
int get hashCode {
  final _this = this as StatsWorkers;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.byBranch),const DeepCollectionEquality().hash(_this.byPosition),const DeepCollectionEquality().hash(_this.ranking),const DeepCollectionEquality().hash(_this.idle));
}

@override
String toString() {
  final _this = this as StatsWorkers;
  return 'StatsWorkers(byBranch: ${_this.byBranch}, byPosition: ${_this.byPosition}, ranking: ${_this.ranking}, idle: ${_this.idle})';
}


}

/// @nodoc
abstract mixin class $StatsWorkersCopyWith<$Res>  {
  factory $StatsWorkersCopyWith(StatsWorkers value, $Res Function(StatsWorkers) _then) = _$StatsWorkersCopyWithImpl;
@useResult
$Res call({
 List<NamedValue> byBranch, Map<Position, int> byPosition, List<WorkerRank> ranking, List<WorkerRank> idle
});




}
/// @nodoc
class _$StatsWorkersCopyWithImpl<$Res>
    implements $StatsWorkersCopyWith<$Res> {
  _$StatsWorkersCopyWithImpl(this._self, this._then);

  final StatsWorkers _self;
  final $Res Function(StatsWorkers) _then;

/// Create a copy of StatsWorkers
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? byBranch = null,Object? byPosition = null,Object? ranking = null,Object? idle = null,}) {
  return _then(StatsWorkers(
byBranch: null == byBranch ? _self.byBranch : byBranch // ignore: cast_nullable_to_non_nullable
as List<NamedValue>,byPosition: null == byPosition ? _self.byPosition : byPosition // ignore: cast_nullable_to_non_nullable
as Map<Position, int>,ranking: null == ranking ? _self.ranking : ranking // ignore: cast_nullable_to_non_nullable
as List<WorkerRank>,idle: null == idle ? _self.idle : idle // ignore: cast_nullable_to_non_nullable
as List<WorkerRank>,
  ));
}

}


/// Adds pattern-matching-related methods to [StatsWorkers].
extension StatsWorkersPatterns on StatsWorkers {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StatsWorkers value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StatsWorkers() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StatsWorkers value)  $default,){
final _that = this;
switch (_that) {
case _StatsWorkers():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StatsWorkers value)?  $default,){
final _that = this;
switch (_that) {
case _StatsWorkers() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<NamedValue> byBranch,  Map<Position, int> byPosition,  List<WorkerRank> ranking,  List<WorkerRank> idle)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StatsWorkers() when $default != null:
return $default(_that.byBranch,_that.byPosition,_that.ranking,_that.idle);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<NamedValue> byBranch,  Map<Position, int> byPosition,  List<WorkerRank> ranking,  List<WorkerRank> idle)  $default,) {final _that = this;
switch (_that) {
case _StatsWorkers():
return $default(_that.byBranch,_that.byPosition,_that.ranking,_that.idle);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<NamedValue> byBranch,  Map<Position, int> byPosition,  List<WorkerRank> ranking,  List<WorkerRank> idle)?  $default,) {final _that = this;
switch (_that) {
case _StatsWorkers() when $default != null:
return $default(_that.byBranch,_that.byPosition,_that.ranking,_that.idle);case _:
  return null;

}
}

}

/// @nodoc


class _StatsWorkers implements StatsWorkers {
  const _StatsWorkers({required  List<NamedValue> byBranch, required  Map<Position, int> byPosition, required  List<WorkerRank> ranking, required  List<WorkerRank> idle}): _byBranch = byBranch,_byPosition = byPosition,_ranking = ranking,_idle = idle;
  

 final  List<NamedValue> _byBranch;
@override List<NamedValue> get byBranch {
  if (_byBranch is EqualUnmodifiableListView) return _byBranch;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_byBranch);
}

 final  Map<Position, int> _byPosition;
@override Map<Position, int> get byPosition {
  if (_byPosition is EqualUnmodifiableMapView) return _byPosition;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_byPosition);
}

 final  List<WorkerRank> _ranking;
@override List<WorkerRank> get ranking {
  if (_ranking is EqualUnmodifiableListView) return _ranking;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_ranking);
}

 final  List<WorkerRank> _idle;
@override List<WorkerRank> get idle {
  if (_idle is EqualUnmodifiableListView) return _idle;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_idle);
}


/// Create a copy of StatsWorkers
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StatsWorkersCopyWith<_StatsWorkers> get copyWith => __$StatsWorkersCopyWithImpl<_StatsWorkers>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StatsWorkers&&const DeepCollectionEquality().equals(other.byBranch, _byBranch)&&const DeepCollectionEquality().equals(other.byPosition, _byPosition)&&const DeepCollectionEquality().equals(other.ranking, _ranking)&&const DeepCollectionEquality().equals(other.idle, _idle));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_byBranch),const DeepCollectionEquality().hash(_byPosition),const DeepCollectionEquality().hash(_ranking),const DeepCollectionEquality().hash(_idle));
}

@override
String toString() {
    return 'StatsWorkers(byBranch: $byBranch, byPosition: $byPosition, ranking: $ranking, idle: $idle)';
}


}

/// @nodoc
abstract mixin class _$StatsWorkersCopyWith<$Res> implements $StatsWorkersCopyWith<$Res> {
  factory _$StatsWorkersCopyWith(_StatsWorkers value, $Res Function(_StatsWorkers) _then) = __$StatsWorkersCopyWithImpl;
@override @useResult
$Res call({
 List<NamedValue> byBranch, Map<Position, int> byPosition, List<WorkerRank> ranking, List<WorkerRank> idle
});




}
/// @nodoc
class __$StatsWorkersCopyWithImpl<$Res>
    implements _$StatsWorkersCopyWith<$Res> {
  __$StatsWorkersCopyWithImpl(this._self, this._then);

  final _StatsWorkers _self;
  final $Res Function(_StatsWorkers) _then;

/// Create a copy of StatsWorkers
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? byBranch = null,Object? byPosition = null,Object? ranking = null,Object? idle = null,}) {
  return _then(_StatsWorkers(
byBranch: null == byBranch ? _self._byBranch : byBranch // ignore: cast_nullable_to_non_nullable
as List<NamedValue>,byPosition: null == byPosition ? _self._byPosition : byPosition // ignore: cast_nullable_to_non_nullable
as Map<Position, int>,ranking: null == ranking ? _self._ranking : ranking // ignore: cast_nullable_to_non_nullable
as List<WorkerRank>,idle: null == idle ? _self._idle : idle // ignore: cast_nullable_to_non_nullable
as List<WorkerRank>,
  ));
}


}

/// @nodoc
mixin _$StatsStock {

/// Filial bo'yicha: name = filial, qty = kg (`remaining_kg` — satr
/// bo'lib keladi), amount = so'm (`remaining_uzs`).
 List<NamedValue> get materials;/// name = model, extra = filial, qty = dona.
 List<NamedValue> get finished;/// name = model, extra = sotuvchi, qty = dona.
 List<NamedValue> get seller;
/// Create a copy of StatsStock
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StatsStockCopyWith<StatsStock> get copyWith => _$StatsStockCopyWithImpl<StatsStock>(this as StatsStock, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as StatsStock;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StatsStock&&const DeepCollectionEquality().equals(other.materials, _this.materials)&&const DeepCollectionEquality().equals(other.finished, _this.finished)&&const DeepCollectionEquality().equals(other.seller, _this.seller));
}


@override
int get hashCode {
  final _this = this as StatsStock;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.materials),const DeepCollectionEquality().hash(_this.finished),const DeepCollectionEquality().hash(_this.seller));
}

@override
String toString() {
  final _this = this as StatsStock;
  return 'StatsStock(materials: ${_this.materials}, finished: ${_this.finished}, seller: ${_this.seller})';
}


}

/// @nodoc
abstract mixin class $StatsStockCopyWith<$Res>  {
  factory $StatsStockCopyWith(StatsStock value, $Res Function(StatsStock) _then) = _$StatsStockCopyWithImpl;
@useResult
$Res call({
 List<NamedValue> materials, List<NamedValue> finished, List<NamedValue> seller
});




}
/// @nodoc
class _$StatsStockCopyWithImpl<$Res>
    implements $StatsStockCopyWith<$Res> {
  _$StatsStockCopyWithImpl(this._self, this._then);

  final StatsStock _self;
  final $Res Function(StatsStock) _then;

/// Create a copy of StatsStock
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? materials = null,Object? finished = null,Object? seller = null,}) {
  return _then(StatsStock(
materials: null == materials ? _self.materials : materials // ignore: cast_nullable_to_non_nullable
as List<NamedValue>,finished: null == finished ? _self.finished : finished // ignore: cast_nullable_to_non_nullable
as List<NamedValue>,seller: null == seller ? _self.seller : seller // ignore: cast_nullable_to_non_nullable
as List<NamedValue>,
  ));
}

}


/// Adds pattern-matching-related methods to [StatsStock].
extension StatsStockPatterns on StatsStock {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StatsStock value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StatsStock() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StatsStock value)  $default,){
final _that = this;
switch (_that) {
case _StatsStock():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StatsStock value)?  $default,){
final _that = this;
switch (_that) {
case _StatsStock() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<NamedValue> materials,  List<NamedValue> finished,  List<NamedValue> seller)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StatsStock() when $default != null:
return $default(_that.materials,_that.finished,_that.seller);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<NamedValue> materials,  List<NamedValue> finished,  List<NamedValue> seller)  $default,) {final _that = this;
switch (_that) {
case _StatsStock():
return $default(_that.materials,_that.finished,_that.seller);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<NamedValue> materials,  List<NamedValue> finished,  List<NamedValue> seller)?  $default,) {final _that = this;
switch (_that) {
case _StatsStock() when $default != null:
return $default(_that.materials,_that.finished,_that.seller);case _:
  return null;

}
}

}

/// @nodoc


class _StatsStock implements StatsStock {
  const _StatsStock({required  List<NamedValue> materials, required  List<NamedValue> finished, required  List<NamedValue> seller}): _materials = materials,_finished = finished,_seller = seller;
  

/// Filial bo'yicha: name = filial, qty = kg (`remaining_kg` — satr
/// bo'lib keladi), amount = so'm (`remaining_uzs`).
 final  List<NamedValue> _materials;
/// Filial bo'yicha: name = filial, qty = kg (`remaining_kg` — satr
/// bo'lib keladi), amount = so'm (`remaining_uzs`).
@override List<NamedValue> get materials {
  if (_materials is EqualUnmodifiableListView) return _materials;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_materials);
}

/// name = model, extra = filial, qty = dona.
 final  List<NamedValue> _finished;
/// name = model, extra = filial, qty = dona.
@override List<NamedValue> get finished {
  if (_finished is EqualUnmodifiableListView) return _finished;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_finished);
}

/// name = model, extra = sotuvchi, qty = dona.
 final  List<NamedValue> _seller;
/// name = model, extra = sotuvchi, qty = dona.
@override List<NamedValue> get seller {
  if (_seller is EqualUnmodifiableListView) return _seller;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_seller);
}


/// Create a copy of StatsStock
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StatsStockCopyWith<_StatsStock> get copyWith => __$StatsStockCopyWithImpl<_StatsStock>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StatsStock&&const DeepCollectionEquality().equals(other.materials, _materials)&&const DeepCollectionEquality().equals(other.finished, _finished)&&const DeepCollectionEquality().equals(other.seller, _seller));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_materials),const DeepCollectionEquality().hash(_finished),const DeepCollectionEquality().hash(_seller));
}

@override
String toString() {
    return 'StatsStock(materials: $materials, finished: $finished, seller: $seller)';
}


}

/// @nodoc
abstract mixin class _$StatsStockCopyWith<$Res> implements $StatsStockCopyWith<$Res> {
  factory _$StatsStockCopyWith(_StatsStock value, $Res Function(_StatsStock) _then) = __$StatsStockCopyWithImpl;
@override @useResult
$Res call({
 List<NamedValue> materials, List<NamedValue> finished, List<NamedValue> seller
});




}
/// @nodoc
class __$StatsStockCopyWithImpl<$Res>
    implements _$StatsStockCopyWith<$Res> {
  __$StatsStockCopyWithImpl(this._self, this._then);

  final _StatsStock _self;
  final $Res Function(_StatsStock) _then;

/// Create a copy of StatsStock
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? materials = null,Object? finished = null,Object? seller = null,}) {
  return _then(_StatsStock(
materials: null == materials ? _self._materials : materials // ignore: cast_nullable_to_non_nullable
as List<NamedValue>,finished: null == finished ? _self._finished : finished // ignore: cast_nullable_to_non_nullable
as List<NamedValue>,seller: null == seller ? _self._seller : seller // ignore: cast_nullable_to_non_nullable
as List<NamedValue>,
  ));
}


}

/// @nodoc
mixin _$StatsSales {

/// value = dona, value2 = so'm.
 List<SeriesPoint> get daily; List<NamedValue> get byModel; List<NamedValue> get byCustomer;
/// Create a copy of StatsSales
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StatsSalesCopyWith<StatsSales> get copyWith => _$StatsSalesCopyWithImpl<StatsSales>(this as StatsSales, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as StatsSales;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StatsSales&&const DeepCollectionEquality().equals(other.daily, _this.daily)&&const DeepCollectionEquality().equals(other.byModel, _this.byModel)&&const DeepCollectionEquality().equals(other.byCustomer, _this.byCustomer));
}


@override
int get hashCode {
  final _this = this as StatsSales;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.daily),const DeepCollectionEquality().hash(_this.byModel),const DeepCollectionEquality().hash(_this.byCustomer));
}

@override
String toString() {
  final _this = this as StatsSales;
  return 'StatsSales(daily: ${_this.daily}, byModel: ${_this.byModel}, byCustomer: ${_this.byCustomer})';
}


}

/// @nodoc
abstract mixin class $StatsSalesCopyWith<$Res>  {
  factory $StatsSalesCopyWith(StatsSales value, $Res Function(StatsSales) _then) = _$StatsSalesCopyWithImpl;
@useResult
$Res call({
 List<SeriesPoint> daily, List<NamedValue> byModel, List<NamedValue> byCustomer
});




}
/// @nodoc
class _$StatsSalesCopyWithImpl<$Res>
    implements $StatsSalesCopyWith<$Res> {
  _$StatsSalesCopyWithImpl(this._self, this._then);

  final StatsSales _self;
  final $Res Function(StatsSales) _then;

/// Create a copy of StatsSales
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? daily = null,Object? byModel = null,Object? byCustomer = null,}) {
  return _then(StatsSales(
daily: null == daily ? _self.daily : daily // ignore: cast_nullable_to_non_nullable
as List<SeriesPoint>,byModel: null == byModel ? _self.byModel : byModel // ignore: cast_nullable_to_non_nullable
as List<NamedValue>,byCustomer: null == byCustomer ? _self.byCustomer : byCustomer // ignore: cast_nullable_to_non_nullable
as List<NamedValue>,
  ));
}

}


/// Adds pattern-matching-related methods to [StatsSales].
extension StatsSalesPatterns on StatsSales {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StatsSales value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StatsSales() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StatsSales value)  $default,){
final _that = this;
switch (_that) {
case _StatsSales():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StatsSales value)?  $default,){
final _that = this;
switch (_that) {
case _StatsSales() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<SeriesPoint> daily,  List<NamedValue> byModel,  List<NamedValue> byCustomer)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StatsSales() when $default != null:
return $default(_that.daily,_that.byModel,_that.byCustomer);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<SeriesPoint> daily,  List<NamedValue> byModel,  List<NamedValue> byCustomer)  $default,) {final _that = this;
switch (_that) {
case _StatsSales():
return $default(_that.daily,_that.byModel,_that.byCustomer);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<SeriesPoint> daily,  List<NamedValue> byModel,  List<NamedValue> byCustomer)?  $default,) {final _that = this;
switch (_that) {
case _StatsSales() when $default != null:
return $default(_that.daily,_that.byModel,_that.byCustomer);case _:
  return null;

}
}

}

/// @nodoc


class _StatsSales implements StatsSales {
  const _StatsSales({required  List<SeriesPoint> daily, required  List<NamedValue> byModel, required  List<NamedValue> byCustomer}): _daily = daily,_byModel = byModel,_byCustomer = byCustomer;
  

/// value = dona, value2 = so'm.
 final  List<SeriesPoint> _daily;
/// value = dona, value2 = so'm.
@override List<SeriesPoint> get daily {
  if (_daily is EqualUnmodifiableListView) return _daily;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_daily);
}

 final  List<NamedValue> _byModel;
@override List<NamedValue> get byModel {
  if (_byModel is EqualUnmodifiableListView) return _byModel;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_byModel);
}

 final  List<NamedValue> _byCustomer;
@override List<NamedValue> get byCustomer {
  if (_byCustomer is EqualUnmodifiableListView) return _byCustomer;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_byCustomer);
}


/// Create a copy of StatsSales
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StatsSalesCopyWith<_StatsSales> get copyWith => __$StatsSalesCopyWithImpl<_StatsSales>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StatsSales&&const DeepCollectionEquality().equals(other.daily, _daily)&&const DeepCollectionEquality().equals(other.byModel, _byModel)&&const DeepCollectionEquality().equals(other.byCustomer, _byCustomer));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_daily),const DeepCollectionEquality().hash(_byModel),const DeepCollectionEquality().hash(_byCustomer));
}

@override
String toString() {
    return 'StatsSales(daily: $daily, byModel: $byModel, byCustomer: $byCustomer)';
}


}

/// @nodoc
abstract mixin class _$StatsSalesCopyWith<$Res> implements $StatsSalesCopyWith<$Res> {
  factory _$StatsSalesCopyWith(_StatsSales value, $Res Function(_StatsSales) _then) = __$StatsSalesCopyWithImpl;
@override @useResult
$Res call({
 List<SeriesPoint> daily, List<NamedValue> byModel, List<NamedValue> byCustomer
});




}
/// @nodoc
class __$StatsSalesCopyWithImpl<$Res>
    implements _$StatsSalesCopyWith<$Res> {
  __$StatsSalesCopyWithImpl(this._self, this._then);

  final _StatsSales _self;
  final $Res Function(_StatsSales) _then;

/// Create a copy of StatsSales
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? daily = null,Object? byModel = null,Object? byCustomer = null,}) {
  return _then(_StatsSales(
daily: null == daily ? _self._daily : daily // ignore: cast_nullable_to_non_nullable
as List<SeriesPoint>,byModel: null == byModel ? _self._byModel : byModel // ignore: cast_nullable_to_non_nullable
as List<NamedValue>,byCustomer: null == byCustomer ? _self._byCustomer : byCustomer // ignore: cast_nullable_to_non_nullable
as List<NamedValue>,
  ));
}


}


/// @nodoc
mixin _$FinanceMonth {

@JsonKey(fromJson: jString) String get month;@JsonKey(name: 'raw_purchase_uzs', fromJson: jDouble) double get material;@JsonKey(name: 'expenses_uzs', fromJson: jDouble) double get expenses;@JsonKey(name: 'wages_uzs', fromJson: jDouble) double get payroll;@JsonKey(name: 'advances_uzs', fromJson: jDouble) double get advance;@JsonKey(name: 'revenue_uzs', fromJson: jDouble) double get revenue;
/// Create a copy of FinanceMonth
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FinanceMonthCopyWith<FinanceMonth> get copyWith => _$FinanceMonthCopyWithImpl<FinanceMonth>(this as FinanceMonth, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as FinanceMonth;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FinanceMonth&&(identical(other.month, _this.month) || other.month == _this.month)&&(identical(other.material, _this.material) || other.material == _this.material)&&(identical(other.expenses, _this.expenses) || other.expenses == _this.expenses)&&(identical(other.payroll, _this.payroll) || other.payroll == _this.payroll)&&(identical(other.advance, _this.advance) || other.advance == _this.advance)&&(identical(other.revenue, _this.revenue) || other.revenue == _this.revenue));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as FinanceMonth;
  return Object.hash(runtimeType,_this.month,_this.material,_this.expenses,_this.payroll,_this.advance,_this.revenue);
}

@override
String toString() {
  final _this = this as FinanceMonth;
  return 'FinanceMonth(month: ${_this.month}, material: ${_this.material}, expenses: ${_this.expenses}, payroll: ${_this.payroll}, advance: ${_this.advance}, revenue: ${_this.revenue})';
}


}

/// @nodoc
abstract mixin class $FinanceMonthCopyWith<$Res>  {
  factory $FinanceMonthCopyWith(FinanceMonth value, $Res Function(FinanceMonth) _then) = _$FinanceMonthCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: jString) String month,@JsonKey(name: 'raw_purchase_uzs', fromJson: jDouble) double material,@JsonKey(name: 'expenses_uzs', fromJson: jDouble) double expenses,@JsonKey(name: 'wages_uzs', fromJson: jDouble) double payroll,@JsonKey(name: 'advances_uzs', fromJson: jDouble) double advance,@JsonKey(name: 'revenue_uzs', fromJson: jDouble) double revenue
});




}
/// @nodoc
class _$FinanceMonthCopyWithImpl<$Res>
    implements $FinanceMonthCopyWith<$Res> {
  _$FinanceMonthCopyWithImpl(this._self, this._then);

  final FinanceMonth _self;
  final $Res Function(FinanceMonth) _then;

/// Create a copy of FinanceMonth
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? month = null,Object? material = null,Object? expenses = null,Object? payroll = null,Object? advance = null,Object? revenue = null,}) {
  return _then(FinanceMonth(
month: null == month ? _self.month : month // ignore: cast_nullable_to_non_nullable
as String,material: null == material ? _self.material : material // ignore: cast_nullable_to_non_nullable
as double,expenses: null == expenses ? _self.expenses : expenses // ignore: cast_nullable_to_non_nullable
as double,payroll: null == payroll ? _self.payroll : payroll // ignore: cast_nullable_to_non_nullable
as double,advance: null == advance ? _self.advance : advance // ignore: cast_nullable_to_non_nullable
as double,revenue: null == revenue ? _self.revenue : revenue // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [FinanceMonth].
extension FinanceMonthPatterns on FinanceMonth {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FinanceMonth value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FinanceMonth() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FinanceMonth value)  $default,){
final _that = this;
switch (_that) {
case _FinanceMonth():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FinanceMonth value)?  $default,){
final _that = this;
switch (_that) {
case _FinanceMonth() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: jString)  String month, @JsonKey(name: 'raw_purchase_uzs', fromJson: jDouble)  double material, @JsonKey(name: 'expenses_uzs', fromJson: jDouble)  double expenses, @JsonKey(name: 'wages_uzs', fromJson: jDouble)  double payroll, @JsonKey(name: 'advances_uzs', fromJson: jDouble)  double advance, @JsonKey(name: 'revenue_uzs', fromJson: jDouble)  double revenue)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FinanceMonth() when $default != null:
return $default(_that.month,_that.material,_that.expenses,_that.payroll,_that.advance,_that.revenue);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: jString)  String month, @JsonKey(name: 'raw_purchase_uzs', fromJson: jDouble)  double material, @JsonKey(name: 'expenses_uzs', fromJson: jDouble)  double expenses, @JsonKey(name: 'wages_uzs', fromJson: jDouble)  double payroll, @JsonKey(name: 'advances_uzs', fromJson: jDouble)  double advance, @JsonKey(name: 'revenue_uzs', fromJson: jDouble)  double revenue)  $default,) {final _that = this;
switch (_that) {
case _FinanceMonth():
return $default(_that.month,_that.material,_that.expenses,_that.payroll,_that.advance,_that.revenue);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: jString)  String month, @JsonKey(name: 'raw_purchase_uzs', fromJson: jDouble)  double material, @JsonKey(name: 'expenses_uzs', fromJson: jDouble)  double expenses, @JsonKey(name: 'wages_uzs', fromJson: jDouble)  double payroll, @JsonKey(name: 'advances_uzs', fromJson: jDouble)  double advance, @JsonKey(name: 'revenue_uzs', fromJson: jDouble)  double revenue)?  $default,) {final _that = this;
switch (_that) {
case _FinanceMonth() when $default != null:
return $default(_that.month,_that.material,_that.expenses,_that.payroll,_that.advance,_that.revenue);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable(createToJson: false)

class _FinanceMonth extends FinanceMonth {
  const _FinanceMonth({@JsonKey(fromJson: jString) required this.month, @JsonKey(name: 'raw_purchase_uzs', fromJson: jDouble) required this.material, @JsonKey(name: 'expenses_uzs', fromJson: jDouble) required this.expenses, @JsonKey(name: 'wages_uzs', fromJson: jDouble) required this.payroll, @JsonKey(name: 'advances_uzs', fromJson: jDouble) required this.advance, @JsonKey(name: 'revenue_uzs', fromJson: jDouble) required this.revenue}): super._();
  factory _FinanceMonth.fromJson(Map<String, dynamic> json) => _$FinanceMonthFromJson(json);

@override@JsonKey(fromJson: jString) final  String month;
@override@JsonKey(name: 'raw_purchase_uzs', fromJson: jDouble) final  double material;
@override@JsonKey(name: 'expenses_uzs', fromJson: jDouble) final  double expenses;
@override@JsonKey(name: 'wages_uzs', fromJson: jDouble) final  double payroll;
@override@JsonKey(name: 'advances_uzs', fromJson: jDouble) final  double advance;
@override@JsonKey(name: 'revenue_uzs', fromJson: jDouble) final  double revenue;

/// Create a copy of FinanceMonth
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FinanceMonthCopyWith<_FinanceMonth> get copyWith => __$FinanceMonthCopyWithImpl<_FinanceMonth>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _FinanceMonth&&(identical(other.month, month) || other.month == month)&&(identical(other.material, material) || other.material == material)&&(identical(other.expenses, expenses) || other.expenses == expenses)&&(identical(other.payroll, payroll) || other.payroll == payroll)&&(identical(other.advance, advance) || other.advance == advance)&&(identical(other.revenue, revenue) || other.revenue == revenue));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,month,material,expenses,payroll,advance,revenue);
}

@override
String toString() {
    return 'FinanceMonth(month: $month, material: $material, expenses: $expenses, payroll: $payroll, advance: $advance, revenue: $revenue)';
}


}

/// @nodoc
abstract mixin class _$FinanceMonthCopyWith<$Res> implements $FinanceMonthCopyWith<$Res> {
  factory _$FinanceMonthCopyWith(_FinanceMonth value, $Res Function(_FinanceMonth) _then) = __$FinanceMonthCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: jString) String month,@JsonKey(name: 'raw_purchase_uzs', fromJson: jDouble) double material,@JsonKey(name: 'expenses_uzs', fromJson: jDouble) double expenses,@JsonKey(name: 'wages_uzs', fromJson: jDouble) double payroll,@JsonKey(name: 'advances_uzs', fromJson: jDouble) double advance,@JsonKey(name: 'revenue_uzs', fromJson: jDouble) double revenue
});




}
/// @nodoc
class __$FinanceMonthCopyWithImpl<$Res>
    implements _$FinanceMonthCopyWith<$Res> {
  __$FinanceMonthCopyWithImpl(this._self, this._then);

  final _FinanceMonth _self;
  final $Res Function(_FinanceMonth) _then;

/// Create a copy of FinanceMonth
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? month = null,Object? material = null,Object? expenses = null,Object? payroll = null,Object? advance = null,Object? revenue = null,}) {
  return _then(_FinanceMonth(
month: null == month ? _self.month : month // ignore: cast_nullable_to_non_nullable
as String,material: null == material ? _self.material : material // ignore: cast_nullable_to_non_nullable
as double,expenses: null == expenses ? _self.expenses : expenses // ignore: cast_nullable_to_non_nullable
as double,payroll: null == payroll ? _self.payroll : payroll // ignore: cast_nullable_to_non_nullable
as double,advance: null == advance ? _self.advance : advance // ignore: cast_nullable_to_non_nullable
as double,revenue: null == revenue ? _self.revenue : revenue // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}

/// @nodoc
mixin _$ProfitRow {

/// Model nomi, filial nomi yoki sana (`2026-12-14`).
 String get name; double get qty; double get revenue; double get cost; double get profit;
/// Create a copy of ProfitRow
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProfitRowCopyWith<ProfitRow> get copyWith => _$ProfitRowCopyWithImpl<ProfitRow>(this as ProfitRow, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ProfitRow;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProfitRow&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.qty, _this.qty) || other.qty == _this.qty)&&(identical(other.revenue, _this.revenue) || other.revenue == _this.revenue)&&(identical(other.cost, _this.cost) || other.cost == _this.cost)&&(identical(other.profit, _this.profit) || other.profit == _this.profit));
}


@override
int get hashCode {
  final _this = this as ProfitRow;
  return Object.hash(runtimeType,_this.name,_this.qty,_this.revenue,_this.cost,_this.profit);
}

@override
String toString() {
  final _this = this as ProfitRow;
  return 'ProfitRow(name: ${_this.name}, qty: ${_this.qty}, revenue: ${_this.revenue}, cost: ${_this.cost}, profit: ${_this.profit})';
}


}

/// @nodoc
abstract mixin class $ProfitRowCopyWith<$Res>  {
  factory $ProfitRowCopyWith(ProfitRow value, $Res Function(ProfitRow) _then) = _$ProfitRowCopyWithImpl;
@useResult
$Res call({
 String name, double qty, double revenue, double cost, double profit
});




}
/// @nodoc
class _$ProfitRowCopyWithImpl<$Res>
    implements $ProfitRowCopyWith<$Res> {
  _$ProfitRowCopyWithImpl(this._self, this._then);

  final ProfitRow _self;
  final $Res Function(ProfitRow) _then;

/// Create a copy of ProfitRow
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? qty = null,Object? revenue = null,Object? cost = null,Object? profit = null,}) {
  return _then(ProfitRow(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,qty: null == qty ? _self.qty : qty // ignore: cast_nullable_to_non_nullable
as double,revenue: null == revenue ? _self.revenue : revenue // ignore: cast_nullable_to_non_nullable
as double,cost: null == cost ? _self.cost : cost // ignore: cast_nullable_to_non_nullable
as double,profit: null == profit ? _self.profit : profit // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [ProfitRow].
extension ProfitRowPatterns on ProfitRow {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ProfitRow value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ProfitRow() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ProfitRow value)  $default,){
final _that = this;
switch (_that) {
case _ProfitRow():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ProfitRow value)?  $default,){
final _that = this;
switch (_that) {
case _ProfitRow() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name,  double qty,  double revenue,  double cost,  double profit)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ProfitRow() when $default != null:
return $default(_that.name,_that.qty,_that.revenue,_that.cost,_that.profit);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name,  double qty,  double revenue,  double cost,  double profit)  $default,) {final _that = this;
switch (_that) {
case _ProfitRow():
return $default(_that.name,_that.qty,_that.revenue,_that.cost,_that.profit);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name,  double qty,  double revenue,  double cost,  double profit)?  $default,) {final _that = this;
switch (_that) {
case _ProfitRow() when $default != null:
return $default(_that.name,_that.qty,_that.revenue,_that.cost,_that.profit);case _:
  return null;

}
}

}

/// @nodoc


class _ProfitRow implements ProfitRow {
  const _ProfitRow({required this.name, required this.qty, required this.revenue, required this.cost, required this.profit});
  

/// Model nomi, filial nomi yoki sana (`2026-12-14`).
@override final  String name;
@override final  double qty;
@override final  double revenue;
@override final  double cost;
@override final  double profit;

/// Create a copy of ProfitRow
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProfitRowCopyWith<_ProfitRow> get copyWith => __$ProfitRowCopyWithImpl<_ProfitRow>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProfitRow&&(identical(other.name, name) || other.name == name)&&(identical(other.qty, qty) || other.qty == qty)&&(identical(other.revenue, revenue) || other.revenue == revenue)&&(identical(other.cost, cost) || other.cost == cost)&&(identical(other.profit, profit) || other.profit == profit));
}


@override
int get hashCode {
    return Object.hash(runtimeType,name,qty,revenue,cost,profit);
}

@override
String toString() {
    return 'ProfitRow(name: $name, qty: $qty, revenue: $revenue, cost: $cost, profit: $profit)';
}


}

/// @nodoc
abstract mixin class _$ProfitRowCopyWith<$Res> implements $ProfitRowCopyWith<$Res> {
  factory _$ProfitRowCopyWith(_ProfitRow value, $Res Function(_ProfitRow) _then) = __$ProfitRowCopyWithImpl;
@override @useResult
$Res call({
 String name, double qty, double revenue, double cost, double profit
});




}
/// @nodoc
class __$ProfitRowCopyWithImpl<$Res>
    implements _$ProfitRowCopyWith<$Res> {
  __$ProfitRowCopyWithImpl(this._self, this._then);

  final _ProfitRow _self;
  final $Res Function(_ProfitRow) _then;

/// Create a copy of ProfitRow
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? qty = null,Object? revenue = null,Object? cost = null,Object? profit = null,}) {
  return _then(_ProfitRow(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,qty: null == qty ? _self.qty : qty // ignore: cast_nullable_to_non_nullable
as double,revenue: null == revenue ? _self.revenue : revenue // ignore: cast_nullable_to_non_nullable
as double,cost: null == cost ? _self.cost : cost // ignore: cast_nullable_to_non_nullable
as double,profit: null == profit ? _self.profit : profit // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}

/// @nodoc
mixin _$StatsProfit {

 int get qty; double get revenue; double get cost; double get profit;/// Foyda / tushum, foizda.
 double get marginPercent; List<ProfitRow> get byModel; List<ProfitRow> get byBranch;/// Kun bo'yicha, eski → yangi.
 List<ProfitRow> get byDay;
/// Create a copy of StatsProfit
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StatsProfitCopyWith<StatsProfit> get copyWith => _$StatsProfitCopyWithImpl<StatsProfit>(this as StatsProfit, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as StatsProfit;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StatsProfit&&(identical(other.qty, _this.qty) || other.qty == _this.qty)&&(identical(other.revenue, _this.revenue) || other.revenue == _this.revenue)&&(identical(other.cost, _this.cost) || other.cost == _this.cost)&&(identical(other.profit, _this.profit) || other.profit == _this.profit)&&(identical(other.marginPercent, _this.marginPercent) || other.marginPercent == _this.marginPercent)&&const DeepCollectionEquality().equals(other.byModel, _this.byModel)&&const DeepCollectionEquality().equals(other.byBranch, _this.byBranch)&&const DeepCollectionEquality().equals(other.byDay, _this.byDay));
}


@override
int get hashCode {
  final _this = this as StatsProfit;
  return Object.hash(runtimeType,_this.qty,_this.revenue,_this.cost,_this.profit,_this.marginPercent,const DeepCollectionEquality().hash(_this.byModel),const DeepCollectionEquality().hash(_this.byBranch),const DeepCollectionEquality().hash(_this.byDay));
}

@override
String toString() {
  final _this = this as StatsProfit;
  return 'StatsProfit(qty: ${_this.qty}, revenue: ${_this.revenue}, cost: ${_this.cost}, profit: ${_this.profit}, marginPercent: ${_this.marginPercent}, byModel: ${_this.byModel}, byBranch: ${_this.byBranch}, byDay: ${_this.byDay})';
}


}

/// @nodoc
abstract mixin class $StatsProfitCopyWith<$Res>  {
  factory $StatsProfitCopyWith(StatsProfit value, $Res Function(StatsProfit) _then) = _$StatsProfitCopyWithImpl;
@useResult
$Res call({
 int qty, double revenue, double cost, double profit, double marginPercent, List<ProfitRow> byModel, List<ProfitRow> byBranch, List<ProfitRow> byDay
});




}
/// @nodoc
class _$StatsProfitCopyWithImpl<$Res>
    implements $StatsProfitCopyWith<$Res> {
  _$StatsProfitCopyWithImpl(this._self, this._then);

  final StatsProfit _self;
  final $Res Function(StatsProfit) _then;

/// Create a copy of StatsProfit
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? qty = null,Object? revenue = null,Object? cost = null,Object? profit = null,Object? marginPercent = null,Object? byModel = null,Object? byBranch = null,Object? byDay = null,}) {
  return _then(StatsProfit(
qty: null == qty ? _self.qty : qty // ignore: cast_nullable_to_non_nullable
as int,revenue: null == revenue ? _self.revenue : revenue // ignore: cast_nullable_to_non_nullable
as double,cost: null == cost ? _self.cost : cost // ignore: cast_nullable_to_non_nullable
as double,profit: null == profit ? _self.profit : profit // ignore: cast_nullable_to_non_nullable
as double,marginPercent: null == marginPercent ? _self.marginPercent : marginPercent // ignore: cast_nullable_to_non_nullable
as double,byModel: null == byModel ? _self.byModel : byModel // ignore: cast_nullable_to_non_nullable
as List<ProfitRow>,byBranch: null == byBranch ? _self.byBranch : byBranch // ignore: cast_nullable_to_non_nullable
as List<ProfitRow>,byDay: null == byDay ? _self.byDay : byDay // ignore: cast_nullable_to_non_nullable
as List<ProfitRow>,
  ));
}

}


/// Adds pattern-matching-related methods to [StatsProfit].
extension StatsProfitPatterns on StatsProfit {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StatsProfit value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StatsProfit() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StatsProfit value)  $default,){
final _that = this;
switch (_that) {
case _StatsProfit():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StatsProfit value)?  $default,){
final _that = this;
switch (_that) {
case _StatsProfit() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int qty,  double revenue,  double cost,  double profit,  double marginPercent,  List<ProfitRow> byModel,  List<ProfitRow> byBranch,  List<ProfitRow> byDay)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StatsProfit() when $default != null:
return $default(_that.qty,_that.revenue,_that.cost,_that.profit,_that.marginPercent,_that.byModel,_that.byBranch,_that.byDay);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int qty,  double revenue,  double cost,  double profit,  double marginPercent,  List<ProfitRow> byModel,  List<ProfitRow> byBranch,  List<ProfitRow> byDay)  $default,) {final _that = this;
switch (_that) {
case _StatsProfit():
return $default(_that.qty,_that.revenue,_that.cost,_that.profit,_that.marginPercent,_that.byModel,_that.byBranch,_that.byDay);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int qty,  double revenue,  double cost,  double profit,  double marginPercent,  List<ProfitRow> byModel,  List<ProfitRow> byBranch,  List<ProfitRow> byDay)?  $default,) {final _that = this;
switch (_that) {
case _StatsProfit() when $default != null:
return $default(_that.qty,_that.revenue,_that.cost,_that.profit,_that.marginPercent,_that.byModel,_that.byBranch,_that.byDay);case _:
  return null;

}
}

}

/// @nodoc


class _StatsProfit implements StatsProfit {
  const _StatsProfit({required this.qty, required this.revenue, required this.cost, required this.profit, required this.marginPercent, required  List<ProfitRow> byModel, required  List<ProfitRow> byBranch, required  List<ProfitRow> byDay}): _byModel = byModel,_byBranch = byBranch,_byDay = byDay;
  

@override final  int qty;
@override final  double revenue;
@override final  double cost;
@override final  double profit;
/// Foyda / tushum, foizda.
@override final  double marginPercent;
 final  List<ProfitRow> _byModel;
@override List<ProfitRow> get byModel {
  if (_byModel is EqualUnmodifiableListView) return _byModel;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_byModel);
}

 final  List<ProfitRow> _byBranch;
@override List<ProfitRow> get byBranch {
  if (_byBranch is EqualUnmodifiableListView) return _byBranch;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_byBranch);
}

/// Kun bo'yicha, eski → yangi.
 final  List<ProfitRow> _byDay;
/// Kun bo'yicha, eski → yangi.
@override List<ProfitRow> get byDay {
  if (_byDay is EqualUnmodifiableListView) return _byDay;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_byDay);
}


/// Create a copy of StatsProfit
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StatsProfitCopyWith<_StatsProfit> get copyWith => __$StatsProfitCopyWithImpl<_StatsProfit>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StatsProfit&&(identical(other.qty, qty) || other.qty == qty)&&(identical(other.revenue, revenue) || other.revenue == revenue)&&(identical(other.cost, cost) || other.cost == cost)&&(identical(other.profit, profit) || other.profit == profit)&&(identical(other.marginPercent, marginPercent) || other.marginPercent == marginPercent)&&const DeepCollectionEquality().equals(other.byModel, _byModel)&&const DeepCollectionEquality().equals(other.byBranch, _byBranch)&&const DeepCollectionEquality().equals(other.byDay, _byDay));
}


@override
int get hashCode {
    return Object.hash(runtimeType,qty,revenue,cost,profit,marginPercent,const DeepCollectionEquality().hash(_byModel),const DeepCollectionEquality().hash(_byBranch),const DeepCollectionEquality().hash(_byDay));
}

@override
String toString() {
    return 'StatsProfit(qty: $qty, revenue: $revenue, cost: $cost, profit: $profit, marginPercent: $marginPercent, byModel: $byModel, byBranch: $byBranch, byDay: $byDay)';
}


}

/// @nodoc
abstract mixin class _$StatsProfitCopyWith<$Res> implements $StatsProfitCopyWith<$Res> {
  factory _$StatsProfitCopyWith(_StatsProfit value, $Res Function(_StatsProfit) _then) = __$StatsProfitCopyWithImpl;
@override @useResult
$Res call({
 int qty, double revenue, double cost, double profit, double marginPercent, List<ProfitRow> byModel, List<ProfitRow> byBranch, List<ProfitRow> byDay
});




}
/// @nodoc
class __$StatsProfitCopyWithImpl<$Res>
    implements _$StatsProfitCopyWith<$Res> {
  __$StatsProfitCopyWithImpl(this._self, this._then);

  final _StatsProfit _self;
  final $Res Function(_StatsProfit) _then;

/// Create a copy of StatsProfit
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? qty = null,Object? revenue = null,Object? cost = null,Object? profit = null,Object? marginPercent = null,Object? byModel = null,Object? byBranch = null,Object? byDay = null,}) {
  return _then(_StatsProfit(
qty: null == qty ? _self.qty : qty // ignore: cast_nullable_to_non_nullable
as int,revenue: null == revenue ? _self.revenue : revenue // ignore: cast_nullable_to_non_nullable
as double,cost: null == cost ? _self.cost : cost // ignore: cast_nullable_to_non_nullable
as double,profit: null == profit ? _self.profit : profit // ignore: cast_nullable_to_non_nullable
as double,marginPercent: null == marginPercent ? _self.marginPercent : marginPercent // ignore: cast_nullable_to_non_nullable
as double,byModel: null == byModel ? _self._byModel : byModel // ignore: cast_nullable_to_non_nullable
as List<ProfitRow>,byBranch: null == byBranch ? _self._byBranch : byBranch // ignore: cast_nullable_to_non_nullable
as List<ProfitRow>,byDay: null == byDay ? _self._byDay : byDay // ignore: cast_nullable_to_non_nullable
as List<ProfitRow>,
  ));
}


}

/// @nodoc
mixin _$StatsFinance {

 List<FinanceMonth> get months; List<NamedValue> get expensesByName;
/// Create a copy of StatsFinance
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StatsFinanceCopyWith<StatsFinance> get copyWith => _$StatsFinanceCopyWithImpl<StatsFinance>(this as StatsFinance, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as StatsFinance;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StatsFinance&&const DeepCollectionEquality().equals(other.months, _this.months)&&const DeepCollectionEquality().equals(other.expensesByName, _this.expensesByName));
}


@override
int get hashCode {
  final _this = this as StatsFinance;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.months),const DeepCollectionEquality().hash(_this.expensesByName));
}

@override
String toString() {
  final _this = this as StatsFinance;
  return 'StatsFinance(months: ${_this.months}, expensesByName: ${_this.expensesByName})';
}


}

/// @nodoc
abstract mixin class $StatsFinanceCopyWith<$Res>  {
  factory $StatsFinanceCopyWith(StatsFinance value, $Res Function(StatsFinance) _then) = _$StatsFinanceCopyWithImpl;
@useResult
$Res call({
 List<FinanceMonth> months, List<NamedValue> expensesByName
});




}
/// @nodoc
class _$StatsFinanceCopyWithImpl<$Res>
    implements $StatsFinanceCopyWith<$Res> {
  _$StatsFinanceCopyWithImpl(this._self, this._then);

  final StatsFinance _self;
  final $Res Function(StatsFinance) _then;

/// Create a copy of StatsFinance
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? months = null,Object? expensesByName = null,}) {
  return _then(StatsFinance(
months: null == months ? _self.months : months // ignore: cast_nullable_to_non_nullable
as List<FinanceMonth>,expensesByName: null == expensesByName ? _self.expensesByName : expensesByName // ignore: cast_nullable_to_non_nullable
as List<NamedValue>,
  ));
}

}


/// Adds pattern-matching-related methods to [StatsFinance].
extension StatsFinancePatterns on StatsFinance {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StatsFinance value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StatsFinance() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StatsFinance value)  $default,){
final _that = this;
switch (_that) {
case _StatsFinance():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StatsFinance value)?  $default,){
final _that = this;
switch (_that) {
case _StatsFinance() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<FinanceMonth> months,  List<NamedValue> expensesByName)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StatsFinance() when $default != null:
return $default(_that.months,_that.expensesByName);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<FinanceMonth> months,  List<NamedValue> expensesByName)  $default,) {final _that = this;
switch (_that) {
case _StatsFinance():
return $default(_that.months,_that.expensesByName);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<FinanceMonth> months,  List<NamedValue> expensesByName)?  $default,) {final _that = this;
switch (_that) {
case _StatsFinance() when $default != null:
return $default(_that.months,_that.expensesByName);case _:
  return null;

}
}

}

/// @nodoc


class _StatsFinance implements StatsFinance {
  const _StatsFinance({required  List<FinanceMonth> months, required  List<NamedValue> expensesByName}): _months = months,_expensesByName = expensesByName;
  

 final  List<FinanceMonth> _months;
@override List<FinanceMonth> get months {
  if (_months is EqualUnmodifiableListView) return _months;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_months);
}

 final  List<NamedValue> _expensesByName;
@override List<NamedValue> get expensesByName {
  if (_expensesByName is EqualUnmodifiableListView) return _expensesByName;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_expensesByName);
}


/// Create a copy of StatsFinance
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StatsFinanceCopyWith<_StatsFinance> get copyWith => __$StatsFinanceCopyWithImpl<_StatsFinance>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StatsFinance&&const DeepCollectionEquality().equals(other.months, _months)&&const DeepCollectionEquality().equals(other.expensesByName, _expensesByName));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_months),const DeepCollectionEquality().hash(_expensesByName));
}

@override
String toString() {
    return 'StatsFinance(months: $months, expensesByName: $expensesByName)';
}


}

/// @nodoc
abstract mixin class _$StatsFinanceCopyWith<$Res> implements $StatsFinanceCopyWith<$Res> {
  factory _$StatsFinanceCopyWith(_StatsFinance value, $Res Function(_StatsFinance) _then) = __$StatsFinanceCopyWithImpl;
@override @useResult
$Res call({
 List<FinanceMonth> months, List<NamedValue> expensesByName
});




}
/// @nodoc
class __$StatsFinanceCopyWithImpl<$Res>
    implements _$StatsFinanceCopyWith<$Res> {
  __$StatsFinanceCopyWithImpl(this._self, this._then);

  final _StatsFinance _self;
  final $Res Function(_StatsFinance) _then;

/// Create a copy of StatsFinance
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? months = null,Object? expensesByName = null,}) {
  return _then(_StatsFinance(
months: null == months ? _self._months : months // ignore: cast_nullable_to_non_nullable
as List<FinanceMonth>,expensesByName: null == expensesByName ? _self._expensesByName : expensesByName // ignore: cast_nullable_to_non_nullable
as List<NamedValue>,
  ));
}


}

// dart format on
