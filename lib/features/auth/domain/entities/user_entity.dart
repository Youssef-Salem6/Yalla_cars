import 'package:equatable/equatable.dart';

enum UserRole { customer, merchant, towDriver }

/// Core authenticated user entity in the domain layer.
class UserEntity extends Equatable {
  final String id;
  final String fullName;
  final String phone;
  final String? email;
  final String? avatarUrl;
  final UserRole role;
  final bool isVerified;

  const UserEntity({
    required this.id,
    required this.fullName,
    required this.phone,
    this.email,
    this.avatarUrl,
    this.role = UserRole.customer,
    this.isVerified = false,
  });

  @override
  List<Object?> get props => [
        id,
        fullName,
        phone,
        email,
        avatarUrl,
        role,
        isVerified,
      ];
}

