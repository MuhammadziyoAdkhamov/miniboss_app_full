// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'production_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$BatchStage {

@JsonKey(fromJson: jStage) Stage get stage;/// Modelda o'chirilgan bosqich "o'tkazib yuboriladi".
@JsonKey(fromJson: jBoolTrue) bool get enabled;@JsonKey(fromJson: jInt) int get done;@JsonKey(fromJson: jInt) int get waiting;@JsonKey(name: 'brak', fromJson: jInt) int get defect;
/// Create a copy of BatchStage
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BatchStageCopyWith<BatchStage> get copyWith => _$BatchStageCopyWithImpl<BatchStage>(this as BatchStage, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as BatchStage;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BatchStage&&(identical(other.stage, _this.stage) || other.stage == _this.stage)&&(identical(other.enabled, _this.enabled) || other.enabled == _this.enabled)&&(identical(other.done, _this.done) || other.done == _this.done)&&(identical(other.waiting, _this.waiting) || other.waiting == _this.waiting)&&(identical(other.defect, _this.defect) || other.defect == _this.defect));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as BatchStage;
  return Object.hash(runtimeType,_this.stage,_this.enabled,_this.done,_this.waiting,_this.defect);
}

@override
String toString() {
  final _this = this as BatchStage;
  return 'BatchStage(stage: ${_this.stage}, enabled: ${_this.enabled}, done: ${_this.done}, waiting: ${_this.waiting}, defect: ${_this.defect})';
}


}

/// @nodoc
abstract mixin class $BatchStageCopyWith<$Res>  {
  factory $BatchStageCopyWith(BatchStage value, $Res Function(BatchStage) _then) = _$BatchStageCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: jStage) Stage stage,@JsonKey(fromJson: jBoolTrue) bool enabled,@JsonKey(fromJson: jInt) int done,@JsonKey(fromJson: jInt) int waiting,@JsonKey(name: 'brak', fromJson: jInt) int defect
});




}
/// @nodoc
class _$BatchStageCopyWithImpl<$Res>
    implements $BatchStageCopyWith<$Res> {
  _$BatchStageCopyWithImpl(this._self, this._then);

  final BatchStage _self;
  final $Res Function(BatchStage) _then;

/// Create a copy of BatchStage
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? stage = null,Object? enabled = null,Object? done = null,Object? waiting = null,Object? defect = null,}) {
  return _then(BatchStage(
stage: null == stage ? _self.stage : stage // ignore: cast_nullable_to_non_nullable
as Stage,enabled: null == enabled ? _self.enabled : enabled // ignore: cast_nullable_to_non_nullable
as bool,done: null == done ? _self.done : done // ignore: cast_nullable_to_non_nullable
as int,waiting: null == waiting ? _self.waiting : waiting // ignore: cast_nullable_to_non_nullable
as int,defect: null == defect ? _self.defect : defect // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [BatchStage].
extension BatchStagePatterns on BatchStage {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BatchStage value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BatchStage() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BatchStage value)  $default,){
final _that = this;
switch (_that) {
case _BatchStage():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BatchStage value)?  $default,){
final _that = this;
switch (_that) {
case _BatchStage() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: jStage)  Stage stage, @JsonKey(fromJson: jBoolTrue)  bool enabled, @JsonKey(fromJson: jInt)  int done, @JsonKey(fromJson: jInt)  int waiting, @JsonKey(name: 'brak', fromJson: jInt)  int defect)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BatchStage() when $default != null:
return $default(_that.stage,_that.enabled,_that.done,_that.waiting,_that.defect);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: jStage)  Stage stage, @JsonKey(fromJson: jBoolTrue)  bool enabled, @JsonKey(fromJson: jInt)  int done, @JsonKey(fromJson: jInt)  int waiting, @JsonKey(name: 'brak', fromJson: jInt)  int defect)  $default,) {final _that = this;
switch (_that) {
case _BatchStage():
return $default(_that.stage,_that.enabled,_that.done,_that.waiting,_that.defect);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: jStage)  Stage stage, @JsonKey(fromJson: jBoolTrue)  bool enabled, @JsonKey(fromJson: jInt)  int done, @JsonKey(fromJson: jInt)  int waiting, @JsonKey(name: 'brak', fromJson: jInt)  int defect)?  $default,) {final _that = this;
switch (_that) {
case _BatchStage() when $default != null:
return $default(_that.stage,_that.enabled,_that.done,_that.waiting,_that.defect);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable(createToJson: false)

class _BatchStage implements BatchStage {
  const _BatchStage({@JsonKey(fromJson: jStage) required this.stage, @JsonKey(fromJson: jBoolTrue) required this.enabled, @JsonKey(fromJson: jInt) required this.done, @JsonKey(fromJson: jInt) required this.waiting, @JsonKey(name: 'brak', fromJson: jInt) required this.defect});
  factory _BatchStage.fromJson(Map<String, dynamic> json) => _$BatchStageFromJson(json);

@override@JsonKey(fromJson: jStage) final  Stage stage;
/// Modelda o'chirilgan bosqich "o'tkazib yuboriladi".
@override@JsonKey(fromJson: jBoolTrue) final  bool enabled;
@override@JsonKey(fromJson: jInt) final  int done;
@override@JsonKey(fromJson: jInt) final  int waiting;
@override@JsonKey(name: 'brak', fromJson: jInt) final  int defect;

/// Create a copy of BatchStage
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BatchStageCopyWith<_BatchStage> get copyWith => __$BatchStageCopyWithImpl<_BatchStage>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BatchStage&&(identical(other.stage, stage) || other.stage == stage)&&(identical(other.enabled, enabled) || other.enabled == enabled)&&(identical(other.done, done) || other.done == done)&&(identical(other.waiting, waiting) || other.waiting == waiting)&&(identical(other.defect, defect) || other.defect == defect));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,stage,enabled,done,waiting,defect);
}

@override
String toString() {
    return 'BatchStage(stage: $stage, enabled: $enabled, done: $done, waiting: $waiting, defect: $defect)';
}


}

/// @nodoc
abstract mixin class _$BatchStageCopyWith<$Res> implements $BatchStageCopyWith<$Res> {
  factory _$BatchStageCopyWith(_BatchStage value, $Res Function(_BatchStage) _then) = __$BatchStageCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: jStage) Stage stage,@JsonKey(fromJson: jBoolTrue) bool enabled,@JsonKey(fromJson: jInt) int done,@JsonKey(fromJson: jInt) int waiting,@JsonKey(name: 'brak', fromJson: jInt) int defect
});




}
/// @nodoc
class __$BatchStageCopyWithImpl<$Res>
    implements _$BatchStageCopyWith<$Res> {
  __$BatchStageCopyWithImpl(this._self, this._then);

  final _BatchStage _self;
  final $Res Function(_BatchStage) _then;

/// Create a copy of BatchStage
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? stage = null,Object? enabled = null,Object? done = null,Object? waiting = null,Object? defect = null,}) {
  return _then(_BatchStage(
stage: null == stage ? _self.stage : stage // ignore: cast_nullable_to_non_nullable
as Stage,enabled: null == enabled ? _self.enabled : enabled // ignore: cast_nullable_to_non_nullable
as bool,done: null == done ? _self.done : done // ignore: cast_nullable_to_non_nullable
as int,waiting: null == waiting ? _self.waiting : waiting // ignore: cast_nullable_to_non_nullable
as int,defect: null == defect ? _self.defect : defect // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
mixin _$BatchLot {

 int get materialId; String get title; double get kg;
/// Create a copy of BatchLot
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BatchLotCopyWith<BatchLot> get copyWith => _$BatchLotCopyWithImpl<BatchLot>(this as BatchLot, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as BatchLot;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BatchLot&&(identical(other.materialId, _this.materialId) || other.materialId == _this.materialId)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.kg, _this.kg) || other.kg == _this.kg));
}


@override
int get hashCode {
  final _this = this as BatchLot;
  return Object.hash(runtimeType,_this.materialId,_this.title,_this.kg);
}

@override
String toString() {
  final _this = this as BatchLot;
  return 'BatchLot(materialId: ${_this.materialId}, title: ${_this.title}, kg: ${_this.kg})';
}


}

