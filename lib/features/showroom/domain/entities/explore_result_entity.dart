import 'package:equatable/equatable.dart';
import 'body_style_entity.dart';
import 'brand_entity.dart';
import 'car_model_entity.dart';

/// Entity representing the complete unified showroom explore catalog response
/// from GET /api/v1/gallery/explore.
class ExploreResultEntity extends Equatable {
  final Map<String, String?> filters;
  final bool conflict;
  final List<BodyStyleEntity> bodyStyles;
  final List<BrandEntity> brands;
  final List<CarModelEntity> models;
  final int totalMatching;
  final int returned;
  final String mode;

  const ExploreResultEntity({
    required this.filters,
    required this.conflict,
    required this.bodyStyles,
    required this.brands,
    required this.models,
    required this.totalMatching,
    required this.returned,
    required this.mode,
  });

  @override
  List<Object?> get props => [
        filters,
        conflict,
        bodyStyles,
        brands,
        models,
        totalMatching,
        returned,
        mode,
      ];
}
