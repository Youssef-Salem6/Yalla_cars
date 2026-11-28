import '../../domain/entities/trim_detail_entity.dart';

class TrimDetailModel {
  final String id;
  final String slug;
  final String name;
  final String description;
  final int year;
  final String modelSlug;
  final String modelName;
  final String brandSlug;
  final String brandName;
  final String priceAmount;
  final String priceCurrency;
  final String? pricePreviousAmount;
  final DateTime? priceChangedAt;
  final TrimYoutubeReviewModel? youtubeReview;
  final TrimFactsModel facts;
  final List<TrimMediaModel> media;
  final List<dynamic> colors;
  final List<dynamic> specs;
  final List<dynamic> highlights;
  final List<dynamic> marketFeatures;
  final List<dynamic> listings;

  const TrimDetailModel({
    required this.id,
    required this.slug,
    required this.name,
    required this.description,
    required this.year,
    required this.modelSlug,
    required this.modelName,
    required this.brandSlug,
    required this.brandName,
    required this.priceAmount,
    required this.priceCurrency,
    this.pricePreviousAmount,
    this.priceChangedAt,
    this.youtubeReview,
    required this.facts,
    required this.media,
    this.colors = const [],
    this.specs = const [],
    this.highlights = const [],
    this.marketFeatures = const [],
    this.listings = const [],
  });

  factory TrimDetailModel.fromJson(Map<String, dynamic> json) {
    final root = json.containsKey('data') && json['data'] is Map<String, dynamic>
        ? json['data'] as Map<String, dynamic>
        : json;

    final modelJson = root['model'] as Map<String, dynamic>? ?? {};
    final brandJson = root['brand'] as Map<String, dynamic>? ?? {};
    final msrpJson = root['msrp'] as Map<String, dynamic>? ?? {};
    final ytJson = root['youtubeReview'] as Map<String, dynamic>?;
    final factsJson = root['facts'] as Map<String, dynamic>? ?? {};
    final mediaJson = root['media'] as List<dynamic>? ?? [];

    DateTime? changedDate;
    final changedStr = msrpJson['changedAt'] ?? root['msrpChangedAt'];
    if (changedStr != null) {
      changedDate = DateTime.tryParse(changedStr.toString());
    }

    return TrimDetailModel(
      id: root['id']?.toString() ?? '',
      slug: root['slug']?.toString() ?? '',
      name: root['name']?.toString() ?? '',
      description: root['description']?.toString() ?? '',
      year: root['year'] is int ? root['year'] as int : int.tryParse(root['year']?.toString() ?? '2024') ?? 2024,
      modelSlug: modelJson['slug']?.toString() ?? '',
      modelName: modelJson['name']?.toString() ?? '',
      brandSlug: brandJson['slug']?.toString() ?? '',
      brandName: brandJson['name']?.toString() ?? '',
      priceAmount: msrpJson['amount']?.toString() ?? root['msrp']?.toString() ?? '0',
      priceCurrency: msrpJson['currency']?.toString() ?? 'EGP',
      pricePreviousAmount: msrpJson['previousAmount']?.toString() ?? root['msrpPreviousAmount']?.toString(),
      priceChangedAt: changedDate,
      youtubeReview: ytJson != null ? TrimYoutubeReviewModel.fromJson(ytJson) : null,
      facts: TrimFactsModel.fromJson(factsJson),
      media: mediaJson
          .map((m) => TrimMediaModel.fromJson(m as Map<String, dynamic>))
          .toList(),
      colors: root['colors'] as List<dynamic>? ?? const [],
      specs: root['specs'] as List<dynamic>? ?? const [],
      highlights: root['highlights'] as List<dynamic>? ?? const [],
      marketFeatures: root['marketFeatures'] as List<dynamic>? ?? const [],
      listings: root['listings'] as List<dynamic>? ?? const [],
    );
  }

