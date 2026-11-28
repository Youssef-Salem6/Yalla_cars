import 'package:dartz/dartz.dart';
import '../../../../core/network/api_error_handler.dart';
import '../entities/trim_detail_entity.dart';
import '../repositories/showroom_repository.dart';

class GetTrimDetailsUseCase {
  final ShowroomRepository repository;

  const GetTrimDetailsUseCase(this.repository);

  Future<Either<Failure, TrimDetailEntity>> call(String trimSlug) {
    return repository.getTrimDetails(trimSlug);
  }
}
