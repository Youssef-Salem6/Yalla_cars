import 'package:dartz/dartz.dart';
import '../../../../core/network/api_error_handler.dart';
import '../entities/brand_entity.dart';
import '../repositories/showroom_repository.dart';

class GetBrandsUseCase {
  final ShowroomRepository _repository;

  const GetBrandsUseCase(this._repository);

  Future<Either<Failure, List<BrandEntity>>> call() {
    return _repository.getBrands();
  }
}