/// @nodoc
abstract mixin class $BatchLotCopyWith<$Res>  {
  factory $BatchLotCopyWith(BatchLot value, $Res Function(BatchLot) _then) = _$BatchLotCopyWithImpl;
@useResult
$Res call({
 int materialId, String title, double kg
});




}
/// @nodoc
class _$BatchLotCopyWithImpl<$Res>
    implements $BatchLotCopyWith<$Res> {
  _$BatchLotCopyWithImpl(this._self, this._then);

  final BatchLot _self;
  final $Res Function(BatchLot) _then;

/// Create a copy of BatchLot
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? materialId = null,Object? title = null,Object? kg = null,}) {
  return _then(BatchLot(
materialId: null == materialId ? _self.materialId : materialId // ignore: cast_nullable_to_non_nullable
as int,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,kg: null == kg ? _self.kg : kg // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [BatchLot].
extension BatchLotPatterns on BatchLot {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BatchLot value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BatchLot() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BatchLot value)  $default,){
final _that = this;
switch (_that) {
case _BatchLot():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BatchLot value)?  $default,){
final _that = this;
switch (_that) {
case _BatchLot() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int materialId,  String title,  double kg)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BatchLot() when $default != null:
return $default(_that.materialId,_that.title,_that.kg);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int materialId,  String title,  double kg)  $default,) {final _that = this;
switch (_that) {
case _BatchLot():
return $default(_that.materialId,_that.title,_that.kg);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int materialId,  String title,  double kg)?  $default,) {final _that = this;
switch (_that) {
case _BatchLot() when $default != null:
return $default(_that.materialId,_that.title,_that.kg);case _:
  return null;

}
}

}

/// @nodoc


class _BatchLot implements BatchLot {
  const _BatchLot({required this.materialId, required this.title, required this.kg});
  

@override final  int materialId;
@override final  String title;
@override final  double kg;

/// Create a copy of BatchLot
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BatchLotCopyWith<_BatchLot> get copyWith => __$BatchLotCopyWithImpl<_BatchLot>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BatchLot&&(identical(other.materialId, materialId) || other.materialId == materialId)&&(identical(other.title, title) || other.title == title)&&(identical(other.kg, kg) || other.kg == kg));
}


@override
int get hashCode {
    return Object.hash(runtimeType,materialId,title,kg);
}

@override
String toString() {
    return 'BatchLot(materialId: $materialId, title: $title, kg: $kg)';
}


}

/// @nodoc
abstract mixin class _$BatchLotCopyWith<$Res> implements $BatchLotCopyWith<$Res> {
  factory _$BatchLotCopyWith(_BatchLot value, $Res Function(_BatchLot) _then) = __$BatchLotCopyWithImpl;
@override @useResult
$Res call({
 int materialId, String title, double kg
});




}
/// @nodoc
class __$BatchLotCopyWithImpl<$Res>
    implements _$BatchLotCopyWith<$Res> {
  __$BatchLotCopyWithImpl(this._self, this._then);

  final _BatchLot _self;
  final $Res Function(_BatchLot) _then;

/// Create a copy of BatchLot
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? materialId = null,Object? title = null,Object? kg = null,}) {
  return _then(_BatchLot(
materialId: null == materialId ? _self.materialId : materialId // ignore: cast_nullable_to_non_nullable
as int,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,kg: null == kg ? _self.kg : kg // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}


/// @nodoc
mixin _$StageCost {

@JsonKey(fromJson: jStage) Stage get stage;@JsonKey(fromJson: jInt) int get qty;@JsonKey(name: 'amount_uzs', fromJson: jDouble) double get amount;/// 1 dona uchun o'rtacha haq.
@JsonKey(name: 'unit_uzs', fromJson: jDouble) double get unit;
/// Create a copy of StageCost
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StageCostCopyWith<StageCost> get copyWith => _$StageCostCopyWithImpl<StageCost>(this as StageCost, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as StageCost;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StageCost&&(identical(other.stage, _this.stage) || other.stage == _this.stage)&&(identical(other.qty, _this.qty) || other.qty == _this.qty)&&(identical(other.amount, _this.amount) || other.amount == _this.amount)&&(identical(other.unit, _this.unit) || other.unit == _this.unit));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as StageCost;
  return Object.hash(runtimeType,_this.stage,_this.qty,_this.amount,_this.unit);
}

@override
String toString() {
  final _this = this as StageCost;
  return 'StageCost(stage: ${_this.stage}, qty: ${_this.qty}, amount: ${_this.amount}, unit: ${_this.unit})';
}


}

/// @nodoc
abstract mixin class $StageCostCopyWith<$Res>  {
  factory $StageCostCopyWith(StageCost value, $Res Function(StageCost) _then) = _$StageCostCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: jStage) Stage stage,@JsonKey(fromJson: jInt) int qty,@JsonKey(name: 'amount_uzs', fromJson: jDouble) double amount,@JsonKey(name: 'unit_uzs', fromJson: jDouble) double unit
});




}
/// @nodoc
class _$StageCostCopyWithImpl<$Res>
    implements $StageCostCopyWith<$Res> {
  _$StageCostCopyWithImpl(this._self, this._then);

  final StageCost _self;
  final $Res Function(StageCost) _then;

/// Create a copy of StageCost
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? stage = null,Object? qty = null,Object? amount = null,Object? unit = null,}) {
  return _then(StageCost(
stage: null == stage ? _self.stage : stage // ignore: cast_nullable_to_non_nullable
as Stage,qty: null == qty ? _self.qty : qty // ignore: cast_nullable_to_non_nullable
as int,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as double,unit: null == unit ? _self.unit : unit // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [StageCost].
extension StageCostPatterns on StageCost {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StageCost value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StageCost() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StageCost value)  $default,){
final _that = this;
switch (_that) {
case _StageCost():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StageCost value)?  $default,){
final _that = this;
switch (_that) {
case _StageCost() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: jStage)  Stage stage, @JsonKey(fromJson: jInt)  int qty, @JsonKey(name: 'amount_uzs', fromJson: jDouble)  double amount, @JsonKey(name: 'unit_uzs', fromJson: jDouble)  double unit)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StageCost() when $default != null:
return $default(_that.stage,_that.qty,_that.amount,_that.unit);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: jStage)  Stage stage, @JsonKey(fromJson: jInt)  int qty, @JsonKey(name: 'amount_uzs', fromJson: jDouble)  double amount, @JsonKey(name: 'unit_uzs', fromJson: jDouble)  double unit)  $default,) {final _that = this;
switch (_that) {
case _StageCost():
return $default(_that.stage,_that.qty,_that.amount,_that.unit);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: jStage)  Stage stage, @JsonKey(fromJson: jInt)  int qty, @JsonKey(name: 'amount_uzs', fromJson: jDouble)  double amount, @JsonKey(name: 'unit_uzs', fromJson: jDouble)  double unit)?  $default,) {final _that = this;
switch (_that) {
case _StageCost() when $default != null:
return $default(_that.stage,_that.qty,_that.amount,_that.unit);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable(createToJson: false)

class _StageCost implements StageCost {
  const _StageCost({@JsonKey(fromJson: jStage) required this.stage, @JsonKey(fromJson: jInt) required this.qty, @JsonKey(name: 'amount_uzs', fromJson: jDouble) required this.amount, @JsonKey(name: 'unit_uzs', fromJson: jDouble) required this.unit});
  factory _StageCost.fromJson(Map<String, dynamic> json) => _$StageCostFromJson(json);

@override@JsonKey(fromJson: jStage) final  Stage stage;
@override@JsonKey(fromJson: jInt) final  int qty;
@override@JsonKey(name: 'amount_uzs', fromJson: jDouble) final  double amount;
/// 1 dona uchun o'rtacha haq.
@override@JsonKey(name: 'unit_uzs', fromJson: jDouble) final  double unit;

/// Create a copy of StageCost
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StageCostCopyWith<_StageCost> get copyWith => __$StageCostCopyWithImpl<_StageCost>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StageCost&&(identical(other.stage, stage) || other.stage == stage)&&(identical(other.qty, qty) || other.qty == qty)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.unit, unit) || other.unit == unit));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,stage,qty,amount,unit);
}

@override
String toString() {
    return 'StageCost(stage: $stage, qty: $qty, amount: $amount, unit: $unit)';
}


}

