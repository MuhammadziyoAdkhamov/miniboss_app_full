import 'package:freezed_annotation/freezed_annotation.dart';

import '../../core/domain/enums.dart';
import '../../core/network/json.dart';
import '../../core/network/json_keys.dart';

part 'admin_models.freezed.dart';
part 'admin_models.g.dart';

/// Backend `is_active` yuboradi, ilova "bloklangan" deb saqlaydi.
bool _blocked(Object? v) => !asBool(v, fallback: true);

/// Ilovaga kiradigan foydalanuvchi.
@Freezed(toJson: false)
abstract class AppUser with _$AppUser {
  const factory AppUser({
    @JsonKey(fromJson: jInt) required int id,
    @JsonKey(name: 'full_name', fromJson: jString) required String fullName,

    /// Telefon raqami — kirish logini.
    @JsonKey(fromJson: jString) required String phone,
    @JsonKey(fromJson: jRole) required Role role,
    @JsonKey(name: 'filial_id', fromJson: jIntN) required int? branchId,
    @JsonKey(name: 'is_active', fromJson: _blocked) required bool isBlocked,
  }) = _AppUser;

  factory AppUser.fromJson(Map<String, dynamic> json) =>
      _$AppUserFromJson(json);
}

@Freezed(fromJson: false, toJson: false)
abstract class AppUserInput with _$AppUserInput {
  const AppUserInput._();

  const factory AppUserInput({
    required String fullName,
    required String phone,

    /// Faqat yaratishda. Tahrirlashda parol "Parolni tiklash" orqali.
    required String? password,
    required Role role,
    required int? branchId,
  }) = _AppUserInput;

  Map<String, Object?> toJson() => {
        'full_name': fullName,
        'phone': phone,
        if (password != null && password!.isNotEmpty) 'password': password,
        'role': role.wire,
        'filial_id': branchId,
      };
}

/// Faoliyat lentasidagi yozuv.
@Freezed(toJson: false)
abstract class ActivityEntry with _$ActivityEntry {
  const ActivityEntry._();

  const factory ActivityEntry({
    @JsonKey(fromJson: jInt) required int id,
    @JsonKey(name: 'user_name', fromJson: jStringDash) required String userName,
    @JsonKey(fromJson: jRole) required Role role,
    @JsonKey(name: 'filial_id', fromJson: jIntN) required int? branchId,
    @JsonKey(name: 'text', fromJson: jString) required String action,
    @JsonKey(name: 'at', fromJson: jDate) required DateTime createdAt,

    /// Tahrirlangan yozuvda oldingi va yangi qiymatlar.
    @JsonKey(fromJson: jMap) required Map<String, dynamic> before,
    @JsonKey(fromJson: jMap) required Map<String, dynamic> after,
  }) = _ActivityEntry;

  factory ActivityEntry.fromJson(Map<String, dynamic> json) =>
      _$ActivityEntryFromJson(json);

  bool get isEdit => before.isNotEmpty || after.isNotEmpty;
}
