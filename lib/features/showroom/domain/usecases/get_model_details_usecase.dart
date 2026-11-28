import 'package:dartz/dartz.dart';
import '../../../../core/network/api_error_handler.dart';
import '../entities/model_detail_entity.dart';
import '../repositories/showroom_repository.dart';

class GetModelDetailsUseCase {
  final ShowroomRepository repository;

  const GetModelDetailsUseCase(this.repository);

  Future<Either<Failure, ModelDetailEntity>> call(String modelSlug) {
    return repository.getModelDetails(modelSlug);
  }
}
