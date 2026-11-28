import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:yalla_cars/features/showroom/domain/entities/body_style_entity.dart';
import 'package:yalla_cars/features/showroom/domain/entities/brand_entity.dart';
import 'package:yalla_cars/features/showroom/domain/entities/car_model_entity.dart';
import 'package:yalla_cars/features/showroom/domain/entities/explore_result_entity.dart';
import 'package:yalla_cars/features/showroom/domain/usecases/get_body_styles_usecase.dart';
import 'package:yalla_cars/features/showroom/domain/usecases/get_brands_usecase.dart';
import 'package:yalla_cars/features/showroom/domain/usecases/get_explore_usecase.dart';
import 'package:yalla_cars/features/showroom/domain/usecases/get_showroom_cars_usecase.dart';
import 'package:yalla_cars/features/showroom/presentation/cubit/showroom_cubit.dart';
import 'package:yalla_cars/features/showroom/presentation/cubit/showroom_state.dart';

class MockGetBodyStylesUseCase extends Mock implements GetBodyStylesUseCase {}
class MockGetBrandsUseCase extends Mock implements GetBrandsUseCase {}
class MockGetShowroomCarsUseCase extends Mock implements GetShowroomCarsUseCase {}
class MockGetExploreUseCase extends Mock implements GetExploreUseCase {}

