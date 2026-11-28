import 'package:json_annotation/json_annotation.dart';
import '../../domain/entities/brand_entity.dart';

part 'brand_model.g.dart';

@JsonSerializable()
class BrandModel extends BrandEntity {
  const BrandModel({
    required super.id,
    required super.slug,
    required super.name,
    required super.nameEn,
    required super.logo,
    required super.countryCode,
    required super.modelCount,
  });

  static const Map<String, String> arabicNamesBySlug = {
    'abarth': 'أبارث',
    'alfa-romeo': 'ألفا روميو',
    'aston-martin': 'أستون مارتن',
    'audi': 'أودي',
    'bentley': 'بنتلي',
    'bmw': 'بي إم دبليو',
    'byd': 'بي واي دي',
    'cadillac': 'كاديلاك',
    'changan': 'شانجان',
    'chery': 'شيري',
    'chevrolet': 'شيفروليه',
    'chrysler': 'كرايسلر',
    'citroen': 'ستروين',
    'cupra': 'كوبرا',
    'dacia': 'داسيا',
    'dodge': 'دوج',
    'ds': 'دي إس',
    'ferrari': 'فيراري',
    'fiat': 'فيات',
    'ford': 'فورد',
    'gaz': 'غاز',
    'geely': 'جيلي',
    'genesis': 'جينيسيس',
    'gmc': 'جي إم سي',
    'haval': 'هافال',
    'honda': 'هوندا',
    'hyundai': 'هيونداي',
    'infiniti': 'إنفينيتي',
    'jaguar': 'جاكوار',
    'jeep': 'جيب',
    'kia': 'كيا',
    'lamborghini': 'لامبورجيني',
    'land-rover': 'لاند روفر',
    'lexus': 'لكزس',
    'lincoln': 'لينكولن',
    'maserati': 'مازيراتي',
    'mazda': 'مازدا',
    'mercedes': 'مرسيدس',
    'mercedes-benz': 'مرسيدس',
    'mg': 'إم جي',
    'mini': 'ميني',
    'mitsubishi': 'ميتسوبيشي',
    'nissan': 'نيسان',
    'opel': 'أوبل',
    'peugeot': 'بيجو',
    'plymouth': 'بليموث',
    'porsche': 'بورشه',
    'ram': 'رام',
    'renault': 'رينو',
    'rolls-royce': 'رولز رويس',
    'seat': 'سيات',
    'skoda': 'سكودا',
    'subaru': 'سوبارو',
    'suzuki': 'سوزوكي',
    'tesla': 'تسلا',
    'toyota': 'تويوتا',
    'volkswagen': 'فولكس فاجن',
    'volvo': 'فولفو',
  };

  factory BrandModel.fromJson(Map<String, dynamic> json) =>
      _$BrandModelFromJson(json);

  Map<String, dynamic> toJson() => _$BrandModelToJson(this);

  factory BrandModel.fromEntity(BrandEntity entity) {
    return BrandModel(
      id: entity.id,
      slug: entity.slug,
      name: entity.name,
      nameEn: entity.nameEn,
      logo: entity.logo,
      countryCode: entity.countryCode,
      modelCount: entity.modelCount,
    );
  }
}
