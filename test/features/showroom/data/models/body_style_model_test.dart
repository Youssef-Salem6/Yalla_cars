import 'package:flutter_test/flutter_test.dart';
import 'package:yalla_cars/features/showroom/data/models/body_style_model.dart';

void main() {
  group('BodyStyleModel JSON Deserialization', () {
    test('parses official api.yallacars.net response structure and preserves Hearst image URLs', () {
      final jsonResponse = {
        "data": [
          {
            "id": "7a322865-da64-4976-abc1-a39966667759",
            "slug": "convertible",
            "image": "https://hips.hearstapps.com/hmg-prod.s3.amazonaws.com/images/convertibles-1585158793.png?crop=1.00xw:0.502xh;0,0.258xh&resize=180:*",
            "name": "Convertibles"
          },
          {
            "id": "0422e83e-3d02-49db-aadc-154587b998b5",
            "slug": "coupe",
            "image": "https://hips.hearstapps.com/hmg-prod.s3.amazonaws.com/images/coupes-1585158793.png?crop=1.00xw:0.502xh;0,0.263xh&resize=180:*",
            "name": "Coupes"
          },
          {
            "id": "9bb9519b-b034-473d-8a52-192cc734a01a",
            "slug": "sedan",
            "image": "https://hips.hearstapps.com/hmg-prod.s3.amazonaws.com/images/sedans-1585158794.png?crop=1.00xw:0.502xh;0,0.260xh&resize=180:*",
            "name": "Sedans"
          },
          {
            "id": "ca5061d5-c802-4570-a999-d57bbed0c1ff",
            "slug": "suv",
            "image": "https://hips.hearstapps.com/hmg-prod.s3.amazonaws.com/images/suv-1585158794.png?crop=1.00xw:0.502xh;0,0.260xh&resize=180:*",
            "name": "SUVs"
          }
        ]
      };

      final items = (jsonResponse['data'] as List)
          .map((item) => BodyStyleModel.fromJson(item as Map<String, dynamic>))
          .toList();

      expect(items.length, 4);

      // Convertible
      expect(items[0].id, '7a322865-da64-4976-abc1-a39966667759');
      expect(items[0].slug, 'convertible');
      expect(items[0].nameEn, 'Convertibles');
      expect(items[0].name, 'كابريوليه');
      expect(items[0].image, contains('convertibles-1585158793.png'));

      // Coupe
      expect(items[1].slug, 'coupe');
      expect(items[1].nameEn, 'Coupes');
      expect(items[1].name, 'كوبيه');
      expect(items[1].image, contains('coupes-1585158793.png'));

      // Sedan
      expect(items[2].slug, 'sedan');
      expect(items[2].nameEn, 'Sedans');
      expect(items[2].name, 'سيدان');
      expect(items[2].image, contains('sedans-1585158794.png'));

      // SUV
      expect(items[3].slug, 'suv');
      expect(items[3].nameEn, 'SUVs');
      expect(items[3].name, 'دفع رباعي');
      expect(items[3].image, contains('suv-1585158794.png'));
    });
  });
}
