import 'package:dartz/dartz.dart';
import '../../../../core/network/api_error_handler.dart';
import '../entities/explore_result_entity.dart';
import '../repositories/showroom_repository.dart';

class GetExploreUseCase {
  final ShowroomRepository repository;

  const GetExploreUseCase(this.repository);

  Future<Either<Failure, ExploreResultEntity>> call({
    String? bodyStyle,
    String? brand,
    int modelsLimit = 20,
    String modelsMode = 'sample',
  }) {
    return repository.getExplore(
      bodyStyle: bodyStyle,
      brand: brand,
      modelsLimit: modelsLimit,
      modelsMode: modelsMode,
    );
  }
}
