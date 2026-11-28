import 'package:equatable/equatable.dart';

class ModelDetailEntity extends Equatable {
  final String id;
  final String slug;
  final String name;
  final String bodyStyle;
  final String segment;
  final String brandSlug;
  final String brandName;
  final String defaultTrimSlug;
  final List<ModelYearEntity> years;
  final List<ModelComparisonEntity> comparisons;

  const ModelDetailEntity({
    required this.id,
    required this.slug,
    required this.name,
    required this.bodyStyle,
    required this.segment,
    required this.brandSlug,
    required this.brandName,
    required this.defaultTrimSlug,
    required this.years,
    required this.comparisons,
  });

  @override
  List<Object?> get props => [
        id,
        slug,
        name,
        bodyStyle,
        segment,
        brandSlug,
        brandName,
        defaultTrimSlug,
        years,
        comparisons,
      ];
}

class ModelYearEntity extends Equatable {
  final String id;
  final int year;
  final String generationLabel;
  final String cover;
  final List<ModelTrimSummaryEntity> trims;

  const ModelYearEntity({
    required this.id,
    required this.year,
    required this.generationLabel,
    required this.cover,
    required this.trims,
  });

  @override
  List<Object?> get props => [id, year, generationLabel, cover, trims];
}

class ModelTrimSummaryEntity extends Equatable {
  final String id;
  final String slug;
  final String name;
  final String msrp;
  final String currency;
  final String cover;

  const ModelTrimSummaryEntity({
    required this.id,
    required this.slug,
    required this.name,
    required this.msrp,
    required this.currency,
    required this.cover,
  });

  @override
  List<Object?> get props => [id, slug, name, msrp, currency, cover];
}

class ModelComparisonEntity extends Equatable {
  final String id;
  final String href;
  final ComparisonCarEntity left;
  final ComparisonCarEntity right;

  const ModelComparisonEntity({
    required this.id,
    required this.href,
    required this.left,
    required this.right,
  });

  @override
  List<Object?> get props => [id, href, left, right];
}

class ComparisonCarEntity extends Equatable {
  final String name;
  final String brandName;
  final String cover;
  final int year;

  const ComparisonCarEntity({
    required this.name,
    required this.brandName,
    required this.cover,
    required this.year,
  });

  @override
  List<Object?> get props => [name, brandName, cover, year];
}