/// @nodoc
abstract mixin class _$StageCostCopyWith<$Res> implements $StageCostCopyWith<$Res> {
  factory _$StageCostCopyWith(_StageCost value, $Res Function(_StageCost) _then) = __$StageCostCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: jStage) Stage stage,@JsonKey(fromJson: jInt) int qty,@JsonKey(name: 'amount_uzs', fromJson: jDouble) double amount,@JsonKey(name: 'unit_uzs', fromJson: jDouble) double unit
});




}
/// @nodoc
class __$StageCostCopyWithImpl<$Res>
    implements _$StageCostCopyWith<$Res> {
  __$StageCostCopyWithImpl(this._self, this._then);

  final _StageCost _self;
  final $Res Function(_StageCost) _then;

/// Create a copy of StageCost
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? stage = null,Object? qty = null,Object? amount = null,Object? unit = null,}) {
  return _then(_StageCost(
stage: null == stage ? _self.stage : stage // ignore: cast_nullable_to_non_nullable
as Stage,qty: null == qty ? _self.qty : qty // ignore: cast_nullable_to_non_nullable
as int,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as double,unit: null == unit ? _self.unit : unit // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}


/// @nodoc
mixin _$BatchCost {

/// Partiyaga ketgan mato puli.
@JsonKey(name: 'material_uzs', fromJson: jDouble) double get materialTotal;@JsonKey(name: 'cut_qty', fromJson: jInt) int get cutQty;@JsonKey(name: 'material_unit_uzs', fromJson: jDouble) double get materialUnit;@JsonKey(fromJson: _readStageCosts) List<StageCost> get stages;@JsonKey(name: 'wages_unit_uzs', fromJson: jDouble) double get wagesUnit;/// Matodan tayyor mahsulotgacha 1 dona.
@JsonKey(name: 'production_unit_uzs', fromJson: jDouble) double get productionUnit;/// Boshliq qo'shgan xarajat (svet, suv...) 1 dona uchun.
@JsonKey(name: 'overhead_unit_uzs', fromJson: jDouble) double get overheadUnit;@JsonKey(name: 'unit_cost_uzs', fromJson: jDouble) double get unitCost;@JsonKey(name: 'produced_qty', fromJson: jInt) int get producedQty;@JsonKey(name: 'sold_qty', fromJson: jInt) int get soldQty;@JsonKey(name: 'available_qty', fromJson: jInt) int get availableQty;
/// Create a copy of BatchCost
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BatchCostCopyWith<BatchCost> get copyWith => _$BatchCostCopyWithImpl<BatchCost>(this as BatchCost, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as BatchCost;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BatchCost&&(identical(other.materialTotal, _this.materialTotal) || other.materialTotal == _this.materialTotal)&&(identical(other.cutQty, _this.cutQty) || other.cutQty == _this.cutQty)&&(identical(other.materialUnit, _this.materialUnit) || other.materialUnit == _this.materialUnit)&&const DeepCollectionEquality().equals(other.stages, _this.stages)&&(identical(other.wagesUnit, _this.wagesUnit) || other.wagesUnit == _this.wagesUnit)&&(identical(other.productionUnit, _this.productionUnit) || other.productionUnit == _this.productionUnit)&&(identical(other.overheadUnit, _this.overheadUnit) || other.overheadUnit == _this.overheadUnit)&&(identical(other.unitCost, _this.unitCost) || other.unitCost == _this.unitCost)&&(identical(other.producedQty, _this.producedQty) || other.producedQty == _this.producedQty)&&(identical(other.soldQty, _this.soldQty) || other.soldQty == _this.soldQty)&&(identical(other.availableQty, _this.availableQty) || other.availableQty == _this.availableQty));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as BatchCost;
  return Object.hash(runtimeType,_this.materialTotal,_this.cutQty,_this.materialUnit,const DeepCollectionEquality().hash(_this.stages),_this.wagesUnit,_this.productionUnit,_this.overheadUnit,_this.unitCost,_this.producedQty,_this.soldQty,_this.availableQty);
}

@override
String toString() {
  final _this = this as BatchCost;
  return 'BatchCost(materialTotal: ${_this.materialTotal}, cutQty: ${_this.cutQty}, materialUnit: ${_this.materialUnit}, stages: ${_this.stages}, wagesUnit: ${_this.wagesUnit}, productionUnit: ${_this.productionUnit}, overheadUnit: ${_this.overheadUnit}, unitCost: ${_this.unitCost}, producedQty: ${_this.producedQty}, soldQty: ${_this.soldQty}, availableQty: ${_this.availableQty})';
}


}

/// @nodoc
abstract mixin class $BatchCostCopyWith<$Res>  {
  factory $BatchCostCopyWith(BatchCost value, $Res Function(BatchCost) _then) = _$BatchCostCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'material_uzs', fromJson: jDouble) double materialTotal,@JsonKey(name: 'cut_qty', fromJson: jInt) int cutQty,@JsonKey(name: 'material_unit_uzs', fromJson: jDouble) double materialUnit,@JsonKey(fromJson: _readStageCosts) List<StageCost> stages,@JsonKey(name: 'wages_unit_uzs', fromJson: jDouble) double wagesUnit,@JsonKey(name: 'production_unit_uzs', fromJson: jDouble) double productionUnit,@JsonKey(name: 'overhead_unit_uzs', fromJson: jDouble) double overheadUnit,@JsonKey(name: 'unit_cost_uzs', fromJson: jDouble) double unitCost,@JsonKey(name: 'produced_qty', fromJson: jInt) int producedQty,@JsonKey(name: 'sold_qty', fromJson: jInt) int soldQty,@JsonKey(name: 'available_qty', fromJson: jInt) int availableQty
});




}
/// @nodoc
class _$BatchCostCopyWithImpl<$Res>
    implements $BatchCostCopyWith<$Res> {
  _$BatchCostCopyWithImpl(this._self, this._then);

  final BatchCost _self;
  final $Res Function(BatchCost) _then;

/// Create a copy of BatchCost
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? materialTotal = null,Object? cutQty = null,Object? materialUnit = null,Object? stages = null,Object? wagesUnit = null,Object? productionUnit = null,Object? overheadUnit = null,Object? unitCost = null,Object? producedQty = null,Object? soldQty = null,Object? availableQty = null,}) {
  return _then(BatchCost(
materialTotal: null == materialTotal ? _self.materialTotal : materialTotal // ignore: cast_nullable_to_non_nullable
as double,cutQty: null == cutQty ? _self.cutQty : cutQty // ignore: cast_nullable_to_non_nullable
as int,materialUnit: null == materialUnit ? _self.materialUnit : materialUnit // ignore: cast_nullable_to_non_nullable
as double,stages: null == stages ? _self.stages : stages // ignore: cast_nullable_to_non_nullable
as List<StageCost>,wagesUnit: null == wagesUnit ? _self.wagesUnit : wagesUnit // ignore: cast_nullable_to_non_nullable
as double,productionUnit: null == productionUnit ? _self.productionUnit : productionUnit // ignore: cast_nullable_to_non_nullable
as double,overheadUnit: null == overheadUnit ? _self.overheadUnit : overheadUnit // ignore: cast_nullable_to_non_nullable
as double,unitCost: null == unitCost ? _self.unitCost : unitCost // ignore: cast_nullable_to_non_nullable
as double,producedQty: null == producedQty ? _self.producedQty : producedQty // ignore: cast_nullable_to_non_nullable
as int,soldQty: null == soldQty ? _self.soldQty : soldQty // ignore: cast_nullable_to_non_nullable
as int,availableQty: null == availableQty ? _self.availableQty : availableQty // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [BatchCost].
extension BatchCostPatterns on BatchCost {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BatchCost value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BatchCost() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BatchCost value)  $default,){
final _that = this;
switch (_that) {
case _BatchCost():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BatchCost value)?  $default,){
final _that = this;
switch (_that) {
case _BatchCost() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'material_uzs', fromJson: jDouble)  double materialTotal, @JsonKey(name: 'cut_qty', fromJson: jInt)  int cutQty, @JsonKey(name: 'material_unit_uzs', fromJson: jDouble)  double materialUnit, @JsonKey(fromJson: _readStageCosts)  List<StageCost> stages, @JsonKey(name: 'wages_unit_uzs', fromJson: jDouble)  double wagesUnit, @JsonKey(name: 'production_unit_uzs', fromJson: jDouble)  double productionUnit, @JsonKey(name: 'overhead_unit_uzs', fromJson: jDouble)  double overheadUnit, @JsonKey(name: 'unit_cost_uzs', fromJson: jDouble)  double unitCost, @JsonKey(name: 'produced_qty', fromJson: jInt)  int producedQty, @JsonKey(name: 'sold_qty', fromJson: jInt)  int soldQty, @JsonKey(name: 'available_qty', fromJson: jInt)  int availableQty)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BatchCost() when $default != null:
return $default(_that.materialTotal,_that.cutQty,_that.materialUnit,_that.stages,_that.wagesUnit,_that.productionUnit,_that.overheadUnit,_that.unitCost,_that.producedQty,_that.soldQty,_that.availableQty);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'material_uzs', fromJson: jDouble)  double materialTotal, @JsonKey(name: 'cut_qty', fromJson: jInt)  int cutQty, @JsonKey(name: 'material_unit_uzs', fromJson: jDouble)  double materialUnit, @JsonKey(fromJson: _readStageCosts)  List<StageCost> stages, @JsonKey(name: 'wages_unit_uzs', fromJson: jDouble)  double wagesUnit, @JsonKey(name: 'production_unit_uzs', fromJson: jDouble)  double productionUnit, @JsonKey(name: 'overhead_unit_uzs', fromJson: jDouble)  double overheadUnit, @JsonKey(name: 'unit_cost_uzs', fromJson: jDouble)  double unitCost, @JsonKey(name: 'produced_qty', fromJson: jInt)  int producedQty, @JsonKey(name: 'sold_qty', fromJson: jInt)  int soldQty, @JsonKey(name: 'available_qty', fromJson: jInt)  int availableQty)  $default,) {final _that = this;
switch (_that) {
case _BatchCost():
return $default(_that.materialTotal,_that.cutQty,_that.materialUnit,_that.stages,_that.wagesUnit,_that.productionUnit,_that.overheadUnit,_that.unitCost,_that.producedQty,_that.soldQty,_that.availableQty);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'material_uzs', fromJson: jDouble)  double materialTotal, @JsonKey(name: 'cut_qty', fromJson: jInt)  int cutQty, @JsonKey(name: 'material_unit_uzs', fromJson: jDouble)  double materialUnit, @JsonKey(fromJson: _readStageCosts)  List<StageCost> stages, @JsonKey(name: 'wages_unit_uzs', fromJson: jDouble)  double wagesUnit, @JsonKey(name: 'production_unit_uzs', fromJson: jDouble)  double productionUnit, @JsonKey(name: 'overhead_unit_uzs', fromJson: jDouble)  double overheadUnit, @JsonKey(name: 'unit_cost_uzs', fromJson: jDouble)  double unitCost, @JsonKey(name: 'produced_qty', fromJson: jInt)  int producedQty, @JsonKey(name: 'sold_qty', fromJson: jInt)  int soldQty, @JsonKey(name: 'available_qty', fromJson: jInt)  int availableQty)?  $default,) {final _that = this;
switch (_that) {
case _BatchCost() when $default != null:
return $default(_that.materialTotal,_that.cutQty,_that.materialUnit,_that.stages,_that.wagesUnit,_that.productionUnit,_that.overheadUnit,_that.unitCost,_that.producedQty,_that.soldQty,_that.availableQty);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable(createToJson: false)

class _BatchCost implements BatchCost {
  const _BatchCost({@JsonKey(name: 'material_uzs', fromJson: jDouble) required this.materialTotal, @JsonKey(name: 'cut_qty', fromJson: jInt) required this.cutQty, @JsonKey(name: 'material_unit_uzs', fromJson: jDouble) required this.materialUnit, @JsonKey(fromJson: _readStageCosts) required  List<StageCost> stages, @JsonKey(name: 'wages_unit_uzs', fromJson: jDouble) required this.wagesUnit, @JsonKey(name: 'production_unit_uzs', fromJson: jDouble) required this.productionUnit, @JsonKey(name: 'overhead_unit_uzs', fromJson: jDouble) required this.overheadUnit, @JsonKey(name: 'unit_cost_uzs', fromJson: jDouble) required this.unitCost, @JsonKey(name: 'produced_qty', fromJson: jInt) required this.producedQty, @JsonKey(name: 'sold_qty', fromJson: jInt) required this.soldQty, @JsonKey(name: 'available_qty', fromJson: jInt) required this.availableQty}): _stages = stages;
  factory _BatchCost.fromJson(Map<String, dynamic> json) => _$BatchCostFromJson(json);

/// Partiyaga ketgan mato puli.
@override@JsonKey(name: 'material_uzs', fromJson: jDouble) final  double materialTotal;
@override@JsonKey(name: 'cut_qty', fromJson: jInt) final  int cutQty;
@override@JsonKey(name: 'material_unit_uzs', fromJson: jDouble) final  double materialUnit;
 final  List<StageCost> _stages;
@override@JsonKey(fromJson: _readStageCosts) List<StageCost> get stages {
  if (_stages is EqualUnmodifiableListView) return _stages;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_stages);
}

@override@JsonKey(name: 'wages_unit_uzs', fromJson: jDouble) final  double wagesUnit;
/// Matodan tayyor mahsulotgacha 1 dona.
@override@JsonKey(name: 'production_unit_uzs', fromJson: jDouble) final  double productionUnit;
/// Boshliq qo'shgan xarajat (svet, suv...) 1 dona uchun.
@override@JsonKey(name: 'overhead_unit_uzs', fromJson: jDouble) final  double overheadUnit;
@override@JsonKey(name: 'unit_cost_uzs', fromJson: jDouble) final  double unitCost;
@override@JsonKey(name: 'produced_qty', fromJson: jInt) final  int producedQty;
@override@JsonKey(name: 'sold_qty', fromJson: jInt) final  int soldQty;
@override@JsonKey(name: 'available_qty', fromJson: jInt) final  int availableQty;

/// Create a copy of BatchCost
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BatchCostCopyWith<_BatchCost> get copyWith => __$BatchCostCopyWithImpl<_BatchCost>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BatchCost&&(identical(other.materialTotal, materialTotal) || other.materialTotal == materialTotal)&&(identical(other.cutQty, cutQty) || other.cutQty == cutQty)&&(identical(other.materialUnit, materialUnit) || other.materialUnit == materialUnit)&&const DeepCollectionEquality().equals(other.stages, _stages)&&(identical(other.wagesUnit, wagesUnit) || other.wagesUnit == wagesUnit)&&(identical(other.productionUnit, productionUnit) || other.productionUnit == productionUnit)&&(identical(other.overheadUnit, overheadUnit) || other.overheadUnit == overheadUnit)&&(identical(other.unitCost, unitCost) || other.unitCost == unitCost)&&(identical(other.producedQty, producedQty) || other.producedQty == producedQty)&&(identical(other.soldQty, soldQty) || other.soldQty == soldQty)&&(identical(other.availableQty, availableQty) || other.availableQty == availableQty));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,materialTotal,cutQty,materialUnit,const DeepCollectionEquality().hash(_stages),wagesUnit,productionUnit,overheadUnit,unitCost,producedQty,soldQty,availableQty);
}

