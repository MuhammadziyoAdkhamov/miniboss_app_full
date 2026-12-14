import 'package:freezed_annotation/freezed_annotation.dart';

import '../domain/enums.dart';
import '../network/json_keys.dart';

part 'session.freezed.dart';
part 'session.g.dart';

/// `GET /me` javobi: kim kirgan, roli va filiali.
@Freezed(toJson: false)
abstract class Me with _$Me {
  const factory Me({
    @JsonKey(fromJson: jInt) required int id,
    @JsonKey(name: 'full_name', fromJson: jString) required String fullName,
    @JsonKey(fromJson: jRole) required Role role,

    /// Bog'langan filial. Boshliq va sotuvchida `null`.
    @JsonKey(name: 'filial_id', fromJson: jIntN) int? branchId,
  }) = _Me;

  factory Me.fromJson(Map<String, dynamic> json) => _$MeFromJson(json);
}

/// Filial. 1-filial asosiy.
@Freezed(toJson: false)
abstract class Branch with _$Branch {
  const factory Branch({
    @JsonKey(fromJson: jInt) required int id,
    @JsonKey(fromJson: jString) required String name,
    @JsonKey(name: 'is_main', fromJson: jBool) @Default(false) bool isMain,
  }) = _Branch;

  factory Branch.fromJson(Map<String, dynamic> json) => _$BranchFromJson(json);

  static const mainId = 1;
}
