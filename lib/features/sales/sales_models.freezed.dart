// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'sales_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SellerStock {

@JsonKey(name: 'model_id', fromJson: jInt) int get modelId;@JsonKey(name: 'model_name', fromJson: jString) String get modelName;@JsonKey(name: 'thumb_url', fromJson: jMediaUrl) String? get imageUrl;@JsonKey(fromJson: jInt) int get qty;/// Narx qo'yilmagan bo'lsa `null` — bunday modelni sotib bo'lmaydi.
@JsonKey(fromJson: jDoubleN) double? get price;@JsonKey(fromJson: jCurrency) Currency get currency;
/// Create a copy of SellerStock
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SellerStockCopyWith<SellerStock> get copyWith => _$SellerStockCopyWithImpl<SellerStock>(this as SellerStock, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as SellerStock;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SellerStock&&(identical(other.modelId, _this.modelId) || other.modelId == _this.modelId)&&(identical(other.modelName, _this.modelName) || other.modelName == _this.modelName)&&(identical(other.imageUrl, _this.imageUrl) || other.imageUrl == _this.imageUrl)&&(identical(other.qty, _this.qty) || other.qty == _this.qty)&&(identical(other.price, _this.price) || other.price == _this.price)&&(identical(other.currency, _this.currency) || other.currency == _this.currency));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SellerStock;
  return Object.hash(runtimeType,_this.modelId,_this.modelName,_this.imageUrl,_this.qty,_this.price,_this.currency);
}

@override
String toString() {
  final _this = this as SellerStock;
  return 'SellerStock(modelId: ${_this.modelId}, modelName: ${_this.modelName}, imageUrl: ${_this.imageUrl}, qty: ${_this.qty}, price: ${_this.price}, currency: ${_this.currency})';
}


}

/// @nodoc
abstract mixin class $SellerStockCopyWith<$Res>  {
  factory $SellerStockCopyWith(SellerStock value, $Res Function(SellerStock) _then) = _$SellerStockCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'model_id', fromJson: jInt) int modelId,@JsonKey(name: 'model_name', fromJson: jString) String modelName,@JsonKey(name: 'thumb_url', fromJson: jMediaUrl) String? imageUrl,@JsonKey(fromJson: jInt) int qty,@JsonKey(fromJson: jDoubleN) double? price,@JsonKey(fromJson: jCurrency) Currency currency
});




}
/// @nodoc
class _$SellerStockCopyWithImpl<$Res>
    implements $SellerStockCopyWith<$Res> {
  _$SellerStockCopyWithImpl(this._self, this._then);

  final SellerStock _self;
  final $Res Function(SellerStock) _then;

/// Create a copy of SellerStock
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? modelId = null,Object? modelName = null,Object? imageUrl = freezed,Object? qty = null,Object? price = freezed,Object? currency = null,}) {
  return _then(SellerStock(
modelId: null == modelId ? _self.modelId : modelId // ignore: cast_nullable_to_non_nullable
as int,modelName: null == modelName ? _self.modelName : modelName // ignore: cast_nullable_to_non_nullable
as String,imageUrl: freezed == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String?,qty: null == qty ? _self.qty : qty // ignore: cast_nullable_to_non_nullable
as int,price: freezed == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as double?,currency: null == currency ? _self.currency : currency // ignore: cast_nullable_to_non_nullable
as Currency,
  ));
}

}


