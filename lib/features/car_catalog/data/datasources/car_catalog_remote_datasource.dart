import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';
import '../../../../core/constants/api_endpoints.dart';
import '../models/car_spec_model.dart';

part 'car_catalog_remote_datasource.g.dart';

@RestApi()
abstract class CarCatalogApiService {
  factory CarCatalogApiService(Dio dio, {String? baseUrl}) =
      _CarCatalogApiService;

  @GET(ApiEndpoints.carCatalog)
  Future<List<CarSpecModel>> getCarCatalog({
    @Query('q') String? query,
    @Query('brand') String? brand,
  });

  @GET('/catalog/cars/{id}')
  Future<CarSpecModel> getCarDetails(@Path('id') String id);
}

abstract class CarCatalogRemoteDataSource {
  Future<List<CarSpecModel>> getCarCatalog({String? query, String? brand});
  Future<CarSpecModel> getCarDetails(String id);
}

class CarCatalogRemoteDataSourceImpl implements CarCatalogRemoteDataSource {
  final CarCatalogApiService _apiService;

  const CarCatalogRemoteDataSourceImpl(this._apiService);

  @override
  Future<List<CarSpecModel>> getCarCatalog({String? query, String? brand}) {
    return _apiService.getCarCatalog(query: query, brand: brand);
  }

  @override
  Future<CarSpecModel> getCarDetails(String id) {
    return _apiService.getCarDetails(id);
  }
}

