// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'garment_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$StagePrice {

@JsonKey(fromJson: jStage) Stage get stage;@JsonKey(fromJson: jBoolTrue) bool get enabled;@JsonKey(name: 'price_uzs', fromJson: jDouble) double get price;/// Shu bosqichga qo'shimcha xizmat (backend har bosqichda saqlaydi).
@JsonKey(name: 'extra_uzs', fromJson: jDouble) double get extra;
/// Create a copy of StagePrice
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StagePriceCopyWith<StagePrice> get copyWith => _$StagePriceCopyWithImpl<StagePrice>(this as StagePrice, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as StagePrice;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StagePrice&&(identical(other.stage, _this.stage) || other.stage == _this.stage)&&(identical(other.enabled, _this.enabled) || other.enabled == _this.enabled)&&(identical(other.price, _this.price) || other.price == _this.price)&&(identical(other.extra, _this.extra) || other.extra == _this.extra));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as StagePrice;
  return Object.hash(runtimeType,_this.stage,_this.enabled,_this.price,_this.extra);
}

@override
String toString() {
  final _this = this as StagePrice;
  return 'StagePrice(stage: ${_this.stage}, enabled: ${_this.enabled}, price: ${_this.price}, extra: ${_this.extra})';
}


}

/// @nodoc
abstract mixin class $StagePriceCopyWith<$Res>  {
  factory $StagePriceCopyWith(StagePrice value, $Res Function(StagePrice) _then) = _$StagePriceCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: jStage) Stage stage,@JsonKey(fromJson: jBoolTrue) bool enabled,@JsonKey(name: 'price_uzs', fromJson: jDouble) double price,@JsonKey(name: 'extra_uzs', fromJson: jDouble) double extra
});




}
/// @nodoc
class _$StagePriceCopyWithImpl<$Res>
    implements $StagePriceCopyWith<$Res> {
  _$StagePriceCopyWithImpl(this._self, this._then);

  final StagePrice _self;
  final $Res Function(StagePrice) _then;

/// Create a copy of StagePrice
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? stage = null,Object? enabled = null,Object? price = null,Object? extra = null,}) {
  return _then(StagePrice(
stage: null == stage ? _self.stage : stage // ignore: cast_nullable_to_non_nullable
as Stage,enabled: null == enabled ? _self.enabled : enabled // ignore: cast_nullable_to_non_nullable
as bool,price: null == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as double,extra: null == extra ? _self.extra : extra // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [StagePrice].
extension StagePricePatterns on StagePrice {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StagePrice value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StagePrice() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StagePrice value)  $default,){
final _that = this;
switch (_that) {
case _StagePrice():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StagePrice value)?  $default,){
final _that = this;
switch (_that) {
case _StagePrice() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: jStage)  Stage stage, @JsonKey(fromJson: jBoolTrue)  bool enabled, @JsonKey(name: 'price_uzs', fromJson: jDouble)  double price, @JsonKey(name: 'extra_uzs', fromJson: jDouble)  double extra)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StagePrice() when $default != null:
return $default(_that.stage,_that.enabled,_that.price,_that.extra);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: jStage)  Stage stage, @JsonKey(fromJson: jBoolTrue)  bool enabled, @JsonKey(name: 'price_uzs', fromJson: jDouble)  double price, @JsonKey(name: 'extra_uzs', fromJson: jDouble)  double extra)  $default,) {final _that = this;
switch (_that) {
case _StagePrice():
return $default(_that.stage,_that.enabled,_that.price,_that.extra);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: jStage)  Stage stage, @JsonKey(fromJson: jBoolTrue)  bool enabled, @JsonKey(name: 'price_uzs', fromJson: jDouble)  double price, @JsonKey(name: 'extra_uzs', fromJson: jDouble)  double extra)?  $default,) {final _that = this;
switch (_that) {
case _StagePrice() when $default != null:
return $default(_that.stage,_that.enabled,_that.price,_that.extra);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable(createToJson: false)

class _StagePrice extends StagePrice {
  const _StagePrice({@JsonKey(fromJson: jStage) required this.stage, @JsonKey(fromJson: jBoolTrue) required this.enabled, @JsonKey(name: 'price_uzs', fromJson: jDouble) required this.price, @JsonKey(name: 'extra_uzs', fromJson: jDouble) this.extra = 0}): super._();
  factory _StagePrice.fromJson(Map<String, dynamic> json) => _$StagePriceFromJson(json);

@override@JsonKey(fromJson: jStage) final  Stage stage;
@override@JsonKey(fromJson: jBoolTrue) final  bool enabled;
@override@JsonKey(name: 'price_uzs', fromJson: jDouble) final  double price;
/// Shu bosqichga qo'shimcha xizmat (backend har bosqichda saqlaydi).
@override@JsonKey(name: 'extra_uzs', fromJson: jDouble) final  double extra;

/// Create a copy of StagePrice
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StagePriceCopyWith<_StagePrice> get copyWith => __$StagePriceCopyWithImpl<_StagePrice>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StagePrice&&(identical(other.stage, stage) || other.stage == stage)&&(identical(other.enabled, enabled) || other.enabled == enabled)&&(identical(other.price, price) || other.price == price)&&(identical(other.extra, extra) || other.extra == extra));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,stage,enabled,price,extra);
}