/// Adds pattern-matching-related methods to [SellerStock].
extension SellerStockPatterns on SellerStock {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SellerStock value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SellerStock() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SellerStock value)  $default,){
final _that = this;
switch (_that) {
case _SellerStock():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SellerStock value)?  $default,){
final _that = this;
switch (_that) {
case _SellerStock() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'model_id', fromJson: jInt)  int modelId, @JsonKey(name: 'model_name', fromJson: jString)  String modelName, @JsonKey(name: 'thumb_url', fromJson: jMediaUrl)  String? imageUrl, @JsonKey(fromJson: jInt)  int qty, @JsonKey(fromJson: jDoubleN)  double? price, @JsonKey(fromJson: jCurrency)  Currency currency)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SellerStock() when $default != null:
return $default(_that.modelId,_that.modelName,_that.imageUrl,_that.qty,_that.price,_that.currency);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'model_id', fromJson: jInt)  int modelId, @JsonKey(name: 'model_name', fromJson: jString)  String modelName, @JsonKey(name: 'thumb_url', fromJson: jMediaUrl)  String? imageUrl, @JsonKey(fromJson: jInt)  int qty, @JsonKey(fromJson: jDoubleN)  double? price, @JsonKey(fromJson: jCurrency)  Currency currency)  $default,) {final _that = this;
switch (_that) {
case _SellerStock():
return $default(_that.modelId,_that.modelName,_that.imageUrl,_that.qty,_that.price,_that.currency);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'model_id', fromJson: jInt)  int modelId, @JsonKey(name: 'model_name', fromJson: jString)  String modelName, @JsonKey(name: 'thumb_url', fromJson: jMediaUrl)  String? imageUrl, @JsonKey(fromJson: jInt)  int qty, @JsonKey(fromJson: jDoubleN)  double? price, @JsonKey(fromJson: jCurrency)  Currency currency)?  $default,) {final _that = this;
switch (_that) {
case _SellerStock() when $default != null:
return $default(_that.modelId,_that.modelName,_that.imageUrl,_that.qty,_that.price,_that.currency);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable(createToJson: false)

class _SellerStock extends SellerStock {
  const _SellerStock({@JsonKey(name: 'model_id', fromJson: jInt) required this.modelId, @JsonKey(name: 'model_name', fromJson: jString) required this.modelName, @JsonKey(name: 'thumb_url', fromJson: jMediaUrl) required this.imageUrl, @JsonKey(fromJson: jInt) required this.qty, @JsonKey(fromJson: jDoubleN) required this.price, @JsonKey(fromJson: jCurrency) required this.currency}): super._();
  factory _SellerStock.fromJson(Map<String, dynamic> json) => _$SellerStockFromJson(json);

@override@JsonKey(name: 'model_id', fromJson: jInt) final  int modelId;
@override@JsonKey(name: 'model_name', fromJson: jString) final  String modelName;
@override@JsonKey(name: 'thumb_url', fromJson: jMediaUrl) final  String? imageUrl;
@override@JsonKey(fromJson: jInt) final  int qty;
/// Narx qo'yilmagan bo'lsa `null` — bunday modelni sotib bo'lmaydi.
@override@JsonKey(fromJson: jDoubleN) final  double? price;
@override@JsonKey(fromJson: jCurrency) final  Currency currency;

/// Create a copy of SellerStock
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SellerStockCopyWith<_SellerStock> get copyWith => __$SellerStockCopyWithImpl<_SellerStock>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SellerStock&&(identical(other.modelId, modelId) || other.modelId == modelId)&&(identical(other.modelName, modelName) || other.modelName == modelName)&&(identical(other.imageUrl, imageUrl) || other.imageUrl == imageUrl)&&(identical(other.qty, qty) || other.qty == qty)&&(identical(other.price, price) || other.price == price)&&(identical(other.currency, currency) || other.currency == currency));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,modelId,modelName,imageUrl,qty,price,currency);
}

@override
String toString() {
    return 'SellerStock(modelId: $modelId, modelName: $modelName, imageUrl: $imageUrl, qty: $qty, price: $price, currency: $currency)';
}


}

/// @nodoc
abstract mixin class _$SellerStockCopyWith<$Res> implements $SellerStockCopyWith<$Res> {
  factory _$SellerStockCopyWith(_SellerStock value, $Res Function(_SellerStock) _then) = __$SellerStockCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'model_id', fromJson: jInt) int modelId,@JsonKey(name: 'model_name', fromJson: jString) String modelName,@JsonKey(name: 'thumb_url', fromJson: jMediaUrl) String? imageUrl,@JsonKey(fromJson: jInt) int qty,@JsonKey(fromJson: jDoubleN) double? price,@JsonKey(fromJson: jCurrency) Currency currency
});




}
/// @nodoc
class __$SellerStockCopyWithImpl<$Res>
    implements _$SellerStockCopyWith<$Res> {
  __$SellerStockCopyWithImpl(this._self, this._then);

  final _SellerStock _self;
  final $Res Function(_SellerStock) _then;

/// Create a copy of SellerStock
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? modelId = null,Object? modelName = null,Object? imageUrl = freezed,Object? qty = null,Object? price = freezed,Object? currency = null,}) {
  return _then(_SellerStock(
modelId: null == modelId ? _self.modelId : modelId // ignore: cast_nullable_to_non_nullable
as int,modelName: null == modelName ? _self.modelName : modelName // ignore: cast_nullable_to_non_nullable
as String,imageUrl: freezed == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String?,qty: null == qty ? _self.qty : qty // ignore: cast_nullable_to_non_nullable
as int,price: freezed == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as double?,currency: null == currency ? _self.currency : currency // ignore: cast_nullable_to_non_nullable
as Currency,
  ));
}


}