  TrimDetailEntity toEntity() {
    return TrimDetailEntity(
      id: id,
      slug: slug,
      name: name,
      description: description,
      year: year,
      modelSlug: modelSlug,
      modelName: modelName,
      brandSlug: brandSlug,
      brandName: brandName,
      priceAmount: priceAmount,
      priceCurrency: priceCurrency,
      pricePreviousAmount: pricePreviousAmount,
      priceChangedAt: priceChangedAt,
      youtubeReview: youtubeReview?.toEntity(),
      facts: facts.toEntity(),
      media: media.map((m) => m.toEntity()).toList(),
      colors: colors,
      specs: specs,
      highlights: highlights,
      marketFeatures: marketFeatures,
      listings: listings,
    );
  }
}

class TrimYoutubeReviewModel {
  final String videoId;
  final String title;
  final String watchUrl;
  final String embedUrl;

  const TrimYoutubeReviewModel({
    required this.videoId,
    required this.title,
    required this.watchUrl,
    required this.embedUrl,
  });

  factory TrimYoutubeReviewModel.fromJson(Map<String, dynamic> json) {
    return TrimYoutubeReviewModel(
      videoId: json['videoId']?.toString() ?? '',
      title: json['title']?.toString() ?? '',
      watchUrl: json['watchUrl']?.toString() ?? '',
      embedUrl: json['embedUrl']?.toString() ?? '',
    );
  }

  TrimYoutubeReviewEntity toEntity() {
    return TrimYoutubeReviewEntity(
      videoId: videoId,
      title: title,
      watchUrl: watchUrl,
      embedUrl: embedUrl,
    );
  }
}

class TrimFactsModel {
  final String fuelType;
  final String transmission;
  final String drivetrain;
  final String bodyStyle;
  final int seats;
  final int doors;
  final int engineCc;
  final int powerHp;

  const TrimFactsModel({
    required this.fuelType,
    required this.transmission,
    required this.drivetrain,
    required this.bodyStyle,
    required this.seats,
    required this.doors,
    required this.engineCc,
    required this.powerHp,
  });

  factory TrimFactsModel.fromJson(Map<String, dynamic> json) {
    int parseInt(dynamic val, int fallback) {
      if (val is int) return val;
      if (val is num) return val.toInt();
      return int.tryParse(val?.toString() ?? '') ?? fallback;
    }

    return TrimFactsModel(
      fuelType: json['fuelType']?.toString() ?? 'petrol',
      transmission: json['transmission']?.toString() ?? 'automatic',
      drivetrain: json['drivetrain']?.toString() ?? 'fwd',
      bodyStyle: json['bodyStyle']?.toString() ?? 'sedan',
      seats: parseInt(json['seats'], 5),
      doors: parseInt(json['doors'], 4),
      engineCc: parseInt(json['engineCc'], 1600),
      powerHp: parseInt(json['powerHp'], 120),
    );
  }

  TrimFactsEntity toEntity() {
    return TrimFactsEntity(
      fuelType: fuelType,
      transmission: transmission,
      drivetrain: drivetrain,
      bodyStyle: bodyStyle,
      seats: seats,
      doors: doors,
      engineCc: engineCc,
      powerHp: powerHp,
    );
  }
}

class TrimMediaModel {
  final String url;
  final String tag;
  final bool isCover;
  final int width;
  final int height;

  const TrimMediaModel({
    required this.url,
    required this.tag,
    required this.isCover,
    required this.width,
    required this.height,
  });

  factory TrimMediaModel.fromJson(Map<String, dynamic> json) {
    return TrimMediaModel(
      url: json['url']?.toString() ?? '',
      tag: json['tag']?.toString() ?? 'exterior',
      isCover: json['isCover'] == true,
      width: json['width'] is int ? json['width'] as int : int.tryParse(json['width']?.toString() ?? '1200') ?? 1200,
      height: json['height'] is int ? json['height'] as int : int.tryParse(json['height']?.toString() ?? '800') ?? 800,
    );
  }

  TrimMediaEntity toEntity() {
    return TrimMediaEntity(
      url: url,
      tag: tag,
      isCover: isCover,
      width: width,
      height: height,
    );
  }
}
