import 'package:dartz/dartz.dart';
import '../../../../core/network/api_error_handler.dart';
import '../entities/body_style_entity.dart';
import '../repositories/showroom_repository.dart';

class GetBodyStylesUseCase {
  final ShowroomRepository _repository;

  const GetBodyStylesUseCase(this._repository);

  Future<Either<Failure, List<BodyStyleEntity>>> call() {
    return _repository.getBodyStyles();
  }
}