/// @nodoc
mixin _$Customer {

@JsonKey(fromJson: jInt) int get id;@JsonKey(name: 'full_name', fromJson: jString) String get name;@JsonKey(fromJson: jStringN) String? get phone;
/// Create a copy of Customer
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CustomerCopyWith<Customer> get copyWith => _$CustomerCopyWithImpl<Customer>(this as Customer, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as Customer;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Customer&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.phone, _this.phone) || other.phone == _this.phone));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Customer;
  return Object.hash(runtimeType,_this.id,_this.name,_this.phone);
}

@override
String toString() {
  final _this = this as Customer;
  return 'Customer(id: ${_this.id}, name: ${_this.name}, phone: ${_this.phone})';
}


}

/// @nodoc
abstract mixin class $CustomerCopyWith<$Res>  {
  factory $CustomerCopyWith(Customer value, $Res Function(Customer) _then) = _$CustomerCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: jInt) int id,@JsonKey(name: 'full_name', fromJson: jString) String name,@JsonKey(fromJson: jStringN) String? phone
});




}
/// @nodoc
class _$CustomerCopyWithImpl<$Res>
    implements $CustomerCopyWith<$Res> {
  _$CustomerCopyWithImpl(this._self, this._then);

  final Customer _self;
  final $Res Function(Customer) _then;

/// Create a copy of Customer
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? phone = freezed,}) {
  return _then(Customer(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [Customer].
extension CustomerPatterns on Customer {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Customer value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Customer() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Customer value)  $default,){
final _that = this;
switch (_that) {
case _Customer():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Customer value)?  $default,){
final _that = this;
switch (_that) {
case _Customer() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: jInt)  int id, @JsonKey(name: 'full_name', fromJson: jString)  String name, @JsonKey(fromJson: jStringN)  String? phone)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Customer() when $default != null:
return $default(_that.id,_that.name,_that.phone);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: jInt)  int id, @JsonKey(name: 'full_name', fromJson: jString)  String name, @JsonKey(fromJson: jStringN)  String? phone)  $default,) {final _that = this;
switch (_that) {
case _Customer():
return $default(_that.id,_that.name,_that.phone);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: jInt)  int id, @JsonKey(name: 'full_name', fromJson: jString)  String name, @JsonKey(fromJson: jStringN)  String? phone)?  $default,) {final _that = this;
switch (_that) {
case _Customer() when $default != null:
return $default(_that.id,_that.name,_that.phone);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable(createToJson: false)

class _Customer implements Customer {
  const _Customer({@JsonKey(fromJson: jInt) required this.id, @JsonKey(name: 'full_name', fromJson: jString) required this.name, @JsonKey(fromJson: jStringN) required this.phone});
  factory _Customer.fromJson(Map<String, dynamic> json) => _$CustomerFromJson(json);

@override@JsonKey(fromJson: jInt) final  int id;
@override@JsonKey(name: 'full_name', fromJson: jString) final  String name;
@override@JsonKey(fromJson: jStringN) final  String? phone;

/// Create a copy of Customer
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CustomerCopyWith<_Customer> get copyWith => __$CustomerCopyWithImpl<_Customer>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Customer&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.phone, phone) || other.phone == phone));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,phone);
}

@override
String toString() {
    return 'Customer(id: $id, name: $name, phone: $phone)';
}


}

