// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'admin_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AppUser _$AppUserFromJson(Map<String, dynamic> json) => _AppUser(
  id: jInt(json['id']),
  fullName: jString(json['full_name']),
  phone: jString(json['phone']),
  role: jRole(json['role']),
  branchId: jIntN(json['filial_id']),
  isBlocked: _blocked(json['is_active']),
);

_ActivityEntry _$ActivityEntryFromJson(Map<String, dynamic> json) =>
    _ActivityEntry(
      id: jInt(json['id']),
      userName: jStringDash(json['user_name']),
      role: jRole(json['role']),
      branchId: jIntN(json['filial_id']),
      action: jString(json['text']),
      createdAt: jDate(json['at']),
      before: jMap(json['before']),
      after: jMap(json['after']),
    );
