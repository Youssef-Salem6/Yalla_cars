import 'package:json_annotation/json_annotation.dart';
import '../../domain/entities/user_entity.dart';

part 'user_model.g.dart';

@JsonSerializable()
class UserModel {
  final String id;
  @JsonKey(name: 'full_name')
  final String fullName;
  final String phone;
  final String? email;
  @JsonKey(name: 'avatar_url')
  final String? avatarUrl;
  final String role;
  @JsonKey(name: 'is_verified')
  final bool isVerified;

  const UserModel({
    required this.id,
    required this.fullName,
    required this.phone,
    this.email,
    this.avatarUrl,
    this.role = 'customer',
    this.isVerified = false,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) =>
      _$UserModelFromJson(json);

  Map<String, dynamic> toJson() => _$UserModelToJson(this);

  UserEntity toEntity() {
    final parsedRole = switch (role) {
      'merchant' => UserRole.merchant,
      'tow_driver' => UserRole.towDriver,
      _ => UserRole.customer,
    };
    return UserEntity(
      id: id,
      fullName: fullName,
      phone: phone,
      email: email,
      avatarUrl: avatarUrl,
      role: parsedRole,
      isVerified: isVerified,
    );
  }
}

