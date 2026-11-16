import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/usecases/get_car_catalog_usecase.dart';
import 'car_catalog_state.dart';

class CarCatalogCubit extends Cubit<CarCatalogState> {
  final GetCarCatalogUseCase _getCarCatalogUseCase;
  final GetCarDetailsUseCase _getCarDetailsUseCase;

  CarCatalogCubit({
    required this._getCarCatalogUseCase,
    required this._getCarDetailsUseCase,
  }) : super(const CarCatalogInitial());

  Future<void> loadCatalog({String? query, String? brand}) async {
    emit(const CarCatalogLoading());
    final result = await _getCarCatalogUseCase(query: query, brand: brand);
    result.fold(
      (failure) => emit(CarCatalogError(failure.message)),
      (cars) => emit(CarCatalogLoaded(cars)),
    );
  }

  Future<void> loadDetails(String id) async {
    emit(const CarCatalogLoading());
    final result = await _getCarDetailsUseCase(id);
    result.fold(
      (failure) => emit(CarCatalogError(failure.message)),
      (car) => emit(CarDetailsLoaded(car)),
    );
  }
}
