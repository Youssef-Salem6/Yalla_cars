// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'merchant_branch_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

StaffMemberModel _$StaffMemberModelFromJson(Map<String, dynamic> json) =>
    StaffMemberModel(
      id: json['id'] as String,
      name: json['name'] as String,
      phone: json['phone'] as String,
      role: json['role'] as String,
      branchId: json['branch_id'] as String,
    );

Map<String, dynamic> _$StaffMemberModelToJson(StaffMemberModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'phone': instance.phone,
      'role': instance.role,
      'branch_id': instance.branchId,
    };

MerchantBranchModel _$MerchantBranchModelFromJson(Map<String, dynamic> json) =>
    MerchantBranchModel(
      id: json['id'] as String,
      name: json['name'] as String,
      governorate: json['governorate'] as String,
      address: json['address'] as String,
      isActive: json['is_active'] as bool? ?? true,
      staff:
          (json['staff'] as List<dynamic>?)
              ?.map((e) => StaffMemberModel.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
    );

Map<String, dynamic> _$MerchantBranchModelToJson(
  MerchantBranchModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'governorate': instance.governorate,
  'address': instance.address,
  'is_active': instance.isActive,
  'staff': instance.staff,
};
