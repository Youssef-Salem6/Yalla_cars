import 'package:equatable/equatable.dart';

class TrimDetailEntity extends Equatable {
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
  final TrimYoutubeReviewEntity? youtubeReview;
  final TrimFactsEntity facts;
  final List<TrimMediaEntity> media;
  final List<dynamic> colors;
  final List<dynamic> specs;
  final List<dynamic> highlights;
  final List<dynamic> marketFeatures;
  final List<dynamic> listings;

  const TrimDetailEntity({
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

  @override
  List<Object?> get props => [
        id,
        slug,
        name,
        description,
        year,
        modelSlug,
        modelName,
        brandSlug,
        brandName,
        priceAmount,
        priceCurrency,
        pricePreviousAmount,
        priceChangedAt,
        youtubeReview,
        facts,
        media,
        colors,
        specs,
        highlights,
        marketFeatures,
        listings,
      ];
}

class TrimYoutubeReviewEntity extends Equatable {
  final String videoId;
  final String title;
  final String watchUrl;
  final String embedUrl;

  const TrimYoutubeReviewEntity({
    required this.videoId,
    required this.title,
    required this.watchUrl,
    required this.embedUrl,
  });

  @override
  List<Object?> get props => [videoId, title, watchUrl, embedUrl];
}

class TrimFactsEntity extends Equatable {
  final String fuelType;
  final String transmission;
  final String drivetrain;
  final String bodyStyle;
  final int seats;
  final int doors;
  final int engineCc;
  final int powerHp;

  const TrimFactsEntity({
    required this.fuelType,
    required this.transmission,
    required this.drivetrain,
    required this.bodyStyle,
    required this.seats,
    required this.doors,
    required this.engineCc,
    required this.powerHp,
  });

  @override
  List<Object?> get props => [
        fuelType,
        transmission,
        drivetrain,
        bodyStyle,
        seats,
        doors,
        engineCc,
        powerHp,
      ];
}

class TrimMediaEntity extends Equatable {
  final String url;
  final String tag;
  final bool isCover;
  final int width;
  final int height;

  const TrimMediaEntity({
    required this.url,
    required this.tag,
    required this.isCover,
    required this.width,
    required this.height,
  });

  @override
  List<Object?> get props => [url, tag, isCover, width, height];
}
