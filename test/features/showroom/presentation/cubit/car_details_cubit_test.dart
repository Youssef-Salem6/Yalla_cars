import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:yalla_cars/core/network/api_error_handler.dart';
import 'package:yalla_cars/features/showroom/data/datasources/showroom_car_detail_mock_data.dart';
import 'package:yalla_cars/features/showroom/domain/entities/body_style_entity.dart';
import 'package:yalla_cars/features/showroom/domain/entities/brand_entity.dart';
import 'package:yalla_cars/features/showroom/domain/entities/car_model_entity.dart';
import 'package:yalla_cars/features/showroom/domain/entities/explore_result_entity.dart';
import 'package:yalla_cars/features/showroom/domain/entities/model_detail_entity.dart';
import 'package:yalla_cars/features/showroom/domain/entities/trim_detail_entity.dart';
import 'package:yalla_cars/features/showroom/domain/repositories/showroom_repository.dart';
import 'package:yalla_cars/features/showroom/domain/usecases/get_model_details_usecase.dart';
import 'package:yalla_cars/features/showroom/domain/usecases/get_trim_details_usecase.dart';
import 'package:yalla_cars/features/showroom/presentation/cubit/car_details_cubit.dart';
import 'package:yalla_cars/features/showroom/presentation/cubit/car_details_state.dart';

class _FakeShowroomRepository implements ShowroomRepository {
  @override
  Future<Either<Failure, ExploreResultEntity>> getExplore({
    String? bodyStyle,
    String? brand,
    int modelsLimit = 20,
    String modelsMode = 'sample',
  }) async => throw UnimplementedError();

  @override
  Future<Either<Failure, List<BodyStyleEntity>>> getBodyStyles() async => throw UnimplementedError();

  @override
  Future<Either<Failure, List<BrandEntity>>> getBrands() async => throw UnimplementedError();

  @override
  Future<Either<Failure, List<CarModelEntity>>> getBrandModels(String brandSlug) async => throw UnimplementedError();

  @override
  Future<Either<Failure, List<CarModelEntity>>> getShowroomCars({
    String? query,
    String? bodyStyleSlug,
    String? brandSlug,
    String? sortBy,
  }) async => throw UnimplementedError();

  @override
  Future<Either<Failure, ModelDetailEntity>> getModelDetails(String modelSlug) async {
    return Right(ShowroomCarDetailMockData.getModelFallback(modelSlug).toEntity());
  }

  @override
  Future<Either<Failure, TrimDetailEntity>> getTrimDetails(String trimSlug) async {
    return Right(ShowroomCarDetailMockData.getTrimFallback(trimSlug).toEntity());
  }
}

void main() {
  group('CarDetailsCubit Unit Tests', () {
    late _FakeShowroomRepository repo;
    late GetModelDetailsUseCase getModelDetailsUseCase;
    late GetTrimDetailsUseCase getTrimDetailsUseCase;
    late CarDetailsCubit cubit;

    setUp(() {
      repo = _FakeShowroomRepository();
      getModelDetailsUseCase = GetModelDetailsUseCase(repo);
      getTrimDetailsUseCase = GetTrimDetailsUseCase(repo);
      cubit = CarDetailsCubit(
        getModelDetailsUseCase: getModelDetailsUseCase,
        getTrimDetailsUseCase: getTrimDetailsUseCase,
      );
    });

    tearDown(() {
      cubit.close();
    });

    test('initial state has CarDetailsStatus.initial', () {
      expect(cubit.state.status, CarDetailsStatus.initial);
      expect(cubit.state.model, isNull);
      expect(cubit.state.trim, isNull);
    });

    test('loadCarDetails loads model then loads trim data successfully', () async {
      await cubit.loadCarDetails('opel-karl');

      final state = cubit.state;
      expect(state.status, CarDetailsStatus.loaded);
      expect(state.model, isNotNull);
      expect(state.model!.name, 'Karl');
      expect(state.trim, isNotNull);
      expect(state.trim!.priceAmount, '1308514');
      expect(state.trim!.facts.powerHp, 120);
      expect(state.trim!.facts.engineCc, 1600);
    });

    test('selectYear updates selectedYear and fetches matching trim data', () async {
      await cubit.loadCarDetails('opel-karl');
      await cubit.selectYear(2021);

      expect(cubit.state.selectedYear, 2021);
      expect(cubit.state.selectedTrimSlug, 'opel-karl-2021-karl');
    });

    test('selectTrim updates selectedTrimSlug and fetches trim data', () async {
      await cubit.loadCarDetails('opel-karl');
      await cubit.selectTrim('opel-karl-2021-karl');

      expect(cubit.state.selectedTrimSlug, 'opel-karl-2021-karl');
      expect(cubit.state.trim?.name, 'Karl');
    });

    test('toggleFavorite flips the favorite flag', () {
      expect(cubit.state.isFavorite, isFalse);
      cubit.toggleFavorite();
      expect(cubit.state.isFavorite, isTrue);
      cubit.toggleFavorite();
      expect(cubit.state.isFavorite, isFalse);
    });

    test('selectMediaIndex updates the gallery index', () {
      expect(cubit.state.selectedMediaIndex, 0);
      cubit.selectMediaIndex(3);
      expect(cubit.state.selectedMediaIndex, 3);
    });
  });
}
