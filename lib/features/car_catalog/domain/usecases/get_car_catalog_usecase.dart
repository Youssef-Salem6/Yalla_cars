import 'package:dartz/dartz.dart';
import '../../../../core/network/api_error_handler.dart';
import '../entities/car_spec_entity.dart';
import '../repositories/car_catalog_repository.dart';

class GetCarCatalogUseCase {
  final CarCatalogRepository _repository;

  const GetCarCatalogUseCase(this._repository);

  Future<Either<Failure, List<CarSpecEntity>>> call({
    String? query,
    String? brand,
  }) {
    return _repository.getCarCatalog(query: query, brand: brand);
  }
}

class GetCarDetailsUseCase {
  final CarCatalogRepository _repository;

  const GetCarDetailsUseCase(this._repository);

  Future<Either<Failure, CarSpecEntity>> call(String id) {
    return _repository.getCarDetails(id);
  }
}