@override
String toString() {
    return 'StagePrice(stage: $stage, enabled: $enabled, price: $price, extra: $extra)';
}


}

/// @nodoc
abstract mixin class _$StagePriceCopyWith<$Res> implements $StagePriceCopyWith<$Res> {
  factory _$StagePriceCopyWith(_StagePrice value, $Res Function(_StagePrice) _then) = __$StagePriceCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: jStage) Stage stage,@JsonKey(fromJson: jBoolTrue) bool enabled,@JsonKey(name: 'price_uzs', fromJson: jDouble) double price,@JsonKey(name: 'extra_uzs', fromJson: jDouble) double extra
});




}
/// @nodoc
class __$StagePriceCopyWithImpl<$Res>
    implements _$StagePriceCopyWith<$Res> {
  __$StagePriceCopyWithImpl(this._self, this._then);

  final _StagePrice _self;
  final $Res Function(_StagePrice) _then;

/// Create a copy of StagePrice
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? stage = null,Object? enabled = null,Object? price = null,Object? extra = null,}) {
  return _then(_StagePrice(
stage: null == stage ? _self.stage : stage // ignore: cast_nullable_to_non_nullable
as Stage,enabled: null == enabled ? _self.enabled : enabled // ignore: cast_nullable_to_non_nullable
as bool,price: null == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as double,extra: null == extra ? _self.extra : extra // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}

/// @nodoc
mixin _$GarmentModel {

 int get id; String get name; String? get color; String? get imageUrl; List<String> get parts; List<StagePrice> get stages; double get dtfPrice; double get extraService; bool get isActive;
/// Create a copy of GarmentModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GarmentModelCopyWith<GarmentModel> get copyWith => _$GarmentModelCopyWithImpl<GarmentModel>(this as GarmentModel, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as GarmentModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GarmentModel&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.color, _this.color) || other.color == _this.color)&&(identical(other.imageUrl, _this.imageUrl) || other.imageUrl == _this.imageUrl)&&const DeepCollectionEquality().equals(other.parts, _this.parts)&&const DeepCollectionEquality().equals(other.stages, _this.stages)&&(identical(other.dtfPrice, _this.dtfPrice) || other.dtfPrice == _this.dtfPrice)&&(identical(other.extraService, _this.extraService) || other.extraService == _this.extraService)&&(identical(other.isActive, _this.isActive) || other.isActive == _this.isActive));
}


@override
int get hashCode {
  final _this = this as GarmentModel;
  return Object.hash(runtimeType,_this.id,_this.name,_this.color,_this.imageUrl,const DeepCollectionEquality().hash(_this.parts),const DeepCollectionEquality().hash(_this.stages),_this.dtfPrice,_this.extraService,_this.isActive);
}

@override
String toString() {
  final _this = this as GarmentModel;
  return 'GarmentModel(id: ${_this.id}, name: ${_this.name}, color: ${_this.color}, imageUrl: ${_this.imageUrl}, parts: ${_this.parts}, stages: ${_this.stages}, dtfPrice: ${_this.dtfPrice}, extraService: ${_this.extraService}, isActive: ${_this.isActive})';
}


}

/// @nodoc
abstract mixin class $GarmentModelCopyWith<$Res>  {
  factory $GarmentModelCopyWith(GarmentModel value, $Res Function(GarmentModel) _then) = _$GarmentModelCopyWithImpl;
@useResult
$Res call({
 int id, String name, String? color, String? imageUrl, List<String> parts, List<StagePrice> stages, double dtfPrice, double extraService, bool isActive
});




}
/// @nodoc
class _$GarmentModelCopyWithImpl<$Res>
    implements $GarmentModelCopyWith<$Res> {
  _$GarmentModelCopyWithImpl(this._self, this._then);

  final GarmentModel _self;
  final $Res Function(GarmentModel) _then;

/// Create a copy of GarmentModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? color = freezed,Object? imageUrl = freezed,Object? parts = null,Object? stages = null,Object? dtfPrice = null,Object? extraService = null,Object? isActive = null,}) {
  return _then(GarmentModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,color: freezed == color ? _self.color : color // ignore: cast_nullable_to_non_nullable
as String?,imageUrl: freezed == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String?,parts: null == parts ? _self.parts : parts // ignore: cast_nullable_to_non_nullable
as List<String>,stages: null == stages ? _self.stages : stages // ignore: cast_nullable_to_non_nullable
as List<StagePrice>,dtfPrice: null == dtfPrice ? _self.dtfPrice : dtfPrice // ignore: cast_nullable_to_non_nullable
as double,extraService: null == extraService ? _self.extraService : extraService // ignore: cast_nullable_to_non_nullable
as double,isActive: null == isActive ? _self.isActive : isActive // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [GarmentModel].
extension GarmentModelPatterns on GarmentModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GarmentModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GarmentModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GarmentModel value)  $default,){
final _that = this;
switch (_that) {
case _GarmentModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GarmentModel value)?  $default,){
final _that = this;
switch (_that) {
case _GarmentModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String name,  String? color,  String? imageUrl,  List<String> parts,  List<StagePrice> stages,  double dtfPrice,  double extraService,  bool isActive)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GarmentModel() when $default != null:
return $default(_that.id,_that.name,_that.color,_that.imageUrl,_that.parts,_that.stages,_that.dtfPrice,_that.extraService,_that.isActive);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String name,  String? color,  String? imageUrl,  List<String> parts,  List<StagePrice> stages,  double dtfPrice,  double extraService,  bool isActive)  $default,) {final _that = this;
switch (_that) {
case _GarmentModel():
return $default(_that.id,_that.name,_that.color,_that.imageUrl,_that.parts,_that.stages,_that.dtfPrice,_that.extraService,_that.isActive);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String name,  String? color,  String? imageUrl,  List<String> parts,  List<StagePrice> stages,  double dtfPrice,  double extraService,  bool isActive)?  $default,) {final _that = this;
switch (_that) {
case _GarmentModel() when $default != null:
return $default(_that.id,_that.name,_that.color,_that.imageUrl,_that.parts,_that.stages,_that.dtfPrice,_that.extraService,_that.isActive);case _:
  return null;

}
}

}

