import 'package:dartz/dartz.dart';
import '../../../../core/network/api_error_handler.dart';
import '../entities/merchant_branch_entity.dart';

abstract class BusinessHubRepository {
  Future<Either<Failure, List<MerchantBranchEntity>>> getMerchantBranches();
}