@override
String toString() {
    return 'BatchCost(materialTotal: $materialTotal, cutQty: $cutQty, materialUnit: $materialUnit, stages: $stages, wagesUnit: $wagesUnit, productionUnit: $productionUnit, overheadUnit: $overheadUnit, unitCost: $unitCost, producedQty: $producedQty, soldQty: $soldQty, availableQty: $availableQty)';
}


}

/// @nodoc
abstract mixin class _$BatchCostCopyWith<$Res> implements $BatchCostCopyWith<$Res> {
  factory _$BatchCostCopyWith(_BatchCost value, $Res Function(_BatchCost) _then) = __$BatchCostCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'material_uzs', fromJson: jDouble) double materialTotal,@JsonKey(name: 'cut_qty', fromJson: jInt) int cutQty,@JsonKey(name: 'material_unit_uzs', fromJson: jDouble) double materialUnit,@JsonKey(fromJson: _readStageCosts) List<StageCost> stages,@JsonKey(name: 'wages_unit_uzs', fromJson: jDouble) double wagesUnit,@JsonKey(name: 'production_unit_uzs', fromJson: jDouble) double productionUnit,@JsonKey(name: 'overhead_unit_uzs', fromJson: jDouble) double overheadUnit,@JsonKey(name: 'unit_cost_uzs', fromJson: jDouble) double unitCost,@JsonKey(name: 'produced_qty', fromJson: jInt) int producedQty,@JsonKey(name: 'sold_qty', fromJson: jInt) int soldQty,@JsonKey(name: 'available_qty', fromJson: jInt) int availableQty
});




}
/// @nodoc
class __$BatchCostCopyWithImpl<$Res>
    implements _$BatchCostCopyWith<$Res> {
  __$BatchCostCopyWithImpl(this._self, this._then);

  final _BatchCost _self;
  final $Res Function(_BatchCost) _then;

/// Create a copy of BatchCost
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? materialTotal = null,Object? cutQty = null,Object? materialUnit = null,Object? stages = null,Object? wagesUnit = null,Object? productionUnit = null,Object? overheadUnit = null,Object? unitCost = null,Object? producedQty = null,Object? soldQty = null,Object? availableQty = null,}) {
  return _then(_BatchCost(
materialTotal: null == materialTotal ? _self.materialTotal : materialTotal // ignore: cast_nullable_to_non_nullable
as double,cutQty: null == cutQty ? _self.cutQty : cutQty // ignore: cast_nullable_to_non_nullable
as int,materialUnit: null == materialUnit ? _self.materialUnit : materialUnit // ignore: cast_nullable_to_non_nullable
as double,stages: null == stages ? _self._stages : stages // ignore: cast_nullable_to_non_nullable
as List<StageCost>,wagesUnit: null == wagesUnit ? _self.wagesUnit : wagesUnit // ignore: cast_nullable_to_non_nullable
as double,productionUnit: null == productionUnit ? _self.productionUnit : productionUnit // ignore: cast_nullable_to_non_nullable
as double,overheadUnit: null == overheadUnit ? _self.overheadUnit : overheadUnit // ignore: cast_nullable_to_non_nullable
as double,unitCost: null == unitCost ? _self.unitCost : unitCost // ignore: cast_nullable_to_non_nullable
as double,producedQty: null == producedQty ? _self.producedQty : producedQty // ignore: cast_nullable_to_non_nullable
as int,soldQty: null == soldQty ? _self.soldQty : soldQty // ignore: cast_nullable_to_non_nullable
as int,availableQty: null == availableQty ? _self.availableQty : availableQty // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
mixin _$BatchCostRow {

 int get batchId; String get code; String? get modelName; int? get branchId; BatchCost get cost;
/// Create a copy of BatchCostRow
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BatchCostRowCopyWith<BatchCostRow> get copyWith => _$BatchCostRowCopyWithImpl<BatchCostRow>(this as BatchCostRow, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as BatchCostRow;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BatchCostRow&&(identical(other.batchId, _this.batchId) || other.batchId == _this.batchId)&&(identical(other.code, _this.code) || other.code == _this.code)&&(identical(other.modelName, _this.modelName) || other.modelName == _this.modelName)&&(identical(other.branchId, _this.branchId) || other.branchId == _this.branchId)&&(identical(other.cost, _this.cost) || other.cost == _this.cost));
}


@override
int get hashCode {
  final _this = this as BatchCostRow;
  return Object.hash(runtimeType,_this.batchId,_this.code,_this.modelName,_this.branchId,_this.cost);
}

@override
String toString() {
  final _this = this as BatchCostRow;
  return 'BatchCostRow(batchId: ${_this.batchId}, code: ${_this.code}, modelName: ${_this.modelName}, branchId: ${_this.branchId}, cost: ${_this.cost})';
}


}

/// @nodoc
abstract mixin class $BatchCostRowCopyWith<$Res>  {
  factory $BatchCostRowCopyWith(BatchCostRow value, $Res Function(BatchCostRow) _then) = _$BatchCostRowCopyWithImpl;
@useResult
$Res call({
 int batchId, String code, String? modelName, int? branchId, BatchCost cost
});


$BatchCostCopyWith<$Res> get cost;

}
/// @nodoc
class _$BatchCostRowCopyWithImpl<$Res>
    implements $BatchCostRowCopyWith<$Res> {
  _$BatchCostRowCopyWithImpl(this._self, this._then);

  final BatchCostRow _self;
  final $Res Function(BatchCostRow) _then;

/// Create a copy of BatchCostRow
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? batchId = null,Object? code = null,Object? modelName = freezed,Object? branchId = freezed,Object? cost = null,}) {
  return _then(BatchCostRow(
batchId: null == batchId ? _self.batchId : batchId // ignore: cast_nullable_to_non_nullable
as int,code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,modelName: freezed == modelName ? _self.modelName : modelName // ignore: cast_nullable_to_non_nullable
as String?,branchId: freezed == branchId ? _self.branchId : branchId // ignore: cast_nullable_to_non_nullable
as int?,cost: null == cost ? _self.cost : cost // ignore: cast_nullable_to_non_nullable
as BatchCost,
  ));
}
/// Create a copy of BatchCostRow
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BatchCostCopyWith<$Res> get cost {
  
  return $BatchCostCopyWith<$Res>(_self.cost, (value) {
    return _then(_self.copyWith(cost: value));
  });
}
}


