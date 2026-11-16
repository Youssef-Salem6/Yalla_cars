import 'package:dartz/dartz.dart';
import '../../../../core/network/api_error_handler.dart';
import '../entities/car_spec_entity.dart';

abstract class CarCatalogRepository {
  Future<Either<Failure, List<CarSpecEntity>>> getCarCatalog({
    String? query,
    String? brand,
  });

  Future<Either<Failure, CarSpecEntity>> getCarDetails(String id);
}