/// @nodoc
abstract mixin class _$CustomerCopyWith<$Res> implements $CustomerCopyWith<$Res> {
  factory _$CustomerCopyWith(_Customer value, $Res Function(_Customer) _then) = __$CustomerCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: jInt) int id,@JsonKey(name: 'full_name', fromJson: jString) String name,@JsonKey(fromJson: jStringN) String? phone
});




}
/// @nodoc
class __$CustomerCopyWithImpl<$Res>
    implements _$CustomerCopyWith<$Res> {
  __$CustomerCopyWithImpl(this._self, this._then);

  final _Customer _self;
  final $Res Function(_Customer) _then;

/// Create a copy of Customer
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? phone = freezed,}) {
  return _then(_Customer(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$SaleItem {

@JsonKey(name: 'model_id', fromJson: jInt) int get modelId;@JsonKey(name: 'model_name', fromJson: jString) String get modelName;@JsonKey(fromJson: jInt) int get qty;@JsonKey(fromJson: jDouble) double get price;@JsonKey(fromJson: jCurrency) Currency get currency;@JsonKey(name: 'amount_uzs', fromJson: jDouble) double get amountUzs;
/// Create a copy of SaleItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SaleItemCopyWith<SaleItem> get copyWith => _$SaleItemCopyWithImpl<SaleItem>(this as SaleItem, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as SaleItem;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SaleItem&&(identical(other.modelId, _this.modelId) || other.modelId == _this.modelId)&&(identical(other.modelName, _this.modelName) || other.modelName == _this.modelName)&&(identical(other.qty, _this.qty) || other.qty == _this.qty)&&(identical(other.price, _this.price) || other.price == _this.price)&&(identical(other.currency, _this.currency) || other.currency == _this.currency)&&(identical(other.amountUzs, _this.amountUzs) || other.amountUzs == _this.amountUzs));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SaleItem;
  return Object.hash(runtimeType,_this.modelId,_this.modelName,_this.qty,_this.price,_this.currency,_this.amountUzs);
}

@override
String toString() {
  final _this = this as SaleItem;
  return 'SaleItem(modelId: ${_this.modelId}, modelName: ${_this.modelName}, qty: ${_this.qty}, price: ${_this.price}, currency: ${_this.currency}, amountUzs: ${_this.amountUzs})';
}


}

/// @nodoc
abstract mixin class $SaleItemCopyWith<$Res>  {
  factory $SaleItemCopyWith(SaleItem value, $Res Function(SaleItem) _then) = _$SaleItemCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'model_id', fromJson: jInt) int modelId,@JsonKey(name: 'model_name', fromJson: jString) String modelName,@JsonKey(fromJson: jInt) int qty,@JsonKey(fromJson: jDouble) double price,@JsonKey(fromJson: jCurrency) Currency currency,@JsonKey(name: 'amount_uzs', fromJson: jDouble) double amountUzs
});




}
/// @nodoc
class _$SaleItemCopyWithImpl<$Res>
    implements $SaleItemCopyWith<$Res> {
  _$SaleItemCopyWithImpl(this._self, this._then);

  final SaleItem _self;
  final $Res Function(SaleItem) _then;

/// Create a copy of SaleItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? modelId = null,Object? modelName = null,Object? qty = null,Object? price = null,Object? currency = null,Object? amountUzs = null,}) {
  return _then(SaleItem(
modelId: null == modelId ? _self.modelId : modelId // ignore: cast_nullable_to_non_nullable
as int,modelName: null == modelName ? _self.modelName : modelName // ignore: cast_nullable_to_non_nullable
as String,qty: null == qty ? _self.qty : qty // ignore: cast_nullable_to_non_nullable
as int,price: null == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as double,currency: null == currency ? _self.currency : currency // ignore: cast_nullable_to_non_nullable
as Currency,amountUzs: null == amountUzs ? _self.amountUzs : amountUzs // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [SaleItem].
extension SaleItemPatterns on SaleItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SaleItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SaleItem() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SaleItem value)  $default,){
final _that = this;
switch (_that) {
case _SaleItem():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SaleItem value)?  $default,){
final _that = this;
switch (_that) {
case _SaleItem() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'model_id', fromJson: jInt)  int modelId, @JsonKey(name: 'model_name', fromJson: jString)  String modelName, @JsonKey(fromJson: jInt)  int qty, @JsonKey(fromJson: jDouble)  double price, @JsonKey(fromJson: jCurrency)  Currency currency, @JsonKey(name: 'amount_uzs', fromJson: jDouble)  double amountUzs)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SaleItem() when $default != null:
return $default(_that.modelId,_that.modelName,_that.qty,_that.price,_that.currency,_that.amountUzs);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'model_id', fromJson: jInt)  int modelId, @JsonKey(name: 'model_name', fromJson: jString)  String modelName, @JsonKey(fromJson: jInt)  int qty, @JsonKey(fromJson: jDouble)  double price, @JsonKey(fromJson: jCurrency)  Currency currency, @JsonKey(name: 'amount_uzs', fromJson: jDouble)  double amountUzs)  $default,) {final _that = this;
switch (_that) {
case _SaleItem():
return $default(_that.modelId,_that.modelName,_that.qty,_that.price,_that.currency,_that.amountUzs);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'model_id', fromJson: jInt)  int modelId, @JsonKey(name: 'model_name', fromJson: jString)  String modelName, @JsonKey(fromJson: jInt)  int qty, @JsonKey(fromJson: jDouble)  double price, @JsonKey(fromJson: jCurrency)  Currency currency, @JsonKey(name: 'amount_uzs', fromJson: jDouble)  double amountUzs)?  $default,) {final _that = this;
switch (_that) {
case _SaleItem() when $default != null:
return $default(_that.modelId,_that.modelName,_that.qty,_that.price,_that.currency,_that.amountUzs);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable(createToJson: false)

class _SaleItem implements SaleItem {
  const _SaleItem({@JsonKey(name: 'model_id', fromJson: jInt) required this.modelId, @JsonKey(name: 'model_name', fromJson: jString) required this.modelName, @JsonKey(fromJson: jInt) required this.qty, @JsonKey(fromJson: jDouble) required this.price, @JsonKey(fromJson: jCurrency) required this.currency, @JsonKey(name: 'amount_uzs', fromJson: jDouble) required this.amountUzs});
  factory _SaleItem.fromJson(Map<String, dynamic> json) => _$SaleItemFromJson(json);

@override@JsonKey(name: 'model_id', fromJson: jInt) final  int modelId;
@override@JsonKey(name: 'model_name', fromJson: jString) final  String modelName;
@override@JsonKey(fromJson: jInt) final  int qty;
@override@JsonKey(fromJson: jDouble) final  double price;
@override@JsonKey(fromJson: jCurrency) final  Currency currency;
@override@JsonKey(name: 'amount_uzs', fromJson: jDouble) final  double amountUzs;

/// Create a copy of SaleItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SaleItemCopyWith<_SaleItem> get copyWith => __$SaleItemCopyWithImpl<_SaleItem>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SaleItem&&(identical(other.modelId, modelId) || other.modelId == modelId)&&(identical(other.modelName, modelName) || other.modelName == modelName)&&(identical(other.qty, qty) || other.qty == qty)&&(identical(other.price, price) || other.price == price)&&(identical(other.currency, currency) || other.currency == currency)&&(identical(other.amountUzs, amountUzs) || other.amountUzs == amountUzs));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,modelId,modelName,qty,price,currency,amountUzs);
}

@override
String toString() {
    return 'SaleItem(modelId: $modelId, modelName: $modelName, qty: $qty, price: $price, currency: $currency, amountUzs: $amountUzs)';
}


}

/// @nodoc
abstract mixin class _$SaleItemCopyWith<$Res> implements $SaleItemCopyWith<$Res> {
  factory _$SaleItemCopyWith(_SaleItem value, $Res Function(_SaleItem) _then) = __$SaleItemCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'model_id', fromJson: jInt) int modelId,@JsonKey(name: 'model_name', fromJson: jString) String modelName,@JsonKey(fromJson: jInt) int qty,@JsonKey(fromJson: jDouble) double price,@JsonKey(fromJson: jCurrency) Currency currency,@JsonKey(name: 'amount_uzs', fromJson: jDouble) double amountUzs
});




}
/// @nodoc
class __$SaleItemCopyWithImpl<$Res>
    implements _$SaleItemCopyWith<$Res> {
  __$SaleItemCopyWithImpl(this._self, this._then);

  final _SaleItem _self;
  final $Res Function(_SaleItem) _then;

/// Create a copy of SaleItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? modelId = null,Object? modelName = null,Object? qty = null,Object? price = null,Object? currency = null,Object? amountUzs = null,}) {
  return _then(_SaleItem(
modelId: null == modelId ? _self.modelId : modelId // ignore: cast_nullable_to_non_nullable
as int,modelName: null == modelName ? _self.modelName : modelName // ignore: cast_nullable_to_non_nullable
as String,qty: null == qty ? _self.qty : qty // ignore: cast_nullable_to_non_nullable
as int,price: null == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as double,currency: null == currency ? _self.currency : currency // ignore: cast_nullable_to_non_nullable
as Currency,amountUzs: null == amountUzs ? _self.amountUzs : amountUzs // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}


/// @nodoc
mixin _$Sale {

@JsonKey(fromJson: jInt) int get id;@JsonKey(fromJson: jDate) DateTime get date;@JsonKey(name: 'client_id', fromJson: jInt) int get customerId;@JsonKey(name: 'client_name', fromJson: jString) String get customerName;@JsonKey(fromJson: _readSaleItems) List<SaleItem> get items;@JsonKey(name: 'total_uzs', fromJson: jDouble) double get totalUzs;@JsonKey(name: 'status', fromJson: _cancelled) bool get isCancelled;
/// Create a copy of Sale
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SaleCopyWith<Sale> get copyWith => _$SaleCopyWithImpl<Sale>(this as Sale, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as Sale;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Sale&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.date, _this.date) || other.date == _this.date)&&(identical(other.customerId, _this.customerId) || other.customerId == _this.customerId)&&(identical(other.customerName, _this.customerName) || other.customerName == _this.customerName)&&const DeepCollectionEquality().equals(other.items, _this.items)&&(identical(other.totalUzs, _this.totalUzs) || other.totalUzs == _this.totalUzs)&&(identical(other.isCancelled, _this.isCancelled) || other.isCancelled == _this.isCancelled));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Sale;
  return Object.hash(runtimeType,_this.id,_this.date,_this.customerId,_this.customerName,const DeepCollectionEquality().hash(_this.items),_this.totalUzs,_this.isCancelled);
}

@override
String toString() {
  final _this = this as Sale;
  return 'Sale(id: ${_this.id}, date: ${_this.date}, customerId: ${_this.customerId}, customerName: ${_this.customerName}, items: ${_this.items}, totalUzs: ${_this.totalUzs}, isCancelled: ${_this.isCancelled})';
}


}