/// @nodoc


class _GarmentModel extends GarmentModel {
  const _GarmentModel({required this.id, required this.name, required this.color, required this.imageUrl, required  List<String> parts, required  List<StagePrice> stages, required this.dtfPrice, required this.extraService, required this.isActive}): _parts = parts,_stages = stages,super._();
  

@override final  int id;
@override final  String name;
@override final  String? color;
@override final  String? imageUrl;
 final  List<String> _parts;
@override List<String> get parts {
  if (_parts is EqualUnmodifiableListView) return _parts;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_parts);
}

 final  List<StagePrice> _stages;
@override List<StagePrice> get stages {
  if (_stages is EqualUnmodifiableListView) return _stages;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_stages);
}

@override final  double dtfPrice;
@override final  double extraService;
@override final  bool isActive;

/// Create a copy of GarmentModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GarmentModelCopyWith<_GarmentModel> get copyWith => __$GarmentModelCopyWithImpl<_GarmentModel>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _GarmentModel&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.color, color) || other.color == color)&&(identical(other.imageUrl, imageUrl) || other.imageUrl == imageUrl)&&const DeepCollectionEquality().equals(other.parts, _parts)&&const DeepCollectionEquality().equals(other.stages, _stages)&&(identical(other.dtfPrice, dtfPrice) || other.dtfPrice == dtfPrice)&&(identical(other.extraService, extraService) || other.extraService == extraService)&&(identical(other.isActive, isActive) || other.isActive == isActive));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,name,color,imageUrl,const DeepCollectionEquality().hash(_parts),const DeepCollectionEquality().hash(_stages),dtfPrice,extraService,isActive);
}

@override
String toString() {
    return 'GarmentModel(id: $id, name: $name, color: $color, imageUrl: $imageUrl, parts: $parts, stages: $stages, dtfPrice: $dtfPrice, extraService: $extraService, isActive: $isActive)';
}


}