/// Adds pattern-matching-related methods to [BatchCostRow].
extension BatchCostRowPatterns on BatchCostRow {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BatchCostRow value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BatchCostRow() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BatchCostRow value)  $default,){
final _that = this;
switch (_that) {
case _BatchCostRow():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BatchCostRow value)?  $default,){
final _that = this;
switch (_that) {
case _BatchCostRow() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int batchId,  String code,  String? modelName,  int? branchId,  BatchCost cost)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BatchCostRow() when $default != null:
return $default(_that.batchId,_that.code,_that.modelName,_that.branchId,_that.cost);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int batchId,  String code,  String? modelName,  int? branchId,  BatchCost cost)  $default,) {final _that = this;
switch (_that) {
case _BatchCostRow():
return $default(_that.batchId,_that.code,_that.modelName,_that.branchId,_that.cost);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int batchId,  String code,  String? modelName,  int? branchId,  BatchCost cost)?  $default,) {final _that = this;
switch (_that) {
case _BatchCostRow() when $default != null:
return $default(_that.batchId,_that.code,_that.modelName,_that.branchId,_that.cost);case _:
  return null;

}
}

}

/// @nodoc


class _BatchCostRow implements BatchCostRow {
  const _BatchCostRow({required this.batchId, required this.code, required this.modelName, required this.branchId, required this.cost});
  

@override final  int batchId;
@override final  String code;
@override final  String? modelName;
@override final  int? branchId;
@override final  BatchCost cost;

/// Create a copy of BatchCostRow
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BatchCostRowCopyWith<_BatchCostRow> get copyWith => __$BatchCostRowCopyWithImpl<_BatchCostRow>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BatchCostRow&&(identical(other.batchId, batchId) || other.batchId == batchId)&&(identical(other.code, code) || other.code == code)&&(identical(other.modelName, modelName) || other.modelName == modelName)&&(identical(other.branchId, branchId) || other.branchId == branchId)&&(identical(other.cost, cost) || other.cost == cost));
}


@override
int get hashCode {
    return Object.hash(runtimeType,batchId,code,modelName,branchId,cost);
}

@override
String toString() {
    return 'BatchCostRow(batchId: $batchId, code: $code, modelName: $modelName, branchId: $branchId, cost: $cost)';
}


}

/// @nodoc
abstract mixin class _$BatchCostRowCopyWith<$Res> implements $BatchCostRowCopyWith<$Res> {
  factory _$BatchCostRowCopyWith(_BatchCostRow value, $Res Function(_BatchCostRow) _then) = __$BatchCostRowCopyWithImpl;
@override @useResult
$Res call({
 int batchId, String code, String? modelName, int? branchId, BatchCost cost
});


@override $BatchCostCopyWith<$Res> get cost;

}
/// @nodoc
class __$BatchCostRowCopyWithImpl<$Res>
    implements _$BatchCostRowCopyWith<$Res> {
  __$BatchCostRowCopyWithImpl(this._self, this._then);

  final _BatchCostRow _self;
  final $Res Function(_BatchCostRow) _then;

/// Create a copy of BatchCostRow
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? batchId = null,Object? code = null,Object? modelName = freezed,Object? branchId = freezed,Object? cost = null,}) {
  return _then(_BatchCostRow(
batchId: null == batchId ? _self.batchId : batchId // ignore: cast_nullable_to_non_nullable
as int,code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,modelName: freezed == modelName ? _self.modelName : modelName // ignore: cast_nullable_to_non_nullable
as String?,branchId: freezed == branchId ? _self.branchId : branchId // ignore: cast_nullable_to_non_nullable
as int?,cost: null == cost ? _self.cost : cost // ignore: cast_nullable_to_non_nullable
as BatchCost,
  ));
}

/// Create a copy of BatchCostRow
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BatchCostCopyWith<$Res> get cost {
  
  return $BatchCostCopyWith<$Res>(_self.cost, (value) {
    return _then(_self.copyWith(cost: value));
  });
}
}

/// @nodoc
mixin _$Batch {

 int get id; String get code; int get branchId; int? get modelId; String? get modelName; String? get modelImage; int get cutQty; BatchStatus get status; DateTime get createdAt; String? get note; List<BatchLot> get lots;/// 8 ta bosqich (o'chirilganlari `enabled: false`). Ro'yxatda kelmaydi —
/// faqat partiya sahifasida (`hasDetails`).
 List<BatchStage> get stages;/// Bosqich yozuvlari va braklar (yangisi tepada).
 List<StageRecord> get records; bool get hasDetails;/// Tannarx — faqat boshliqqa va faqat partiya sahifasida.
 BatchCost? get cost;
/// Create a copy of Batch
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BatchCopyWith<Batch> get copyWith => _$BatchCopyWithImpl<Batch>(this as Batch, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as Batch;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Batch&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.code, _this.code) || other.code == _this.code)&&(identical(other.branchId, _this.branchId) || other.branchId == _this.branchId)&&(identical(other.modelId, _this.modelId) || other.modelId == _this.modelId)&&(identical(other.modelName, _this.modelName) || other.modelName == _this.modelName)&&(identical(other.modelImage, _this.modelImage) || other.modelImage == _this.modelImage)&&(identical(other.cutQty, _this.cutQty) || other.cutQty == _this.cutQty)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.note, _this.note) || other.note == _this.note)&&const DeepCollectionEquality().equals(other.lots, _this.lots)&&const DeepCollectionEquality().equals(other.stages, _this.stages)&&const DeepCollectionEquality().equals(other.records, _this.records)&&(identical(other.hasDetails, _this.hasDetails) || other.hasDetails == _this.hasDetails)&&(identical(other.cost, _this.cost) || other.cost == _this.cost));
}


@override
int get hashCode {
  final _this = this as Batch;
  return Object.hash(runtimeType,_this.id,_this.code,_this.branchId,_this.modelId,_this.modelName,_this.modelImage,_this.cutQty,_this.status,_this.createdAt,_this.note,const DeepCollectionEquality().hash(_this.lots),const DeepCollectionEquality().hash(_this.stages),const DeepCollectionEquality().hash(_this.records),_this.hasDetails,_this.cost);
}

