import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:yalla_cars/features/showroom/domain/entities/explore_result_entity.dart';
import 'package:yalla_cars/features/showroom/domain/repositories/showroom_repository.dart';
import 'package:yalla_cars/features/showroom/domain/usecases/get_explore_usecase.dart';

class MockShowroomRepository extends Mock implements ShowroomRepository {}

void main() {
  late MockShowroomRepository mockRepository;
  late GetExploreUseCase usecase;

  setUp(() {
    mockRepository = MockShowroomRepository();
    usecase = GetExploreUseCase(mockRepository);
  });

  const sampleResult = ExploreResultEntity(
    filters: {'bodyStyle': 'sedan', 'brand': 'volvo'},
    conflict: false,
    bodyStyles: [],
    brands: [],
    models: [],
    totalMatching: 480,
    returned: 0,
    mode: 'sample',
  );

  test('calls repository.getExplore with given parameters', () async {
    when(
      () => mockRepository.getExplore(
        bodyStyle: 'sedan',
        brand: 'volvo',
        modelsLimit: 20,
        modelsMode: 'sample',
      ),
    ).thenAnswer((_) async => const Right(sampleResult));

    final result = await usecase(
      bodyStyle: 'sedan',
      brand: 'volvo',
      modelsLimit: 20,
      modelsMode: 'sample',
    );

    expect(result, const Right(sampleResult));
    verify(
      () => mockRepository.getExplore(
        bodyStyle: 'sedan',
        brand: 'volvo',
        modelsLimit: 20,
        modelsMode: 'sample',
      ),
    ).called(1);
  });
}
