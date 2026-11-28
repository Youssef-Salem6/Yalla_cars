import '../models/model_detail_model.dart';
import '../models/trim_detail_model.dart';

class ShowroomCarDetailMockData {
  static const Map<String, dynamic> opelKarlModelJson = {
    "data": {
      "id": "74d74491-4691-4641-bda3-3d723ced8b3c",
      "slug": "opel-karl",
      "name": "Karl",
      "bodyStyle": "sedan",
      "segment": "compact",
      "brand": {
        "slug": "opel",
        "name": "Opel"
      },
      "defaultTrimSlug": "opel-karl-2021-karl",
      "years": [
        {
          "id": "33a1c65e-d2b4-4296-bb85-9204a340202a",
          "year": 2021,
          "generationLabel": "Opel Karl",
          "cover": "https://img.7zap.com/images/oem/models/Opel_Karl.webp",
          "trims": [
            {
              "id": "d4c3c53c-5d46-4673-b8fe-f3bec7512b0b",
              "slug": "opel-karl-2021-karl",
              "name": "Karl",
              "msrp": "1308514",
              "currency": "EGP",
              "cover": "https://img.7zap.com/images/oem/models/Opel_Karl.webp"
            }
          ]
        }
      ],
      "comparisons": [
        {
          "id": "33f2e5a2-ecc7-408f-b88f-35956e0d1ee5",
          "href": "/gallery/compare?trims=opel-karl-2021-karl%2Copel-cascada-2019-cascada",
          "left": {
            "name": "Karl",
            "brandName": "Opel",
            "cover": "https://img.7zap.com/images/oem/models/Opel_Karl.webp",
            "year": 2021
          },
          "right": {
            "name": "Cascada",
            "brandName": "Opel",
            "cover": "https://img.7zap.com/images/oem/models/Opel_Cascada_W13.webp",
            "year": 2019
          }
        }
      ]
    }
  };

  static const Map<String, dynamic> opelKarlTrimJson = {
    "data": {
      "id": "d4c3c53c-5d46-4673-b8fe-f3bec7512b0b",
      "slug": "opel-karl-2021-karl",
      "name": "Karl",
      "description": "Karl trim, model year 2021",
      "year": 2021,
      "model": {
        "slug": "opel-karl",
        "name": "Karl"
      },
      "brand": {
        "slug": "opel",
        "name": "Opel"
      },
      "msrp": {
        "amount": "1308514",
        "currency": "EGP",
        "previousAmount": "1350000",
        "changedAt": "2026-11-24T04:09:29.413Z"
      },
      "msrpPreviousAmount": "1350000",
      "msrpChangedAt": "2026-11-24T04:09:29.413Z",
      "youtubeReview": {
        "videoId": "Y0tcDV_50hk",
        "title": "Toyota Corolla in-depth review | carwow",
        "watchUrl": "https://www.youtube.com/watch?v=Y0tcDV_50hk",
        "embedUrl": "https://www.youtube-nocookie.com/embed/Y0tcDV_50hk"
      },
      "facts": {
        "fuelType": "petrol",
        "transmission": "cvt",
        "drivetrain": "fwd",
        "bodyStyle": "sedan",
        "seats": 5,
        "doors": 4,
        "engineCc": 1600,
        "powerHp": 120
      },
      "displayGroups": {
        "powerHp": "performance",
        "engineCc": "performance",
        "fuelType": "performance",
        "transmission": "performance",
        "drivetrain": "performance",
        "seats": "dimensions",
        "doors": "dimensions"
      },
      "mediaSource": "year",
      "media": [
        {
          "url": "https://s1.cdn.autoevolution.com/images/gallery/OPEL-Karl-5443_6.jpg",
          "tag": "exterior",
          "isCover": true,
          "width": 1200,
          "height": 800
        },
        {
          "url": "https://s1.cdn.autoevolution.com/images/gallery/OPEL-Karl-5443_7.jpg",
          "tag": "exterior",
          "isCover": false,
          "width": 1200,
          "height": 800
        },
        {
          "url": "https://s1.cdn.autoevolution.com/images/gallery/OPEL-Karl-5443_8.jpg",
          "tag": "exterior",
          "isCover": false,
          "width": 1200,
          "height": 800
        },
        {
          "url": "https://s1.cdn.autoevolution.com/images/gallery/OPEL-Karl-5443_9.jpg",
          "tag": "exterior",
          "isCover": false,
          "width": 1200,
          "height": 800
        },
        {
          "url": "https://s1.cdn.autoevolution.com/images/gallery/OPEL-Karl-5443_10.jpg",
          "tag": "exterior",
          "isCover": false,
          "width": 1200,
          "height": 800
        },
        {
          "url": "https://s1.cdn.autoevolution.com/images/gallery/OPEL-Karl-5443_11.jpg",
          "tag": "exterior",
          "isCover": false,
          "width": 1200,
          "height": 800
        },
        {
          "url": "https://s1.cdn.autoevolution.com/images/gallery/OPEL-Karl-5443_1.jpg",
          "tag": "exterior",
          "isCover": false,
          "width": 1200,
          "height": 800
        },
        {
          "url": "https://s1.cdn.autoevolution.com/images/gallery/OPEL-Karl-5443_2.jpg",
          "tag": "exterior",
          "isCover": false,
          "width": 1200,
          "height": 800
        }
      ],
      "specs": [],
      "colors": [],
      "highlights": [],
      "marketFeatures": [],
      "listings": []
    }
  };