@override
String toString() {
  final _this = this as Batch;
  return 'Batch(id: ${_this.id}, code: ${_this.code}, branchId: ${_this.branchId}, modelId: ${_this.modelId}, modelName: ${_this.modelName}, modelImage: ${_this.modelImage}, cutQty: ${_this.cutQty}, status: ${_this.status}, createdAt: ${_this.createdAt}, note: ${_this.note}, lots: ${_this.lots}, stages: ${_this.stages}, records: ${_this.records}, hasDetails: ${_this.hasDetails}, cost: ${_this.cost})';
}


}

/// @nodoc
abstract mixin class $BatchCopyWith<$Res>  {
  factory $BatchCopyWith(Batch value, $Res Function(Batch) _then) = _$BatchCopyWithImpl;
@useResult
$Res call({
 int id, String code, int branchId, int? modelId, String? modelName, String? modelImage, int cutQty, BatchStatus status, DateTime createdAt, String? note, List<BatchLot> lots, List<BatchStage> stages, List<StageRecord> records, bool hasDetails, BatchCost? cost
});


$BatchCostCopyWith<$Res>? get cost;

}
/// @nodoc
class _$BatchCopyWithImpl<$Res>
    implements $BatchCopyWith<$Res> {
  _$BatchCopyWithImpl(this._self, this._then);

  final Batch _self;
  final $Res Function(Batch) _then;

/// Create a copy of Batch
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? code = null,Object? branchId = null,Object? modelId = freezed,Object? modelName = freezed,Object? modelImage = freezed,Object? cutQty = null,Object? status = null,Object? createdAt = null,Object? note = freezed,Object? lots = null,Object? stages = null,Object? records = null,Object? hasDetails = null,Object? cost = freezed,}) {
  return _then(Batch(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,branchId: null == branchId ? _self.branchId : branchId // ignore: cast_nullable_to_non_nullable
as int,modelId: freezed == modelId ? _self.modelId : modelId // ignore: cast_nullable_to_non_nullable
as int?,modelName: freezed == modelName ? _self.modelName : modelName // ignore: cast_nullable_to_non_nullable
as String?,modelImage: freezed == modelImage ? _self.modelImage : modelImage // ignore: cast_nullable_to_non_nullable
as String?,cutQty: null == cutQty ? _self.cutQty : cutQty // ignore: cast_nullable_to_non_nullable
as int,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as BatchStatus,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,lots: null == lots ? _self.lots : lots // ignore: cast_nullable_to_non_nullable
as List<BatchLot>,stages: null == stages ? _self.stages : stages // ignore: cast_nullable_to_non_nullable
as List<BatchStage>,records: null == records ? _self.records : records // ignore: cast_nullable_to_non_nullable
as List<StageRecord>,hasDetails: null == hasDetails ? _self.hasDetails : hasDetails // ignore: cast_nullable_to_non_nullable
as bool,cost: freezed == cost ? _self.cost : cost // ignore: cast_nullable_to_non_nullable
as BatchCost?,
  ));
}
/// Create a copy of Batch
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BatchCostCopyWith<$Res>? get cost {
    if (_self.cost == null) {
    return null;
  }

  return $BatchCostCopyWith<$Res>(_self.cost!, (value) {
    return _then(_self.copyWith(cost: value));
  });
}
}


/// Adds pattern-matching-related methods to [Batch].
extension BatchPatterns on Batch {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Batch value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Batch() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Batch value)  $default,){
final _that = this;
switch (_that) {
case _Batch():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Batch value)?  $default,){
final _that = this;
switch (_that) {
case _Batch() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String code,  int branchId,  int? modelId,  String? modelName,  String? modelImage,  int cutQty,  BatchStatus status,  DateTime createdAt,  String? note,  List<BatchLot> lots,  List<BatchStage> stages,  List<StageRecord> records,  bool hasDetails,  BatchCost? cost)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Batch() when $default != null:
return $default(_that.id,_that.code,_that.branchId,_that.modelId,_that.modelName,_that.modelImage,_that.cutQty,_that.status,_that.createdAt,_that.note,_that.lots,_that.stages,_that.records,_that.hasDetails,_that.cost);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String code,  int branchId,  int? modelId,  String? modelName,  String? modelImage,  int cutQty,  BatchStatus status,  DateTime createdAt,  String? note,  List<BatchLot> lots,  List<BatchStage> stages,  List<StageRecord> records,  bool hasDetails,  BatchCost? cost)  $default,) {final _that = this;
switch (_that) {
case _Batch():
return $default(_that.id,_that.code,_that.branchId,_that.modelId,_that.modelName,_that.modelImage,_that.cutQty,_that.status,_that.createdAt,_that.note,_that.lots,_that.stages,_that.records,_that.hasDetails,_that.cost);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String code,  int branchId,  int? modelId,  String? modelName,  String? modelImage,  int cutQty,  BatchStatus status,  DateTime createdAt,  String? note,  List<BatchLot> lots,  List<BatchStage> stages,  List<StageRecord> records,  bool hasDetails,  BatchCost? cost)?  $default,) {final _that = this;
switch (_that) {
case _Batch() when $default != null:
return $default(_that.id,_that.code,_that.branchId,_that.modelId,_that.modelName,_that.modelImage,_that.cutQty,_that.status,_that.createdAt,_that.note,_that.lots,_that.stages,_that.records,_that.hasDetails,_that.cost);case _:
  return null;

}
}

}

/// @nodoc


class _Batch extends Batch {
  const _Batch({required this.id, required this.code, required this.branchId, required this.modelId, required this.modelName, required this.modelImage, required this.cutQty, required this.status, required this.createdAt, required this.note, required  List<BatchLot> lots, required  List<BatchStage> stages,  List<StageRecord> records = const <StageRecord>[], this.hasDetails = false, this.cost}): _lots = lots,_stages = stages,_records = records,super._();
  

@override final  int id;
@override final  String code;
@override final  int branchId;
@override final  int? modelId;
@override final  String? modelName;
@override final  String? modelImage;
@override final  int cutQty;
@override final  BatchStatus status;
@override final  DateTime createdAt;
@override final  String? note;
 final  List<BatchLot> _lots;
@override List<BatchLot> get lots {
  if (_lots is EqualUnmodifiableListView) return _lots;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_lots);
}

/// 8 ta bosqich (o'chirilganlari `enabled: false`). Ro'yxatda kelmaydi —
/// faqat partiya sahifasida (`hasDetails`).
 final  List<BatchStage> _stages;
/// 8 ta bosqich (o'chirilganlari `enabled: false`). Ro'yxatda kelmaydi —
/// faqat partiya sahifasida (`hasDetails`).
@override List<BatchStage> get stages {
  if (_stages is EqualUnmodifiableListView) return _stages;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_stages);
}

/// Bosqich yozuvlari va braklar (yangisi tepada).
 final  List<StageRecord> _records;
/// Bosqich yozuvlari va braklar (yangisi tepada).
@override@JsonKey() List<StageRecord> get records {
  if (_records is EqualUnmodifiableListView) return _records;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_records);
}

@override@JsonKey() final  bool hasDetails;
/// Tannarx — faqat boshliqqa va faqat partiya sahifasida.
@override final  BatchCost? cost;

/// Create a copy of Batch
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BatchCopyWith<_Batch> get copyWith => __$BatchCopyWithImpl<_Batch>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Batch&&(identical(other.id, id) || other.id == id)&&(identical(other.code, code) || other.code == code)&&(identical(other.branchId, branchId) || other.branchId == branchId)&&(identical(other.modelId, modelId) || other.modelId == modelId)&&(identical(other.modelName, modelName) || other.modelName == modelName)&&(identical(other.modelImage, modelImage) || other.modelImage == modelImage)&&(identical(other.cutQty, cutQty) || other.cutQty == cutQty)&&(identical(other.status, status) || other.status == status)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.note, note) || other.note == note)&&const DeepCollectionEquality().equals(other.lots, _lots)&&const DeepCollectionEquality().equals(other.stages, _stages)&&const DeepCollectionEquality().equals(other.records, _records)&&(identical(other.hasDetails, hasDetails) || other.hasDetails == hasDetails)&&(identical(other.cost, cost) || other.cost == cost));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,code,branchId,modelId,modelName,modelImage,cutQty,status,createdAt,note,const DeepCollectionEquality().hash(_lots),const DeepCollectionEquality().hash(_stages),const DeepCollectionEquality().hash(_records),hasDetails,cost);
}

@override
String toString() {
    return 'Batch(id: $id, code: $code, branchId: $branchId, modelId: $modelId, modelName: $modelName, modelImage: $modelImage, cutQty: $cutQty, status: $status, createdAt: $createdAt, note: $note, lots: $lots, stages: $stages, records: $records, hasDetails: $hasDetails, cost: $cost)';
}


}