/// @nodoc
abstract mixin class $SaleCopyWith<$Res>  {
  factory $SaleCopyWith(Sale value, $Res Function(Sale) _then) = _$SaleCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: jInt) int id,@JsonKey(fromJson: jDate) DateTime date,@JsonKey(name: 'client_id', fromJson: jInt) int customerId,@JsonKey(name: 'client_name', fromJson: jString) String customerName,@JsonKey(fromJson: _readSaleItems) List<SaleItem> items,@JsonKey(name: 'total_uzs', fromJson: jDouble) double totalUzs,@JsonKey(name: 'status', fromJson: _cancelled) bool isCancelled
});




}
/// @nodoc
class _$SaleCopyWithImpl<$Res>
    implements $SaleCopyWith<$Res> {
  _$SaleCopyWithImpl(this._self, this._then);

  final Sale _self;
  final $Res Function(Sale) _then;

/// Create a copy of Sale
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? date = null,Object? customerId = null,Object? customerName = null,Object? items = null,Object? totalUzs = null,Object? isCancelled = null,}) {
  return _then(Sale(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime,customerId: null == customerId ? _self.customerId : customerId // ignore: cast_nullable_to_non_nullable
as int,customerName: null == customerName ? _self.customerName : customerName // ignore: cast_nullable_to_non_nullable
as String,items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<SaleItem>,totalUzs: null == totalUzs ? _self.totalUzs : totalUzs // ignore: cast_nullable_to_non_nullable
as double,isCancelled: null == isCancelled ? _self.isCancelled : isCancelled // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [Sale].
extension SalePatterns on Sale {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Sale value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Sale() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Sale value)  $default,){
final _that = this;
switch (_that) {
case _Sale():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Sale value)?  $default,){
final _that = this;
switch (_that) {
case _Sale() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: jInt)  int id, @JsonKey(fromJson: jDate)  DateTime date, @JsonKey(name: 'client_id', fromJson: jInt)  int customerId, @JsonKey(name: 'client_name', fromJson: jString)  String customerName, @JsonKey(fromJson: _readSaleItems)  List<SaleItem> items, @JsonKey(name: 'total_uzs', fromJson: jDouble)  double totalUzs, @JsonKey(name: 'status', fromJson: _cancelled)  bool isCancelled)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Sale() when $default != null:
return $default(_that.id,_that.date,_that.customerId,_that.customerName,_that.items,_that.totalUzs,_that.isCancelled);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: jInt)  int id, @JsonKey(fromJson: jDate)  DateTime date, @JsonKey(name: 'client_id', fromJson: jInt)  int customerId, @JsonKey(name: 'client_name', fromJson: jString)  String customerName, @JsonKey(fromJson: _readSaleItems)  List<SaleItem> items, @JsonKey(name: 'total_uzs', fromJson: jDouble)  double totalUzs, @JsonKey(name: 'status', fromJson: _cancelled)  bool isCancelled)  $default,) {final _that = this;
switch (_that) {
case _Sale():
return $default(_that.id,_that.date,_that.customerId,_that.customerName,_that.items,_that.totalUzs,_that.isCancelled);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: jInt)  int id, @JsonKey(fromJson: jDate)  DateTime date, @JsonKey(name: 'client_id', fromJson: jInt)  int customerId, @JsonKey(name: 'client_name', fromJson: jString)  String customerName, @JsonKey(fromJson: _readSaleItems)  List<SaleItem> items, @JsonKey(name: 'total_uzs', fromJson: jDouble)  double totalUzs, @JsonKey(name: 'status', fromJson: _cancelled)  bool isCancelled)?  $default,) {final _that = this;
switch (_that) {
case _Sale() when $default != null:
return $default(_that.id,_that.date,_that.customerId,_that.customerName,_that.items,_that.totalUzs,_that.isCancelled);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable(createToJson: false)

class _Sale extends Sale {
  const _Sale({@JsonKey(fromJson: jInt) required this.id, @JsonKey(fromJson: jDate) required this.date, @JsonKey(name: 'client_id', fromJson: jInt) required this.customerId, @JsonKey(name: 'client_name', fromJson: jString) required this.customerName, @JsonKey(fromJson: _readSaleItems) required  List<SaleItem> items, @JsonKey(name: 'total_uzs', fromJson: jDouble) required this.totalUzs, @JsonKey(name: 'status', fromJson: _cancelled) required this.isCancelled}): _items = items,super._();
  factory _Sale.fromJson(Map<String, dynamic> json) => _$SaleFromJson(json);

@override@JsonKey(fromJson: jInt) final  int id;
@override@JsonKey(fromJson: jDate) final  DateTime date;
@override@JsonKey(name: 'client_id', fromJson: jInt) final  int customerId;
@override@JsonKey(name: 'client_name', fromJson: jString) final  String customerName;
 final  List<SaleItem> _items;
@override@JsonKey(fromJson: _readSaleItems) List<SaleItem> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}

@override@JsonKey(name: 'total_uzs', fromJson: jDouble) final  double totalUzs;
@override@JsonKey(name: 'status', fromJson: _cancelled) final  bool isCancelled;

/// Create a copy of Sale
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SaleCopyWith<_Sale> get copyWith => __$SaleCopyWithImpl<_Sale>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Sale&&(identical(other.id, id) || other.id == id)&&(identical(other.date, date) || other.date == date)&&(identical(other.customerId, customerId) || other.customerId == customerId)&&(identical(other.customerName, customerName) || other.customerName == customerName)&&const DeepCollectionEquality().equals(other.items, _items)&&(identical(other.totalUzs, totalUzs) || other.totalUzs == totalUzs)&&(identical(other.isCancelled, isCancelled) || other.isCancelled == isCancelled));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,date,customerId,customerName,const DeepCollectionEquality().hash(_items),totalUzs,isCancelled);
}

