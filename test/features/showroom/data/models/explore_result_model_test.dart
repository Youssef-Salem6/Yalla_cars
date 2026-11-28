import 'package:flutter_test/flutter_test.dart';
import 'package:yalla_cars/features/showroom/data/models/explore_result_model.dart';

void main() {
  group('ExploreResultModel', () {
    final sampleJson = {
      'data': {
        'filters': {'bodyStyle': 'sedan', 'brand': 'volvo'},
        'conflict': false,
        'bodyStyles': [
          {
            'id': 'bf3fb098-9ff5-4f06-bcd9-807af009fb3d',
            'slug': 'coupe',
            'name': 'Coupes',
            'image': 'https://test.com/coupe.png',
            'modelCount': 10,
          },
        ],
        'brands': [
          {
            'id': '8585726f-d824-431c-83b8-4d5145e73d34',
            'slug': 'audi',
            'name': 'Audi',
            'logo': 'https://test.com/audi.png',
            'countryCode': 'DE',
            'modelCount': 10,
          },
        ],
        'models': [
          {
            'id': '74d74491-4691-4641-bda3-3d723ced8b3c',
            'slug': 'opel-karl',
            'name': 'Karl',
            'bodyStyle': 'sedan',
            'segment': 'compact',
            'cover': 'https://img.7zap.com/images/oem/models/Opel_Karl.webp',
            'brand': {
              'slug': 'opel',
              'name': 'Opel',
            },
          },
        ],
        'modelsMeta': {
          'mode': 'sample',
          'limit': 20,
          'totalMatching': 480,
          'returned': 1,
        },
      },
    };

    test('correctly deserializes full /gallery/explore payload', () {
      final model = ExploreResultModel.fromJson(sampleJson);

      expect(model.filters['bodyStyle'], 'sedan');
      expect(model.filters['brand'], 'volvo');
      expect(model.conflict, isFalse);
      expect(model.totalMatching, 480);
      expect(model.returned, 1);
      expect(model.mode, 'sample');

      expect(model.bodyStyles.length, 1);
      expect(model.bodyStyles.first.slug, 'coupe');
      expect(model.bodyStyles.first.modelCount, 10);
      expect(model.bodyStyles.first.name, 'كوبيه'); // Mapped Arabic

      expect(model.brands.length, 1);
      expect(model.brands.first.slug, 'audi');
      expect(model.brands.first.name, 'أودي'); // Mapped Arabic

      expect(model.models.length, 1);
      final car = model.models.first;
      expect(car.id, '74d74491-4691-4641-bda3-3d723ced8b3c');
      expect(car.brandSlug, 'opel');
      expect(car.brandName, 'أوبل');
      expect(car.nameEn, 'Opel Karl');
      expect(car.name, 'أوبل Karl');
      expect(car.bodyStyle, 'سيدان');
      expect(car.bodyStyleEn, 'Sedans');
      expect(car.cover, 'https://img.7zap.com/images/oem/models/Opel_Karl.webp');
      expect(car.price, greaterThan(0));
      expect(car.formattedPrice, contains('ج'));
    });
  });
}