/// @nodoc
abstract mixin class _$BatchCopyWith<$Res> implements $BatchCopyWith<$Res> {
  factory _$BatchCopyWith(_Batch value, $Res Function(_Batch) _then) = __$BatchCopyWithImpl;
@override @useResult
$Res call({
 int id, String code, int branchId, int? modelId, String? modelName, String? modelImage, int cutQty, BatchStatus status, DateTime createdAt, String? note, List<BatchLot> lots, List<BatchStage> stages, List<StageRecord> records, bool hasDetails, BatchCost? cost
});


@override $BatchCostCopyWith<$Res>? get cost;

}
/// @nodoc
class __$BatchCopyWithImpl<$Res>
    implements _$BatchCopyWith<$Res> {
  __$BatchCopyWithImpl(this._self, this._then);

  final _Batch _self;
  final $Res Function(_Batch) _then;

/// Create a copy of Batch
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? code = null,Object? branchId = null,Object? modelId = freezed,Object? modelName = freezed,Object? modelImage = freezed,Object? cutQty = null,Object? status = null,Object? createdAt = null,Object? note = freezed,Object? lots = null,Object? stages = null,Object? records = null,Object? hasDetails = null,Object? cost = freezed,}) {
  return _then(_Batch(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,branchId: null == branchId ? _self.branchId : branchId // ignore: cast_nullable_to_non_nullable
as int,modelId: freezed == modelId ? _self.modelId : modelId // ignore: cast_nullable_to_non_nullable
as int?,modelName: freezed == modelName ? _self.modelName : modelName // ignore: cast_nullable_to_non_nullable
as String?,modelImage: freezed == modelImage ? _self.modelImage : modelImage // ignore: cast_nullable_to_non_nullable
as String?,cutQty: null == cutQty ? _self.cutQty : cutQty // ignore: cast_nullable_to_non_nullable
as int,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as BatchStatus,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,lots: null == lots ? _self._lots : lots // ignore: cast_nullable_to_non_nullable
as List<BatchLot>,stages: null == stages ? _self._stages : stages // ignore: cast_nullable_to_non_nullable
as List<BatchStage>,records: null == records ? _self._records : records // ignore: cast_nullable_to_non_nullable
as List<StageRecord>,hasDetails: null == hasDetails ? _self.hasDetails : hasDetails // ignore: cast_nullable_to_non_nullable
as bool,cost: freezed == cost ? _self.cost : cost // ignore: cast_nullable_to_non_nullable
as BatchCost?,
  ));
}

/// Create a copy of Batch
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BatchCostCopyWith<$Res>? get cost {
    if (_self.cost == null) {
    return null;
  }

  return $BatchCostCopyWith<$Res>(_self.cost!, (value) {
    return _then(_self.copyWith(cost: value));
  });
}
}

/// @nodoc
mixin _$StageRecord {

 int get id; Stage get stage; bool get isDefect; int? get workerId; String? get workerName; int get qty; double get rate; double get amount; DateTime get date; String? get note;
/// Create a copy of StageRecord
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StageRecordCopyWith<StageRecord> get copyWith => _$StageRecordCopyWithImpl<StageRecord>(this as StageRecord, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as StageRecord;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StageRecord&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.stage, _this.stage) || other.stage == _this.stage)&&(identical(other.isDefect, _this.isDefect) || other.isDefect == _this.isDefect)&&(identical(other.workerId, _this.workerId) || other.workerId == _this.workerId)&&(identical(other.workerName, _this.workerName) || other.workerName == _this.workerName)&&(identical(other.qty, _this.qty) || other.qty == _this.qty)&&(identical(other.rate, _this.rate) || other.rate == _this.rate)&&(identical(other.amount, _this.amount) || other.amount == _this.amount)&&(identical(other.date, _this.date) || other.date == _this.date)&&(identical(other.note, _this.note) || other.note == _this.note));
}


@override
int get hashCode {
  final _this = this as StageRecord;
  return Object.hash(runtimeType,_this.id,_this.stage,_this.isDefect,_this.workerId,_this.workerName,_this.qty,_this.rate,_this.amount,_this.date,_this.note);
}

@override
String toString() {
  final _this = this as StageRecord;
  return 'StageRecord(id: ${_this.id}, stage: ${_this.stage}, isDefect: ${_this.isDefect}, workerId: ${_this.workerId}, workerName: ${_this.workerName}, qty: ${_this.qty}, rate: ${_this.rate}, amount: ${_this.amount}, date: ${_this.date}, note: ${_this.note})';
}


}

/// @nodoc
abstract mixin class $StageRecordCopyWith<$Res>  {
  factory $StageRecordCopyWith(StageRecord value, $Res Function(StageRecord) _then) = _$StageRecordCopyWithImpl;
@useResult
$Res call({
 int id, Stage stage, bool isDefect, int? workerId, String? workerName, int qty, double rate, double amount, DateTime date, String? note
});




}
/// @nodoc
class _$StageRecordCopyWithImpl<$Res>
    implements $StageRecordCopyWith<$Res> {
  _$StageRecordCopyWithImpl(this._self, this._then);

  final StageRecord _self;
  final $Res Function(StageRecord) _then;

/// Create a copy of StageRecord
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? stage = null,Object? isDefect = null,Object? workerId = freezed,Object? workerName = freezed,Object? qty = null,Object? rate = null,Object? amount = null,Object? date = null,Object? note = freezed,}) {
  return _then(StageRecord(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,stage: null == stage ? _self.stage : stage // ignore: cast_nullable_to_non_nullable
as Stage,isDefect: null == isDefect ? _self.isDefect : isDefect // ignore: cast_nullable_to_non_nullable
as bool,workerId: freezed == workerId ? _self.workerId : workerId // ignore: cast_nullable_to_non_nullable
as int?,workerName: freezed == workerName ? _self.workerName : workerName // ignore: cast_nullable_to_non_nullable
as String?,qty: null == qty ? _self.qty : qty // ignore: cast_nullable_to_non_nullable
as int,rate: null == rate ? _self.rate : rate // ignore: cast_nullable_to_non_nullable
as double,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as double,date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [StageRecord].
extension StageRecordPatterns on StageRecord {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StageRecord value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StageRecord() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StageRecord value)  $default,){
final _that = this;
switch (_that) {
case _StageRecord():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StageRecord value)?  $default,){
final _that = this;
switch (_that) {
case _StageRecord() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  Stage stage,  bool isDefect,  int? workerId,  String? workerName,  int qty,  double rate,  double amount,  DateTime date,  String? note)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StageRecord() when $default != null:
return $default(_that.id,_that.stage,_that.isDefect,_that.workerId,_that.workerName,_that.qty,_that.rate,_that.amount,_that.date,_that.note);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  Stage stage,  bool isDefect,  int? workerId,  String? workerName,  int qty,  double rate,  double amount,  DateTime date,  String? note)  $default,) {final _that = this;
switch (_that) {
case _StageRecord():
return $default(_that.id,_that.stage,_that.isDefect,_that.workerId,_that.workerName,_that.qty,_that.rate,_that.amount,_that.date,_that.note);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  Stage stage,  bool isDefect,  int? workerId,  String? workerName,  int qty,  double rate,  double amount,  DateTime date,  String? note)?  $default,) {final _that = this;
switch (_that) {
case _StageRecord() when $default != null:
return $default(_that.id,_that.stage,_that.isDefect,_that.workerId,_that.workerName,_that.qty,_that.rate,_that.amount,_that.date,_that.note);case _:
  return null;

}
}

}

/// @nodoc


class _StageRecord implements StageRecord {
  const _StageRecord({required this.id, required this.stage, required this.isDefect, required this.workerId, required this.workerName, required this.qty, required this.rate, required this.amount, required this.date, required this.note});
  

@override final  int id;
@override final  Stage stage;
@override final  bool isDefect;
@override final  int? workerId;
@override final  String? workerName;
@override final  int qty;
@override final  double rate;
@override final  double amount;
@override final  DateTime date;
@override final  String? note;

/// Create a copy of StageRecord
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StageRecordCopyWith<_StageRecord> get copyWith => __$StageRecordCopyWithImpl<_StageRecord>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StageRecord&&(identical(other.id, id) || other.id == id)&&(identical(other.stage, stage) || other.stage == stage)&&(identical(other.isDefect, isDefect) || other.isDefect == isDefect)&&(identical(other.workerId, workerId) || other.workerId == workerId)&&(identical(other.workerName, workerName) || other.workerName == workerName)&&(identical(other.qty, qty) || other.qty == qty)&&(identical(other.rate, rate) || other.rate == rate)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.date, date) || other.date == date)&&(identical(other.note, note) || other.note == note));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,stage,isDefect,workerId,workerName,qty,rate,amount,date,note);
}

@override
String toString() {
    return 'StageRecord(id: $id, stage: $stage, isDefect: $isDefect, workerId: $workerId, workerName: $workerName, qty: $qty, rate: $rate, amount: $amount, date: $date, note: $note)';
}


}