@override
String toString() {
    return 'Sale(id: $id, date: $date, customerId: $customerId, customerName: $customerName, items: $items, totalUzs: $totalUzs, isCancelled: $isCancelled)';
}


}

/// @nodoc
abstract mixin class _$SaleCopyWith<$Res> implements $SaleCopyWith<$Res> {
  factory _$SaleCopyWith(_Sale value, $Res Function(_Sale) _then) = __$SaleCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: jInt) int id,@JsonKey(fromJson: jDate) DateTime date,@JsonKey(name: 'client_id', fromJson: jInt) int customerId,@JsonKey(name: 'client_name', fromJson: jString) String customerName,@JsonKey(fromJson: _readSaleItems) List<SaleItem> items,@JsonKey(name: 'total_uzs', fromJson: jDouble) double totalUzs,@JsonKey(name: 'status', fromJson: _cancelled) bool isCancelled
});




}
/// @nodoc
class __$SaleCopyWithImpl<$Res>
    implements _$SaleCopyWith<$Res> {
  __$SaleCopyWithImpl(this._self, this._then);

  final _Sale _self;
  final $Res Function(_Sale) _then;

/// Create a copy of Sale
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? date = null,Object? customerId = null,Object? customerName = null,Object? items = null,Object? totalUzs = null,Object? isCancelled = null,}) {
  return _then(_Sale(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime,customerId: null == customerId ? _self.customerId : customerId // ignore: cast_nullable_to_non_nullable
as int,customerName: null == customerName ? _self.customerName : customerName // ignore: cast_nullable_to_non_nullable
as String,items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<SaleItem>,totalUzs: null == totalUzs ? _self.totalUzs : totalUzs // ignore: cast_nullable_to_non_nullable
as double,isCancelled: null == isCancelled ? _self.isCancelled : isCancelled // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc
mixin _$SaleLineInput {

 int get modelId; int get qty; double get price; Currency get currency;
/// Create a copy of SaleLineInput
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SaleLineInputCopyWith<SaleLineInput> get copyWith => _$SaleLineInputCopyWithImpl<SaleLineInput>(this as SaleLineInput, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as SaleLineInput;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SaleLineInput&&(identical(other.modelId, _this.modelId) || other.modelId == _this.modelId)&&(identical(other.qty, _this.qty) || other.qty == _this.qty)&&(identical(other.price, _this.price) || other.price == _this.price)&&(identical(other.currency, _this.currency) || other.currency == _this.currency));
}


@override
int get hashCode {
  final _this = this as SaleLineInput;
  return Object.hash(runtimeType,_this.modelId,_this.qty,_this.price,_this.currency);
}

@override
String toString() {
  final _this = this as SaleLineInput;
  return 'SaleLineInput(modelId: ${_this.modelId}, qty: ${_this.qty}, price: ${_this.price}, currency: ${_this.currency})';
}


}

/// @nodoc
abstract mixin class $SaleLineInputCopyWith<$Res>  {
  factory $SaleLineInputCopyWith(SaleLineInput value, $Res Function(SaleLineInput) _then) = _$SaleLineInputCopyWithImpl;
@useResult
$Res call({
 int modelId, int qty, double price, Currency currency
});




}
/// @nodoc
class _$SaleLineInputCopyWithImpl<$Res>
    implements $SaleLineInputCopyWith<$Res> {
  _$SaleLineInputCopyWithImpl(this._self, this._then);

  final SaleLineInput _self;
  final $Res Function(SaleLineInput) _then;

/// Create a copy of SaleLineInput
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? modelId = null,Object? qty = null,Object? price = null,Object? currency = null,}) {
  return _then(SaleLineInput(
modelId: null == modelId ? _self.modelId : modelId // ignore: cast_nullable_to_non_nullable
as int,qty: null == qty ? _self.qty : qty // ignore: cast_nullable_to_non_nullable
as int,price: null == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as double,currency: null == currency ? _self.currency : currency // ignore: cast_nullable_to_non_nullable
as Currency,
  ));
}

}


