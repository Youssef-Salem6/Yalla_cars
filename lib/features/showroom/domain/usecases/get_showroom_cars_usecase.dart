import 'package:dartz/dartz.dart';
import '../../../../core/network/api_error_handler.dart';
import '../entities/car_model_entity.dart';
import '../repositories/showroom_repository.dart';

class GetShowroomCarsUseCase {
  final ShowroomRepository _repository;

  const GetShowroomCarsUseCase(this._repository);

  Future<Either<Failure, List<CarModelEntity>>> call({
    String? query,
    String? bodyStyleSlug,
    String? brandSlug,
    String? sortBy,
  }) {
    return _repository.getShowroomCars(
      query: query,
      bodyStyleSlug: bodyStyleSlug,
      brandSlug: brandSlug,
      sortBy: sortBy,
    );
  }
}