/// @nodoc
abstract mixin class _$GarmentModelCopyWith<$Res> implements $GarmentModelCopyWith<$Res> {
  factory _$GarmentModelCopyWith(_GarmentModel value, $Res Function(_GarmentModel) _then) = __$GarmentModelCopyWithImpl;
@override @useResult
$Res call({
 int id, String name, String? color, String? imageUrl, List<String> parts, List<StagePrice> stages, double dtfPrice, double extraService, bool isActive
});




}
/// @nodoc
class __$GarmentModelCopyWithImpl<$Res>
    implements _$GarmentModelCopyWith<$Res> {
  __$GarmentModelCopyWithImpl(this._self, this._then);

  final _GarmentModel _self;
  final $Res Function(_GarmentModel) _then;

/// Create a copy of GarmentModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? color = freezed,Object? imageUrl = freezed,Object? parts = null,Object? stages = null,Object? dtfPrice = null,Object? extraService = null,Object? isActive = null,}) {
  return _then(_GarmentModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,color: freezed == color ? _self.color : color // ignore: cast_nullable_to_non_nullable
as String?,imageUrl: freezed == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String?,parts: null == parts ? _self._parts : parts // ignore: cast_nullable_to_non_nullable
as List<String>,stages: null == stages ? _self._stages : stages // ignore: cast_nullable_to_non_nullable
as List<StagePrice>,dtfPrice: null == dtfPrice ? _self.dtfPrice : dtfPrice // ignore: cast_nullable_to_non_nullable
as double,extraService: null == extraService ? _self.extraService : extraService // ignore: cast_nullable_to_non_nullable
as double,isActive: null == isActive ? _self.isActive : isActive // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc
mixin _$GarmentModelInput {

 String get name; String? get color; List<String> get parts; List<StagePrice> get stages; double get dtfPrice; double get extraService;
/// Create a copy of GarmentModelInput
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GarmentModelInputCopyWith<GarmentModelInput> get copyWith => _$GarmentModelInputCopyWithImpl<GarmentModelInput>(this as GarmentModelInput, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as GarmentModelInput;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GarmentModelInput&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.color, _this.color) || other.color == _this.color)&&const DeepCollectionEquality().equals(other.parts, _this.parts)&&const DeepCollectionEquality().equals(other.stages, _this.stages)&&(identical(other.dtfPrice, _this.dtfPrice) || other.dtfPrice == _this.dtfPrice)&&(identical(other.extraService, _this.extraService) || other.extraService == _this.extraService));
}


@override
int get hashCode {
  final _this = this as GarmentModelInput;
  return Object.hash(runtimeType,_this.name,_this.color,const DeepCollectionEquality().hash(_this.parts),const DeepCollectionEquality().hash(_this.stages),_this.dtfPrice,_this.extraService);
}

@override
String toString() {
  final _this = this as GarmentModelInput;
  return 'GarmentModelInput(name: ${_this.name}, color: ${_this.color}, parts: ${_this.parts}, stages: ${_this.stages}, dtfPrice: ${_this.dtfPrice}, extraService: ${_this.extraService})';
}


}

/// @nodoc
abstract mixin class $GarmentModelInputCopyWith<$Res>  {
  factory $GarmentModelInputCopyWith(GarmentModelInput value, $Res Function(GarmentModelInput) _then) = _$GarmentModelInputCopyWithImpl;
@useResult
$Res call({
 String name, String? color, List<String> parts, List<StagePrice> stages, double dtfPrice, double extraService
});




}
/// @nodoc
class _$GarmentModelInputCopyWithImpl<$Res>
    implements $GarmentModelInputCopyWith<$Res> {
  _$GarmentModelInputCopyWithImpl(this._self, this._then);

  final GarmentModelInput _self;
  final $Res Function(GarmentModelInput) _then;

/// Create a copy of GarmentModelInput
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? color = freezed,Object? parts = null,Object? stages = null,Object? dtfPrice = null,Object? extraService = null,}) {
  return _then(GarmentModelInput(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,color: freezed == color ? _self.color : color // ignore: cast_nullable_to_non_nullable
as String?,parts: null == parts ? _self.parts : parts // ignore: cast_nullable_to_non_nullable
as List<String>,stages: null == stages ? _self.stages : stages // ignore: cast_nullable_to_non_nullable
as List<StagePrice>,dtfPrice: null == dtfPrice ? _self.dtfPrice : dtfPrice // ignore: cast_nullable_to_non_nullable
as double,extraService: null == extraService ? _self.extraService : extraService // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [GarmentModelInput].
extension GarmentModelInputPatterns on GarmentModelInput {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GarmentModelInput value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GarmentModelInput() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GarmentModelInput value)  $default,){
final _that = this;
switch (_that) {
case _GarmentModelInput():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GarmentModelInput value)?  $default,){
final _that = this;
switch (_that) {
case _GarmentModelInput() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name,  String? color,  List<String> parts,  List<StagePrice> stages,  double dtfPrice,  double extraService)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GarmentModelInput() when $default != null:
return $default(_that.name,_that.color,_that.parts,_that.stages,_that.dtfPrice,_that.extraService);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name,  String? color,  List<String> parts,  List<StagePrice> stages,  double dtfPrice,  double extraService)  $default,) {final _that = this;
switch (_that) {
case _GarmentModelInput():
return $default(_that.name,_that.color,_that.parts,_that.stages,_that.dtfPrice,_that.extraService);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name,  String? color,  List<String> parts,  List<StagePrice> stages,  double dtfPrice,  double extraService)?  $default,) {final _that = this;
switch (_that) {
case _GarmentModelInput() when $default != null:
return $default(_that.name,_that.color,_that.parts,_that.stages,_that.dtfPrice,_that.extraService);case _:
  return null;

}
}

}

