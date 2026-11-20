import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';
import '../models/body_style_model.dart';
import '../models/brand_model.dart';
import '../models/car_model_item_model.dart';

part 'showroom_api_service.g.dart';

@RestApi(baseUrl: 'https://api.yallacars.net')
abstract class ShowroomApiService {
  factory ShowroomApiService(Dio dio, {String? baseUrl}) = _ShowroomApiService;

  @GET('/api/v1/gallery/body-styles')
  Future<List<BodyStyleModel>> getBodyStyles();

  @GET('/api/v1/gallery/brands')
  Future<List<BrandModel>> getBrands();

  @GET('/api/v1/gallery/brands/{brandSlug}/models')
  Future<List<CarModelItemModel>> getBrandModels(
    @Path('brandSlug') String brandSlug,
  );
}
