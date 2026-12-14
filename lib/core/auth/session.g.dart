// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'session.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Me _$MeFromJson(Map<String, dynamic> json) => _Me(
  id: jInt(json['id']),
  fullName: jString(json['full_name']),
  role: jRole(json['role']),
  branchId: jIntN(json['filial_id']),
);

_Branch _$BranchFromJson(Map<String, dynamic> json) => _Branch(
  id: jInt(json['id']),
  name: jString(json['name']),
  isMain: json['is_main'] == null ? false : jBool(json['is_main']),
);
