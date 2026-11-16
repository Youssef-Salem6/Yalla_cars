import 'package:json_annotation/json_annotation.dart';
import '../../domain/entities/merchant_branch_entity.dart';

part 'merchant_branch_model.g.dart';

@JsonSerializable()
class StaffMemberModel {
  final String id;
  final String name;
  final String phone;
  final String role;
  @JsonKey(name: 'branch_id')
  final String branchId;

  const StaffMemberModel({
    required this.id,
    required this.name,
    required this.phone,
    required this.role,
    required this.branchId,
  });

  factory StaffMemberModel.fromJson(Map<String, dynamic> json) =>
      _$StaffMemberModelFromJson(json);

  Map<String, dynamic> toJson() => _$StaffMemberModelToJson(this);

  StaffMemberEntity toEntity() {
    final parsedRole = switch (role) {
      'owner' => StaffRole.owner,
      'branch_manager' => StaffRole.branchManager,
      'technician' => StaffRole.technician,
      _ => StaffRole.salesAgent,
    };

    return StaffMemberEntity(
      id: id,
      name: name,
      phone: phone,
      role: parsedRole,
      branchId: branchId,
    );
  }
}

@JsonSerializable()
class MerchantBranchModel {
  final String id;
  final String name;
  final String governorate;
  final String address;
  @JsonKey(name: 'is_active')
  final bool isActive;
  final List<StaffMemberModel> staff;

  const MerchantBranchModel({
    required this.id,
    required this.name,
    required this.governorate,
    required this.address,
    this.isActive = true,
    this.staff = const [],
  });

  factory MerchantBranchModel.fromJson(Map<String, dynamic> json) =>
      _$MerchantBranchModelFromJson(json);

  Map<String, dynamic> toJson() => _$MerchantBranchModelToJson(this);

  MerchantBranchEntity toEntity() => MerchantBranchEntity(
        id: id,
        name: name,
        governorate: governorate,
        address: address,
        isActive: isActive,
        staff: staff.map((e) => e.toEntity()).toList(),
      );
}

