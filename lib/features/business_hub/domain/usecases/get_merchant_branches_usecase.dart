import 'package:dartz/dartz.dart';
import '../../../../core/network/api_error_handler.dart';
import '../entities/merchant_branch_entity.dart';
import '../repositories/business_hub_repository.dart';

class GetMerchantBranchesUseCase {
  final BusinessHubRepository _repository;

  const GetMerchantBranchesUseCase(this._repository);

  Future<Either<Failure, List<MerchantBranchEntity>>> call() {
    return _repository.getMerchantBranches();
  }
}

