import '../../domain/entities/explore_result_entity.dart';
import 'body_style_model.dart';
import 'brand_model.dart';
import 'car_model_item_model.dart';

class ExploreResultModel extends ExploreResultEntity {
  const ExploreResultModel({
    required super.filters,
    required super.conflict,
    required super.bodyStyles,
    required super.brands,
    required super.models,
    required super.totalMatching,
    required super.returned,
    required super.mode,
  });

  factory ExploreResultModel.fromJson(Map<String, dynamic> json) {
    // Check if wrapped in data
    final Map<String, dynamic> root =
        (json.containsKey('data') && json['data'] is Map<String, dynamic>)
            ? json['data'] as Map<String, dynamic>
            : json;

    // Filters
    final filtersMap = <String, String?>{};
    if (root['filters'] is Map) {
      final f = root['filters'] as Map;
      filtersMap['bodyStyle'] = f['bodyStyle']?.toString();
      filtersMap['brand'] = f['brand']?.toString();
    }

    final conflict = root['conflict'] as bool? ?? false;

    // Body Styles
    final bodyStylesRaw = root['bodyStyles'] as List<dynamic>? ?? const [];
    final bodyStyles = bodyStylesRaw
        .map((e) => BodyStyleModel.fromJson(e as Map<String, dynamic>))
        .toList();

    // Brands
    final brandsRaw = root['brands'] as List<dynamic>? ?? const [];
    final brands = brandsRaw
        .map((e) => BrandModel.fromJson(e as Map<String, dynamic>))
        .toList();

    // Models
    final modelsRaw = root['models'] as List<dynamic>? ?? const [];
    final models = modelsRaw
        .map((e) => CarModelItemModel.fromJson(e as Map<String, dynamic>))
        .toList();

    // Meta
    final meta = root['modelsMeta'] as Map<String, dynamic>? ?? const {};
    final totalMatching =
        meta['totalMatching'] is num ? (meta['totalMatching'] as num).toInt() : models.length;
    final returned =
        meta['returned'] is num ? (meta['returned'] as num).toInt() : models.length;
    final mode = (meta['mode'] ?? 'sample').toString();

    return ExploreResultModel(
      filters: filtersMap,
      conflict: conflict,
      bodyStyles: bodyStyles,
      brands: brands,
      models: models,
      totalMatching: totalMatching,
      returned: returned,
      mode: mode,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'filters': filters,
      'conflict': conflict,
      'bodyStyles': bodyStyles
          .map((e) => BodyStyleModel.fromEntity(e).toJson())
          .toList(),
      'brands':
          brands.map((e) => BrandModel.fromEntity(e).toJson()).toList(),
      'models': models
          .map((e) => CarModelItemModel.fromEntity(e).toJson())
          .toList(),
      'modelsMeta': {
        'totalMatching': totalMatching,
        'returned': returned,
        'mode': mode,
      },
    };
  }
}