/// @nodoc
abstract mixin class _$StageRecordCopyWith<$Res> implements $StageRecordCopyWith<$Res> {
  factory _$StageRecordCopyWith(_StageRecord value, $Res Function(_StageRecord) _then) = __$StageRecordCopyWithImpl;
@override @useResult
$Res call({
 int id, Stage stage, bool isDefect, int? workerId, String? workerName, int qty, double rate, double amount, DateTime date, String? note
});




}
/// @nodoc
class __$StageRecordCopyWithImpl<$Res>
    implements _$StageRecordCopyWith<$Res> {
  __$StageRecordCopyWithImpl(this._self, this._then);

  final _StageRecord _self;
  final $Res Function(_StageRecord) _then;

/// Create a copy of StageRecord
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? stage = null,Object? isDefect = null,Object? workerId = freezed,Object? workerName = freezed,Object? qty = null,Object? rate = null,Object? amount = null,Object? date = null,Object? note = freezed,}) {
  return _then(_StageRecord(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,stage: null == stage ? _self.stage : stage // ignore: cast_nullable_to_non_nullable
as Stage,isDefect: null == isDefect ? _self.isDefect : isDefect // ignore: cast_nullable_to_non_nullable
as bool,workerId: freezed == workerId ? _self.workerId : workerId // ignore: cast_nullable_to_non_nullable
as int?,workerName: freezed == workerName ? _self.workerName : workerName // ignore: cast_nullable_to_non_nullable
as String?,qty: null == qty ? _self.qty : qty // ignore: cast_nullable_to_non_nullable
as int,rate: null == rate ? _self.rate : rate // ignore: cast_nullable_to_non_nullable
as double,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as double,date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc
mixin _$WorkLine {

 int get workerId; int get qty;
/// Create a copy of WorkLine
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WorkLineCopyWith<WorkLine> get copyWith => _$WorkLineCopyWithImpl<WorkLine>(this as WorkLine, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as WorkLine;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WorkLine&&(identical(other.workerId, _this.workerId) || other.workerId == _this.workerId)&&(identical(other.qty, _this.qty) || other.qty == _this.qty));
}


@override
int get hashCode {
  final _this = this as WorkLine;
  return Object.hash(runtimeType,_this.workerId,_this.qty);
}

@override
String toString() {
  final _this = this as WorkLine;
  return 'WorkLine(workerId: ${_this.workerId}, qty: ${_this.qty})';
}


}

/// @nodoc
abstract mixin class $WorkLineCopyWith<$Res>  {
  factory $WorkLineCopyWith(WorkLine value, $Res Function(WorkLine) _then) = _$WorkLineCopyWithImpl;
@useResult
$Res call({
 int workerId, int qty
});




}
/// @nodoc
class _$WorkLineCopyWithImpl<$Res>
    implements $WorkLineCopyWith<$Res> {
  _$WorkLineCopyWithImpl(this._self, this._then);

  final WorkLine _self;
  final $Res Function(WorkLine) _then;

/// Create a copy of WorkLine
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? workerId = null,Object? qty = null,}) {
  return _then(WorkLine(
workerId: null == workerId ? _self.workerId : workerId // ignore: cast_nullable_to_non_nullable
as int,qty: null == qty ? _self.qty : qty // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [WorkLine].
extension WorkLinePatterns on WorkLine {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WorkLine value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WorkLine() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WorkLine value)  $default,){
final _that = this;
switch (_that) {
case _WorkLine():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WorkLine value)?  $default,){
final _that = this;
switch (_that) {
case _WorkLine() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int workerId,  int qty)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WorkLine() when $default != null:
return $default(_that.workerId,_that.qty);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int workerId,  int qty)  $default,) {final _that = this;
switch (_that) {
case _WorkLine():
return $default(_that.workerId,_that.qty);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int workerId,  int qty)?  $default,) {final _that = this;
switch (_that) {
case _WorkLine() when $default != null:
return $default(_that.workerId,_that.qty);case _:
  return null;

}
}

}

/// @nodoc


class _WorkLine extends WorkLine {
  const _WorkLine({required this.workerId, required this.qty}): super._();
  

@override final  int workerId;
@override final  int qty;

/// Create a copy of WorkLine
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WorkLineCopyWith<_WorkLine> get copyWith => __$WorkLineCopyWithImpl<_WorkLine>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WorkLine&&(identical(other.workerId, workerId) || other.workerId == workerId)&&(identical(other.qty, qty) || other.qty == qty));
}


@override
int get hashCode {
    return Object.hash(runtimeType,workerId,qty);
}

@override
String toString() {
    return 'WorkLine(workerId: $workerId, qty: $qty)';
}


}

/// @nodoc
abstract mixin class _$WorkLineCopyWith<$Res> implements $WorkLineCopyWith<$Res> {
  factory _$WorkLineCopyWith(_WorkLine value, $Res Function(_WorkLine) _then) = __$WorkLineCopyWithImpl;
@override @useResult
$Res call({
 int workerId, int qty
});




}
/// @nodoc
class __$WorkLineCopyWithImpl<$Res>
    implements _$WorkLineCopyWith<$Res> {
  __$WorkLineCopyWithImpl(this._self, this._then);

  final _WorkLine _self;
  final $Res Function(_WorkLine) _then;

/// Create a copy of WorkLine
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? workerId = null,Object? qty = null,}) {
  return _then(_WorkLine(
workerId: null == workerId ? _self.workerId : workerId // ignore: cast_nullable_to_non_nullable
as int,qty: null == qty ? _self.qty : qty // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
mixin _$LotInput {

 int get materialId; double get kg;
/// Create a copy of LotInput
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LotInputCopyWith<LotInput> get copyWith => _$LotInputCopyWithImpl<LotInput>(this as LotInput, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as LotInput;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LotInput&&(identical(other.materialId, _this.materialId) || other.materialId == _this.materialId)&&(identical(other.kg, _this.kg) || other.kg == _this.kg));
}


@override
int get hashCode {
  final _this = this as LotInput;
  return Object.hash(runtimeType,_this.materialId,_this.kg);
}

@override
String toString() {
  final _this = this as LotInput;
  return 'LotInput(materialId: ${_this.materialId}, kg: ${_this.kg})';
}


}

/// @nodoc
abstract mixin class $LotInputCopyWith<$Res>  {
  factory $LotInputCopyWith(LotInput value, $Res Function(LotInput) _then) = _$LotInputCopyWithImpl;
@useResult
$Res call({
 int materialId, double kg
});




}
/// @nodoc
class _$LotInputCopyWithImpl<$Res>
    implements $LotInputCopyWith<$Res> {
  _$LotInputCopyWithImpl(this._self, this._then);

  final LotInput _self;
  final $Res Function(LotInput) _then;

/// Create a copy of LotInput
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? materialId = null,Object? kg = null,}) {
  return _then(LotInput(
materialId: null == materialId ? _self.materialId : materialId // ignore: cast_nullable_to_non_nullable
as int,kg: null == kg ? _self.kg : kg // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [LotInput].
extension LotInputPatterns on LotInput {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LotInput value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LotInput() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LotInput value)  $default,){
final _that = this;
switch (_that) {
case _LotInput():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LotInput value)?  $default,){
final _that = this;
switch (_that) {
case _LotInput() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int materialId,  double kg)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LotInput() when $default != null:
return $default(_that.materialId,_that.kg);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int materialId,  double kg)  $default,) {final _that = this;
switch (_that) {
case _LotInput():
return $default(_that.materialId,_that.kg);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int materialId,  double kg)?  $default,) {final _that = this;
switch (_that) {
case _LotInput() when $default != null:
return $default(_that.materialId,_that.kg);case _:
  return null;

}
}

}

/// @nodoc


class _LotInput extends LotInput {
  const _LotInput({required this.materialId, required this.kg}): super._();
  

@override final  int materialId;
@override final  double kg;

/// Create a copy of LotInput
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LotInputCopyWith<_LotInput> get copyWith => __$LotInputCopyWithImpl<_LotInput>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LotInput&&(identical(other.materialId, materialId) || other.materialId == materialId)&&(identical(other.kg, kg) || other.kg == kg));
}


@override
int get hashCode {
    return Object.hash(runtimeType,materialId,kg);
}

@override
String toString() {
    return 'LotInput(materialId: $materialId, kg: $kg)';
}


}

/// @nodoc
abstract mixin class _$LotInputCopyWith<$Res> implements $LotInputCopyWith<$Res> {
  factory _$LotInputCopyWith(_LotInput value, $Res Function(_LotInput) _then) = __$LotInputCopyWithImpl;
@override @useResult
$Res call({
 int materialId, double kg
});




}
/// @nodoc
class __$LotInputCopyWithImpl<$Res>
    implements _$LotInputCopyWith<$Res> {
  __$LotInputCopyWithImpl(this._self, this._then);

  final _LotInput _self;
  final $Res Function(_LotInput) _then;

/// Create a copy of LotInput
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? materialId = null,Object? kg = null,}) {
  return _then(_LotInput(
materialId: null == materialId ? _self.materialId : materialId // ignore: cast_nullable_to_non_nullable
as int,kg: null == kg ? _self.kg : kg // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}

// dart format on