/// Adds pattern-matching-related methods to [SaleLineInput].
extension SaleLineInputPatterns on SaleLineInput {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SaleLineInput value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SaleLineInput() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SaleLineInput value)  $default,){
final _that = this;
switch (_that) {
case _SaleLineInput():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SaleLineInput value)?  $default,){
final _that = this;
switch (_that) {
case _SaleLineInput() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int modelId,  int qty,  double price,  Currency currency)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SaleLineInput() when $default != null:
return $default(_that.modelId,_that.qty,_that.price,_that.currency);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int modelId,  int qty,  double price,  Currency currency)  $default,) {final _that = this;
switch (_that) {
case _SaleLineInput():
return $default(_that.modelId,_that.qty,_that.price,_that.currency);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int modelId,  int qty,  double price,  Currency currency)?  $default,) {final _that = this;
switch (_that) {
case _SaleLineInput() when $default != null:
return $default(_that.modelId,_that.qty,_that.price,_that.currency);case _:
  return null;

}
}

}

/// @nodoc


class _SaleLineInput extends SaleLineInput {
  const _SaleLineInput({required this.modelId, required this.qty, required this.price, required this.currency}): super._();
  

@override final  int modelId;
@override final  int qty;
@override final  double price;
@override final  Currency currency;

/// Create a copy of SaleLineInput
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SaleLineInputCopyWith<_SaleLineInput> get copyWith => __$SaleLineInputCopyWithImpl<_SaleLineInput>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SaleLineInput&&(identical(other.modelId, modelId) || other.modelId == modelId)&&(identical(other.qty, qty) || other.qty == qty)&&(identical(other.price, price) || other.price == price)&&(identical(other.currency, currency) || other.currency == currency));
}


