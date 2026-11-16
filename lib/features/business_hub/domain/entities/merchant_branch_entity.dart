import 'package:equatable/equatable.dart';

enum StaffRole { owner, branchManager, technician, salesAgent }

class StaffMemberEntity extends Equatable {
  final String id;
  final String name;
  final String phone;
  final StaffRole role;
  final String branchId;

  const StaffMemberEntity({
    required this.id,
    required this.name,
    required this.phone,
    required this.role,
    required this.branchId,
  });

  @override
  List<Object?> get props => [id, name, phone, role, branchId];
}

class MerchantBranchEntity extends Equatable {
  final String id;
  final String name;
  final String governorate;
  final String address;
  final bool isActive;
  final List<StaffMemberEntity> staff;

  const MerchantBranchEntity({
    required this.id,
    required this.name,
    required this.governorate,
    required this.address,
    this.isActive = true,
    this.staff = const [],
  });

  @override
  List<Object?> get props => [id, name, governorate, address, isActive, staff];
}

