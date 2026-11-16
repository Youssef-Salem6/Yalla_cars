import 'package:equatable/equatable.dart';
import '../../domain/entities/merchant_branch_entity.dart';

abstract class BusinessHubState extends Equatable {
  const BusinessHubState();

  @override
  List<Object?> get props => [];
}

class BusinessHubInitial extends BusinessHubState {
  const BusinessHubInitial();
}

class BusinessHubLoading extends BusinessHubState {
  const BusinessHubLoading();
}

class BusinessHubLoaded extends BusinessHubState {
  final List<MerchantBranchEntity> branches;

  const BusinessHubLoaded(this.branches);

  @override
  List<Object?> get props => [branches];
}

class BusinessHubError extends BusinessHubState {
  final String message;

  const BusinessHubError(this.message);

  @override
  List<Object?> get props => [message];
}

