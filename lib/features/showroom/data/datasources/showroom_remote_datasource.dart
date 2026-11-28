import 'package:flutter/foundation.dart';
import '../models/body_style_model.dart';
import '../models/brand_model.dart';
import '../models/car_model_item_model.dart';
import '../models/explore_result_model.dart';
import '../models/model_detail_model.dart';
import '../models/trim_detail_model.dart';
import 'showroom_api_service.dart';
import 'showroom_car_detail_mock_data.dart';
import 'showroom_explore_mock_data.dart';

abstract class ShowroomRemoteDataSource {
  Future<ExploreResultModel> getExplore({
    String? bodyStyle,
    String? brand,
    int modelsLimit = 20,
    String modelsMode = 'sample',
  });
  Future<List<BodyStyleModel>> getBodyStyles();
  Future<List<BrandModel>> getBrands();
  Future<List<CarModelItemModel>> getBrandModels(String brandSlug);
  Future<List<CarModelItemModel>> getAllCars();
  Future<ModelDetailModel> getModelDetails(String modelSlug);
  Future<TrimDetailModel> getTrimDetails(String trimSlug);
}

class ShowroomRemoteDataSourceImpl implements ShowroomRemoteDataSource {
  final ShowroomApiService _apiService;

  const ShowroomRemoteDataSourceImpl(this._apiService);

  List<dynamic> _extractList(dynamic response) {
    if (response is Map<String, dynamic> && response.containsKey('data')) {
      final data = response['data'];
      if (data is List) return data;
    } else if (response is List) {
      return response;
    }
    return const [];
  }

  @override
  Future<ExploreResultModel> getExplore({
    String? bodyStyle,
    String? brand,
    int modelsLimit = 20,
    String modelsMode = 'sample',
  }) async {
    try {
      final response = await _apiService.getExplore(
        bodyStyle: bodyStyle,
        brand: brand,
        modelsLimit: modelsLimit,
        modelsMode: modelsMode,
      );
      if (response is Map<String, dynamic>) {
        return ExploreResultModel.fromJson(response);
      }
    } catch (e) {
      debugPrint('ShowroomRemoteDataSource.getExplore fallback: $e');
    }
    return ShowroomExploreMockData.getFallback(
      bodyStyle: bodyStyle,
      brand: brand,
      modelsLimit: modelsLimit,
      modelsMode: modelsMode,
    );
  }

  @override
  Future<List<BodyStyleModel>> getBodyStyles() async {
    try {
      final response = await _apiService.getBodyStyles();
      final list = _extractList(response);
      if (list.isNotEmpty) {
        return list
            .map((item) => BodyStyleModel.fromJson(item as Map<String, dynamic>))
            .toList();
      }
    } catch (e) {
      debugPrint('ShowroomRemoteDataSource.getBodyStyles fallback: $e');
    }
    return ShowroomExploreMockData.bodyStyles;
  }

  @override
  Future<List<BrandModel>> getBrands() async {
    try {
      final response = await _apiService.getBrands();
      final list = _extractList(response);
      if (list.isNotEmpty) {
        return list
            .map((item) => BrandModel.fromJson(item as Map<String, dynamic>))
            .toList();
      }
    } catch (e) {
      debugPrint('ShowroomRemoteDataSource.getBrands fallback: $e');
    }
    return ShowroomExploreMockData.brands;
  }

  @override
  Future<List<CarModelItemModel>> getBrandModels(String brandSlug) async {
    try {
      final response = await _apiService.getBrandModels(brandSlug);
      final list = _extractList(response);
      if (list.isNotEmpty) {
        return list
            .map((item) => CarModelItemModel.fromJson(item as Map<String, dynamic>))
            .toList();
      }
    } catch (e) {
      debugPrint('ShowroomRemoteDataSource.getBrandModels fallback: $e');
    }
    final fallbackExplore = ShowroomExploreMockData.getFallback(brand: brandSlug);
    return fallbackExplore.models.cast<CarModelItemModel>();
  }

  @override
  Future<List<CarModelItemModel>> getAllCars() async {
    return ShowroomExploreMockData.allModels;
  }

  @override
  Future<ModelDetailModel> getModelDetails(String modelSlug) async {
    try {
      final response = await _apiService.getModelDetails(modelSlug);
      if (response is Map<String, dynamic>) {
        return ModelDetailModel.fromJson(response);
      }
    } catch (e) {
      debugPrint('ShowroomRemoteDataSource.getModelDetails fallback: $e');
    }
    return ShowroomCarDetailMockData.getModelFallback(modelSlug);
  }

  @override
  Future<TrimDetailModel> getTrimDetails(String trimSlug) async {
    try {
      final response = await _apiService.getTrimDetails(trimSlug);
      if (response is Map<String, dynamic>) {
        return TrimDetailModel.fromJson(response);
      }
    } catch (e) {
      debugPrint('ShowroomRemoteDataSource.getTrimDetails fallback: $e');
    }
    return ShowroomCarDetailMockData.getTrimFallback(trimSlug);
  }
}