  static ModelDetailModel getModelFallback(String modelSlug) {
    if (modelSlug.contains('opel') || modelSlug.contains('karl')) {
      return ModelDetailModel.fromJson(opelKarlModelJson);
    }

    // Dynamic fallback for any other car clicked in showroom
    final parts = modelSlug.split('-');
    final brandPart = parts.isNotEmpty ? parts.first : 'yalla';
    final namePart = parts.length > 1 ? parts.sublist(1).join(' ') : modelSlug;
    final capitalizedBrand = brandPart.isEmpty ? 'Brand' : brandPart[0].toUpperCase() + brandPart.substring(1);
    final capitalizedName = namePart.isEmpty ? 'Model' : namePart[0].toUpperCase() + namePart.substring(1);

    return ModelDetailModel(
      id: 'mock-model-$modelSlug',
      slug: modelSlug,
      name: capitalizedName,
      bodyStyle: 'sedan',
      segment: 'luxury',
      brandSlug: brandPart,
      brandName: capitalizedBrand,
      defaultTrimSlug: '$modelSlug-2024-default',
      years: [
        ModelYearModel(
          id: 'year-2024-$modelSlug',
          year: 2024,
          generationLabel: '$capitalizedBrand $capitalizedName',
          cover: 'https://img.7zap.com/images/oem/models/Opel_Karl.webp',
          trims: [
            ModelTrimSummaryModel(
              id: 'trim-1-$modelSlug',
              slug: '$modelSlug-2024-default',
              name: 'Standard Edition',
              msrp: '2850000',
              currency: 'EGP',
              cover: 'https://img.7zap.com/images/oem/models/Opel_Karl.webp',
            ),
            ModelTrimSummaryModel(
              id: 'trim-2-$modelSlug',
              slug: '$modelSlug-2024-luxury',
              name: 'Luxury AMG Sport',
              msrp: '3450000',
              currency: 'EGP',
              cover: 'https://img.7zap.com/images/oem/models/Opel_Karl.webp',
            ),
          ],
        ),
      ],
      comparisons: [
        const ModelComparisonModel(
          id: 'comp-1',
          href: '/gallery/compare',
          left: ComparisonCarModel(
            name: 'Karl',
            brandName: 'Opel',
            cover: 'https://img.7zap.com/images/oem/models/Opel_Karl.webp',
            year: 2021,
          ),
          right: ComparisonCarModel(
            name: 'Cascada',
            brandName: 'Opel',
            cover: 'https://img.7zap.com/images/oem/models/Opel_Cascada_W13.webp',
            year: 2019,
          ),
        ),
      ],
    );
  }

  static TrimDetailModel getTrimFallback(String trimSlug) {
    if (trimSlug.contains('opel') || trimSlug.contains('karl')) {
      return TrimDetailModel.fromJson(opelKarlTrimJson);
    }

    final parts = trimSlug.split('-');
    final brandPart = parts.isNotEmpty ? parts.first : 'Brand';
    final capitalizedBrand = brandPart[0].toUpperCase() + brandPart.substring(1);

    return TrimDetailModel(
      id: 'mock-trim-$trimSlug',
      slug: trimSlug,
      name: 'Sport Edition',
      description: '$capitalizedBrand flagship luxury model with premium specifications',
      year: 2024,
      modelSlug: trimSlug,
      modelName: parts.length > 1 ? parts[1].toUpperCase() : 'Car',
      brandSlug: brandPart,
      brandName: capitalizedBrand,
      priceAmount: '2850000',
      priceCurrency: 'EGP',
      pricePreviousAmount: '3000000',
      priceChangedAt: DateTime.now(),
      youtubeReview: const TrimYoutubeReviewModel(
        videoId: 'Y0tcDV_50hk',
        title: 'Detailed In-Depth Review | carwow',
        watchUrl: 'https://www.youtube.com/watch?v=Y0tcDV_50hk',
        embedUrl: 'https://www.youtube-nocookie.com/embed/Y0tcDV_50hk',
      ),
      facts: const TrimFactsModel(
        fuelType: 'petrol',
        transmission: 'automatic',
        drivetrain: 'fwd',
        bodyStyle: 'sedan',
        seats: 5,
        doors: 4,
        engineCc: 2000,
        powerHp: 204,
      ),
      media: const [
        TrimMediaModel(
          url: 'https://s1.cdn.autoevolution.com/images/gallery/OPEL-Karl-5443_6.jpg',
          tag: 'exterior',
          isCover: true,
          width: 1200,
          height: 800,
        ),
        TrimMediaModel(
          url: 'https://s1.cdn.autoevolution.com/images/gallery/OPEL-Karl-5443_7.jpg',
          tag: 'exterior',
          isCover: false,
          width: 1200,
          height: 800,
        ),
        TrimMediaModel(
          url: 'https://s1.cdn.autoevolution.com/images/gallery/OPEL-Karl-5443_8.jpg',
          tag: 'exterior',
          isCover: false,
          width: 1200,
          height: 800,
        ),
        TrimMediaModel(
          url: 'https://s1.cdn.autoevolution.com/images/gallery/OPEL-Karl-5443_9.jpg',
          tag: 'exterior',
          isCover: false,
          width: 1200,
          height: 800,
        ),
      ],
    );
  }
}