@override
int get hashCode {
    return Object.hash(runtimeType,modelId,qty,price,currency);
}

@override
String toString() {
    return 'SaleLineInput(modelId: $modelId, qty: $qty, price: $price, currency: $currency)';
}


}

/// @nodoc
abstract mixin class _$SaleLineInputCopyWith<$Res> implements $SaleLineInputCopyWith<$Res> {
  factory _$SaleLineInputCopyWith(_SaleLineInput value, $Res Function(_SaleLineInput) _then) = __$SaleLineInputCopyWithImpl;
@override @useResult
$Res call({
 int modelId, int qty, double price, Currency currency
});




}
/// @nodoc
class __$SaleLineInputCopyWithImpl<$Res>
    implements _$SaleLineInputCopyWith<$Res> {
  __$SaleLineInputCopyWithImpl(this._self, this._then);

  final _SaleLineInput _self;
  final $Res Function(_SaleLineInput) _then;

/// Create a copy of SaleLineInput
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? modelId = null,Object? qty = null,Object? price = null,Object? currency = null,}) {
  return _then(_SaleLineInput(
modelId: null == modelId ? _self.modelId : modelId // ignore: cast_nullable_to_non_nullable
as int,qty: null == qty ? _self.qty : qty // ignore: cast_nullable_to_non_nullable
as int,price: null == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as double,currency: null == currency ? _self.currency : currency // ignore: cast_nullable_to_non_nullable
as Currency,
  ));
}


}

// dart format on