void main() {
  late ShowroomCubit cubit;
  late MockGetBodyStylesUseCase mockGetBodyStyles;
  late MockGetBrandsUseCase mockGetBrands;
  late MockGetShowroomCarsUseCase mockGetShowroomCars;

  const sampleBodyStyles = [
    BodyStyleEntity(
      id: '1',
      slug: 'sedans',
      name: 'سيدان',
      nameEn: 'Sedans',
      image: 'https://test.com/sedan.png',
    ),
    BodyStyleEntity(
      id: '2',
      slug: 'suvs',
      name: 'دفع رباعي',
      nameEn: 'SUVs',
      image: 'https://test.com/suv.png',
    ),
  ];

  const sampleBrands = [
    BrandEntity(
      id: 'b1',
      slug: 'mercedes',
      name: 'مرسيدس',
      nameEn: 'Mercedes-Benz',
      logo: 'https://test.com/mb.png',
      countryCode: 'DE',
      modelCount: 10,
    ),
    BrandEntity(
      id: 'b2',
      slug: 'bmw',
      name: 'بي إم دبليو',
      nameEn: 'BMW',
      logo: 'https://test.com/bmw.png',
      countryCode: 'DE',
      modelCount: 9,
    ),
  ];

  const sampleCars = [
    CarModelEntity(
      id: 'c1',
      slug: 'mercedes-c200',
      name: 'مرسيدس C200',
      nameEn: 'Mercedes-Benz C200 AMG',
      brandSlug: 'mercedes',
      brandName: 'مرسيدس',
      bodyStyle: 'سيدان',
      bodyStyleEn: 'Sedan',
      segment: 'Luxury Compact',
      cover: 'https://test.com/c200.jpg',
      year: 2024,
      transmission: 'أوتوماتيك',
      price: 3450000,
      formattedPrice: '3,450,000 ج',
    ),
    CarModelEntity(
      id: 'c2',
      slug: 'bmw-x5',
      name: 'بي إم دبليو X5',
      nameEn: 'BMW X5 xDrive40i',
      brandSlug: 'bmw',
      brandName: 'بي إم دبليو',
      bodyStyle: 'دفع رباعي',
      bodyStyleEn: 'SUV',
      segment: 'Luxury SUV',
      cover: 'https://test.com/x5.jpg',
      year: 2023,
      transmission: 'أوتوماتيك',
      price: 4900000,
      formattedPrice: '4,900,000 ج',
    ),
  ];

  setUp(() {
    mockGetBodyStyles = MockGetBodyStylesUseCase();
    mockGetBrands = MockGetBrandsUseCase();
    mockGetShowroomCars = MockGetShowroomCarsUseCase();

    cubit = ShowroomCubit(
      getBodyStylesUseCase: mockGetBodyStyles,
      getBrandsUseCase: mockGetBrands,
      getShowroomCarsUseCase: mockGetShowroomCars,
    );
  });

  tearDown(() {
    cubit.close();
  });

  group('ShowroomCubit Tests', () {
    test('initial state has ShowroomStatus.initial', () {
      expect(cubit.state.status, ShowroomStatus.initial);
      expect(cubit.state.displayedCars, isEmpty);
    });

    test('loadShowroom emits loading then loaded with filtered cars', () async {
      when(() => mockGetBodyStyles()).thenAnswer((_) async => const Right(sampleBodyStyles));
      when(() => mockGetBrands()).thenAnswer((_) async => const Right(sampleBrands));
      when(() => mockGetShowroomCars()).thenAnswer((_) async => const Right(sampleCars));

      final future = cubit.loadShowroom();

      expect(cubit.state.status, ShowroomStatus.loading);
      await future;

      expect(cubit.state.status, ShowroomStatus.loaded);
      expect(cubit.state.bodyStyles.length, 2);
      expect(cubit.state.brands.length, 2);
      expect(cubit.state.displayedCars.length, 2);
    });

    test('selectBrand filters displayedCars to only cars of that brand', () async {
      when(() => mockGetBodyStyles()).thenAnswer((_) async => const Right(sampleBodyStyles));
      when(() => mockGetBrands()).thenAnswer((_) async => const Right(sampleBrands));
      when(() => mockGetShowroomCars()).thenAnswer((_) async => const Right(sampleCars));

      await cubit.loadShowroom();

      cubit.selectBrand('mercedes');
      expect(cubit.state.selectedBrandSlug, 'mercedes');
      expect(cubit.state.displayedCars.length, 1);
      expect(cubit.state.displayedCars.first.brandSlug, 'mercedes');

      // Tapping again deselects
      cubit.selectBrand('mercedes');
      expect(cubit.state.selectedBrandSlug, isNull);
      expect(cubit.state.displayedCars.length, 2);
    });

    test('selectBodyStyle filters displayedCars by bodyStyle slug', () async {
      when(() => mockGetBodyStyles()).thenAnswer((_) async => const Right(sampleBodyStyles));
      when(() => mockGetBrands()).thenAnswer((_) async => const Right(sampleBrands));
      when(() => mockGetShowroomCars()).thenAnswer((_) async => const Right(sampleCars));

      await cubit.loadShowroom();

      cubit.selectBodyStyle('suvs');
      expect(cubit.state.selectedBodyStyleSlug, 'suvs');
      expect(cubit.state.displayedCars.length, 1);
      expect(cubit.state.displayedCars.first.name, 'بي إم دبليو X5');
    });

    test('updateSearch filters displayedCars by query', () async {
      when(() => mockGetBodyStyles()).thenAnswer((_) async => const Right(sampleBodyStyles));
      when(() => mockGetBrands()).thenAnswer((_) async => const Right(sampleBrands));
      when(() => mockGetShowroomCars()).thenAnswer((_) async => const Right(sampleCars));

      await cubit.loadShowroom();

      cubit.updateSearch('C200');
      expect(cubit.state.displayedCars.length, 1);
      expect(cubit.state.displayedCars.first.slug, 'mercedes-c200');
    });

    test('changeSort sorts cars by price ascending and descending', () async {
      when(() => mockGetBodyStyles()).thenAnswer((_) async => const Right(sampleBodyStyles));
      when(() => mockGetBrands()).thenAnswer((_) async => const Right(sampleBrands));
      when(() => mockGetShowroomCars()).thenAnswer((_) async => const Right(sampleCars));

      await cubit.loadShowroom();

      cubit.changeSort('price_desc');
      expect(cubit.state.displayedCars.first.price, 4900000);

      cubit.changeSort('price_asc');
      expect(cubit.state.displayedCars.first.price, 3450000);
    });

    test('resetFilters clears all active filters', () async {
      when(() => mockGetBodyStyles()).thenAnswer((_) async => const Right(sampleBodyStyles));
      when(() => mockGetBrands()).thenAnswer((_) async => const Right(sampleBrands));
      when(() => mockGetShowroomCars()).thenAnswer((_) async => const Right(sampleCars));

      await cubit.loadShowroom();
      cubit.selectBrand('mercedes');
      cubit.updateSearch('something');

      cubit.resetFilters();
      expect(cubit.state.selectedBrandSlug, isNull);
      expect(cubit.state.selectedBodyStyleSlug, isNull);
      expect(cubit.state.searchQuery, isEmpty);
      expect(cubit.state.displayedCars.length, 2);
    });

    test('loadShowroom with GetExploreUseCase integrates unified gallery explore', () async {
      final mockExplore = MockGetExploreUseCase();
      final exploreCubit = ShowroomCubit(getExploreUseCase: mockExplore);

      const exploreData = ExploreResultEntity(
        filters: {'bodyStyle': null, 'brand': null},
        conflict: false,
        bodyStyles: sampleBodyStyles,
        brands: sampleBrands,
        models: sampleCars,
        totalMatching: 480,
        returned: 2,
        mode: 'sample',
      );

      when(() => mockExplore(bodyStyle: null, brand: null))
          .thenAnswer((_) async => const Right(exploreData));

      await exploreCubit.loadShowroom();

      expect(exploreCubit.state.status, ShowroomStatus.loaded);
      expect(exploreCubit.state.totalCarsCount, 480);
      expect(exploreCubit.state.bodyStyles.length, 2);
      expect(exploreCubit.state.brands.length, 2);
      expect(exploreCubit.state.displayedCars.length, 2);

      exploreCubit.close();
    });
  });
}
