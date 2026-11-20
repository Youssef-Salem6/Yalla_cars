import 'package:dartz/dartz.dart';
import '../../../../core/network/api_error_handler.dart';
import '../entities/car_model_entity.dart';
import '../repositories/showroom_repository.dart';

class GetBrandModelsUseCase {
  final ShowroomRepository _repository;

  const GetBrandModelsUseCase(this._repository);

  Future<Either<Failure, List<CarModelEntity>>> call(String brandSlug) {
    return _repository.getBrandModels(brandSlug);
  }
}
