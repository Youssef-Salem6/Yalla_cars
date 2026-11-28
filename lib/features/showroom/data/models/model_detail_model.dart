import '../../domain/entities/model_detail_entity.dart';

class ModelDetailModel {
  final String id;
  final String slug;
  final String name;
  final String bodyStyle;
  final String segment;
  final String brandSlug;
  final String brandName;
  final String defaultTrimSlug;
  final List<ModelYearModel> years;
  final List<ModelComparisonModel> comparisons;

  const ModelDetailModel({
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

  factory ModelDetailModel.fromJson(Map<String, dynamic> json) {
    final root = json.containsKey('data') && json['data'] is Map<String, dynamic>
        ? json['data'] as Map<String, dynamic>
        : json;

    final brandJson = root['brand'] as Map<String, dynamic>? ?? {};
    final yearsJson = root['years'] as List<dynamic>? ?? [];
    final compJson = root['comparisons'] as List<dynamic>? ?? [];

    return ModelDetailModel(
      id: root['id']?.toString() ?? '',
      slug: root['slug']?.toString() ?? '',
      name: root['name']?.toString() ?? '',
      bodyStyle: root['bodyStyle']?.toString() ?? 'sedan',
      segment: root['segment']?.toString() ?? 'compact',
      brandSlug: brandJson['slug']?.toString() ?? '',
      brandName: brandJson['name']?.toString() ?? '',
      defaultTrimSlug: root['defaultTrimSlug']?.toString() ?? '',
      years: yearsJson
          .map((y) => ModelYearModel.fromJson(y as Map<String, dynamic>))
          .toList(),
      comparisons: compJson
          .map((c) => ModelComparisonModel.fromJson(c as Map<String, dynamic>))
          .toList(),
    );
  }

  ModelDetailEntity toEntity() {
    return ModelDetailEntity(
      id: id,
      slug: slug,
      name: name,
      bodyStyle: bodyStyle,
      segment: segment,
      brandSlug: brandSlug,
      brandName: brandName,
      defaultTrimSlug: defaultTrimSlug,
      years: years.map((y) => y.toEntity()).toList(),
      comparisons: comparisons.map((c) => c.toEntity()).toList(),
    );
  }
}

class ModelYearModel {
  final String id;
  final int year;
  final String generationLabel;
  final String cover;
  final List<ModelTrimSummaryModel> trims;

  const ModelYearModel({
    required this.id,
    required this.year,
    required this.generationLabel,
    required this.cover,
    required this.trims,
  });

  factory ModelYearModel.fromJson(Map<String, dynamic> json) {
    final trimsJson = json['trims'] as List<dynamic>? ?? [];
    return ModelYearModel(
      id: json['id']?.toString() ?? '',
      year: json['year'] is int ? json['year'] as int : int.tryParse(json['year']?.toString() ?? '0') ?? 0,
      generationLabel: json['generationLabel']?.toString() ?? '',
      cover: json['cover']?.toString() ?? '',
      trims: trimsJson
          .map((t) => ModelTrimSummaryModel.fromJson(t as Map<String, dynamic>))
          .toList(),
    );
  }

  ModelYearEntity toEntity() {
    return ModelYearEntity(
      id: id,
      year: year,
      generationLabel: generationLabel,
      cover: cover,
      trims: trims.map((t) => t.toEntity()).toList(),
    );
  }
}

class ModelTrimSummaryModel {
  final String id;
  final String slug;
  final String name;
  final String msrp;
  final String currency;
  final String cover;

  const ModelTrimSummaryModel({
    required this.id,
    required this.slug,
    required this.name,
    required this.msrp,
    required this.currency,
    required this.cover,
  });

  factory ModelTrimSummaryModel.fromJson(Map<String, dynamic> json) {
    return ModelTrimSummaryModel(
      id: json['id']?.toString() ?? '',
      slug: json['slug']?.toString() ?? '',
      name: json['name']?.toString() ?? '',
      msrp: json['msrp']?.toString() ?? '',
      currency: json['currency']?.toString() ?? 'EGP',
      cover: json['cover']?.toString() ?? '',
    );
  }

  ModelTrimSummaryEntity toEntity() {
    return ModelTrimSummaryEntity(
      id: id,
      slug: slug,
      name: name,
      msrp: msrp,
      currency: currency,
      cover: cover,
    );
  }
}

class ModelComparisonModel {
  final String id;
  final String href;
  final ComparisonCarModel left;
  final ComparisonCarModel right;

  const ModelComparisonModel({
    required this.id,
    required this.href,
    required this.left,
    required this.right,
  });

  factory ModelComparisonModel.fromJson(Map<String, dynamic> json) {
    return ModelComparisonModel(
      id: json['id']?.toString() ?? '',
      href: json['href']?.toString() ?? '',
      left: ComparisonCarModel.fromJson(json['left'] as Map<String, dynamic>? ?? {}),
      right: ComparisonCarModel.fromJson(json['right'] as Map<String, dynamic>? ?? {}),
    );
  }

  ModelComparisonEntity toEntity() {
    return ModelComparisonEntity(
      id: id,
      href: href,
      left: left.toEntity(),
      right: right.toEntity(),
    );
  }
}

class ComparisonCarModel {
  final String name;
  final String brandName;
  final String cover;
  final int year;

  const ComparisonCarModel({
    required this.name,
    required this.brandName,
    required this.cover,
    required this.year,
  });

  factory ComparisonCarModel.fromJson(Map<String, dynamic> json) {
    return ComparisonCarModel(
      name: json['name']?.toString() ?? '',
      brandName: json['brandName']?.toString() ?? '',
      cover: json['cover']?.toString() ?? '',
      year: json['year'] is int ? json['year'] as int : int.tryParse(json['year']?.toString() ?? '0') ?? 0,
    );
  }

  ComparisonCarEntity toEntity() {
    return ComparisonCarEntity(
      name: name,
      brandName: brandName,
      cover: cover,
      year: year,
    );
  }
}
