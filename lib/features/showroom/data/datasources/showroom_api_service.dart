import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';

part 'showroom_api_service.g.dart';

@RestApi(baseUrl: 'https://api.yallacars.net')
abstract class ShowroomApiService {
  factory ShowroomApiService(Dio dio, {String? baseUrl}) = _ShowroomApiService;

  @GET('/api/v1/gallery/explore')
  Future<dynamic> getExplore({
    @Query('bodyStyle') String? bodyStyle,
    @Query('brand') String? brand,
    @Query('modelsLimit') int modelsLimit = 20,
    @Query('modelsMode') String modelsMode = 'sample',
  });

  @GET('/api/v1/gallery/body-styles')
  Future<dynamic> getBodyStyles();

  @GET('/api/v1/gallery/brands')
  Future<dynamic> getBrands();

  @GET('/api/v1/gallery/brands/{brandSlug}/models')
  Future<dynamic> getBrandModels(
    @Path('brandSlug') String brandSlug,
  );

  @GET('/api/v1/gallery/models/{modelSlug}')
  Future<dynamic> getModelDetails(
    @Path('modelSlug') String modelSlug,
  );

  @GET('/api/v1/gallery/trims/{trimSlug}')
  Future<dynamic> getTrimDetails(
    @Path('trimSlug') String trimSlug,
  );
}