/// @nodoc


class _GarmentModelInput extends GarmentModelInput {
  const _GarmentModelInput({required this.name, required this.color, required  List<String> parts, required  List<StagePrice> stages, required this.dtfPrice, required this.extraService}): _parts = parts,_stages = stages,super._();
  

@override final  String name;
@override final  String? color;
 final  List<String> _parts;
@override List<String> get parts {
  if (_parts is EqualUnmodifiableListView) return _parts;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_parts);
}

 final  List<StagePrice> _stages;
@override List<StagePrice> get stages {
  if (_stages is EqualUnmodifiableListView) return _stages;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_stages);
}

@override final  double dtfPrice;
@override final  double extraService;

/// Create a copy of GarmentModelInput
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GarmentModelInputCopyWith<_GarmentModelInput> get copyWith => __$GarmentModelInputCopyWithImpl<_GarmentModelInput>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _GarmentModelInput&&(identical(other.name, name) || other.name == name)&&(identical(other.color, color) || other.color == color)&&const DeepCollectionEquality().equals(other.parts, _parts)&&const DeepCollectionEquality().equals(other.stages, _stages)&&(identical(other.dtfPrice, dtfPrice) || other.dtfPrice == dtfPrice)&&(identical(other.extraService, extraService) || other.extraService == extraService));
}


@override
int get hashCode {
    return Object.hash(runtimeType,name,color,const DeepCollectionEquality().hash(_parts),const DeepCollectionEquality().hash(_stages),dtfPrice,extraService);
}

@override
String toString() {
    return 'GarmentModelInput(name: $name, color: $color, parts: $parts, stages: $stages, dtfPrice: $dtfPrice, extraService: $extraService)';
}


}

/// @nodoc
abstract mixin class _$GarmentModelInputCopyWith<$Res> implements $GarmentModelInputCopyWith<$Res> {
  factory _$GarmentModelInputCopyWith(_GarmentModelInput value, $Res Function(_GarmentModelInput) _then) = __$GarmentModelInputCopyWithImpl;
@override @useResult
$Res call({
 String name, String? color, List<String> parts, List<StagePrice> stages, double dtfPrice, double extraService
});




}
/// @nodoc
class __$GarmentModelInputCopyWithImpl<$Res>
    implements _$GarmentModelInputCopyWith<$Res> {
  __$GarmentModelInputCopyWithImpl(this._self, this._then);

  final _GarmentModelInput _self;
  final $Res Function(_GarmentModelInput) _then;

/// Create a copy of GarmentModelInput
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? color = freezed,Object? parts = null,Object? stages = null,Object? dtfPrice = null,Object? extraService = null,}) {
  return _then(_GarmentModelInput(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,color: freezed == color ? _self.color : color // ignore: cast_nullable_to_non_nullable
as String?,parts: null == parts ? _self._parts : parts // ignore: cast_nullable_to_non_nullable
as List<String>,stages: null == stages ? _self._stages : stages // ignore: cast_nullable_to_non_nullable
as List<StagePrice>,dtfPrice: null == dtfPrice ? _self.dtfPrice : dtfPrice // ignore: cast_nullable_to_non_nullable
as double,extraService: null == extraService ? _self.extraService : extraService // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}

// dart format on
