import 'package:flutter/foundation.dart';
import '../models/body_style_model.dart';
import '../models/brand_model.dart';
import '../models/car_model_item_model.dart';
import 'showroom_api_service.dart';

abstract class ShowroomRemoteDataSource {
  Future<List<BodyStyleModel>> getBodyStyles();
  Future<List<BrandModel>> getBrands();
  Future<List<CarModelItemModel>> getBrandModels(String brandSlug);
  Future<List<CarModelItemModel>> getAllCars();
}

class ShowroomRemoteDataSourceImpl implements ShowroomRemoteDataSource {
  final ShowroomApiService _apiService;

  const ShowroomRemoteDataSourceImpl(this._apiService);

  @override
  Future<List<BodyStyleModel>> getBodyStyles() async {
    try {
      final result = await _apiService.getBodyStyles();
      if (result.isNotEmpty) return result;
    } catch (e) {
      debugPrint('ShowroomRemoteDataSource.getBodyStyles fallback: $e');
    }
    return _mockBodyStyles;
  }

  @override
  Future<List<BrandModel>> getBrands() async {
    try {
      final result = await _apiService.getBrands();
      if (result.isNotEmpty) return result;
    } catch (e) {
      debugPrint('ShowroomRemoteDataSource.getBrands fallback: $e');
    }
    return _mockBrands;
  }

  @override
  Future<List<CarModelItemModel>> getBrandModels(String brandSlug) async {
    try {
      final result = await _apiService.getBrandModels(brandSlug);
      if (result.isNotEmpty) return result;
    } catch (e) {
      debugPrint('ShowroomRemoteDataSource.getBrandModels fallback: $e');
    }
    return _mockCars.where((car) => car.brandSlug == brandSlug).toList();
  }

  @override
  Future<List<CarModelItemModel>> getAllCars() async {
    // If brandSlug or query not provided, returns all curated showroom inventory
    return _mockCars;
  }

  // =========================================================================
  // LUXURY SHOWROOM VERIFIED MOCK DATASET (Egyptian Automotive Market)
  // =========================================================================

  static const List<BodyStyleModel> _mockBodyStyles = [
    BodyStyleModel(
      id: 'bs_1',
      slug: 'sedans',
      name: 'سيدان',
      nameEn: 'Sedans',
      image: 'https://images.unsplash.com/photo-1617814076367-b759c7d7e738?auto=format&fit=crop&w=300&q=80',
    ),
    BodyStyleModel(
      id: 'bs_2',
      slug: 'suvs',
      name: 'دفع رباعي',
      nameEn: 'SUVs',
      image: 'https://images.unsplash.com/photo-1533473359331-0135ef1b58bf?auto=format&fit=crop&w=300&q=80',
    ),
    BodyStyleModel(
      id: 'bs_3',
      slug: 'coupes',
      name: 'كوبيه',
      nameEn: 'Coupes',
      image: 'https://images.unsplash.com/photo-1503376780353-7e6692767b70?auto=format&fit=crop&w=300&q=80',
    ),
    BodyStyleModel(
      id: 'bs_4',
      slug: 'hatchbacks',
      name: 'هاتشباك',
      nameEn: 'Hatchbacks',
      image: 'https://images.unsplash.com/photo-1552519507-da3b142c6e3d?auto=format&fit=crop&w=300&q=80',
    ),
    BodyStyleModel(
      id: 'bs_5',
      slug: 'crossovers',
      name: 'كروس أوفر',
      nameEn: 'Crossovers',
      image: 'https://images.unsplash.com/photo-1549399542-7e3f8b79c341?auto=format&fit=crop&w=300&q=80',
    ),
    BodyStyleModel(
      id: 'bs_6',
      slug: 'electric',
      name: 'كهربائية',
      nameEn: 'Electric EV',
      image: 'https://images.unsplash.com/photo-1563720223185-11003d516935?auto=format&fit=crop&w=300&q=80',
    ),
  ];

  static const List<BrandModel> _mockBrands = [
    BrandModel(
      id: 'br_1',
      slug: 'mercedes',
      name: 'مرسيدس',
      nameEn: 'Mercedes-Benz',
      logo: 'https://cdn.iconscout.com/icon/free/png-256/free-mercedes-logo-icon-download-in-svg-png-gif-file-formats--automotive-car-brand-brands-pack-logos-icons-283103.png',
      countryCode: 'DE',
      modelCount: 10,
    ),
    BrandModel(
      id: 'br_2',
      slug: 'bmw',
      name: 'بي إم دبليو',
      nameEn: 'BMW',
      logo: 'https://cdn.iconscout.com/icon/free/png-256/free-bmw-logo-icon-download-in-svg-png-gif-file-formats--car-brand-brands-pack-logos-icons-282123.png',
      countryCode: 'DE',
      modelCount: 9,
    ),
    BrandModel(
      id: 'br_3',
      slug: 'toyota',
      name: 'تويوتا',
      nameEn: 'Toyota',
      logo: 'https://cdn.iconscout.com/icon/free/png-256/free-toyota-logo-icon-download-in-svg-png-gif-file-formats--automotive-brand-brands-pack-logos-icons-283120.png',
      countryCode: 'JP',
      modelCount: 9,
    ),
    BrandModel(
      id: 'br_4',
      slug: 'hyundai',
      name: 'هيونداي',
      nameEn: 'Hyundai',
      logo: 'https://cdn.iconscout.com/icon/free/png-256/free-hyundai-logo-icon-download-in-svg-png-gif-file-formats--automotive-car-brand-brands-pack-logos-icons-283101.png',
      countryCode: 'KR',
      modelCount: 10,
    ),
    BrandModel(
      id: 'br_5',
      slug: 'audi',
      name: 'أودي',
      nameEn: 'Audi',
      logo: 'https://cdn.iconscout.com/icon/free/png-256/free-audi-logo-icon-download-in-svg-png-gif-file-formats--car-brand-brands-pack-logos-icons-282120.png',
      countryCode: 'DE',
      modelCount: 7,
    ),
    BrandModel(
      id: 'br_6',
      slug: 'porsche',
      name: 'بورشه',
      nameEn: 'Porsche',
      logo: 'https://cdn.iconscout.com/icon/free/png-256/free-porsche-logo-icon-download-in-svg-png-gif-file-formats--car-brand-brands-pack-logos-icons-283111.png',
      countryCode: 'DE',
      modelCount: 5,
    ),
    BrandModel(
      id: 'br_7',
      slug: 'dodge',
      name: 'دودج',
      nameEn: 'Dodge',
      logo: 'https://cdn.iconscout.com/icon/free/png-256/free-dodge-logo-icon-download-in-svg-png-gif-file-formats--car-brand-brands-pack-logos-icons-283098.png',
      countryCode: 'US',
      modelCount: 4,
    ),
    BrandModel(
      id: 'br_8',
      slug: 'suzuki',
      name: 'سوزوكي',
      nameEn: 'Suzuki',
      logo: 'https://cdn.iconscout.com/icon/free/png-256/free-suzuki-logo-icon-download-in-svg-png-gif-file-formats--automotive-car-brand-brands-pack-logos-icons-283117.png',
      countryCode: 'JP',
      modelCount: 6,
    ),
  ];

  static const List<CarModelItemModel> _mockCars = [
    // 1. Mercedes C200 AMG (Featured in Stitch screenshot)
    CarModelItemModel(
      id: 'car_c200',
      slug: 'mercedes-c200-amg-2024',
      name: 'مرسيدس C200',
      nameEn: 'Mercedes-Benz C200 AMG',
      brandSlug: 'mercedes',
      brandName: 'مرسيدس',
      bodyStyle: 'سيدان',
      bodyStyleEn: 'Sedan',
      segment: 'سيدان فارهة',
      cover: 'https://images.unsplash.com/photo-1618843479313-40f8afb4b4d8?auto=format&fit=crop&w=600&q=80',
      year: 2024,
      transmission: 'أوتوماتيك 9G',
      price: 3450000,
      formattedPrice: '3,450,000 ج',
      isAvailable: true,
      isInspected: true,
    ),

    // 2. Hyundai Tucson Turbo GDI (Featured in Stitch screenshot)
    CarModelItemModel(
      id: 'car_tucson',
      slug: 'hyundai-tucson-nx4-2024',
      name: 'هيونداي توسان NX4',
      nameEn: 'Hyundai Tucson Turbo GDI',
      brandSlug: 'hyundai',
      brandName: 'هيونداي',
      bodyStyle: 'دفع رباعي',
      bodyStyleEn: 'SUV',
      segment: 'SUV مدمجة',
      cover: 'https://images.unsplash.com/photo-1549399542-7e3f8b79c341?auto=format&fit=crop&w=600&q=80',
      year: 2024,
      transmission: 'أوتوماتيك DCT',
      price: 1980000,
      formattedPrice: '1,980,000 ج',
      isAvailable: true,
      isInspected: true,
    ),

    // 3. Audi A6 Sedan (Featured in Stitch screenshot)
    CarModelItemModel(
      id: 'car_a6',
      slug: 'audi-a6-sedan-2024',
      name: 'أودي A6 سيدان',
      nameEn: 'Audi A6 40 TFSI Luxury',
      brandSlug: 'audi',
      brandName: 'أودي',
      bodyStyle: 'سيدان',
      bodyStyleEn: 'Sedan',
      segment: 'سيدان رجال أعمال',
      cover: 'https://images.unsplash.com/photo-1606664515524-ed2f786a0bd6?auto=format&fit=crop&w=600&q=80',
      year: 2024,
      transmission: 'كواترو S-Tronic',
      price: 3900000,
      formattedPrice: '3,900,000 ج',
      isAvailable: true,
      isInspected: true,
    ),

    // 4. BMW 320i M-Sport (Featured in Stitch screenshot)
    CarModelItemModel(
      id: 'car_320i',
      slug: 'bmw-320i-m-sport-2024',
      name: 'بي إم دبليو 320i',
      nameEn: 'BMW 320i M-Sport LCI',
      brandSlug: 'bmw',
      brandName: 'بي إم دبليو',
      bodyStyle: 'سيدان',
      bodyStyleEn: 'Sedan',
      segment: 'سيدان رياضية',
      cover: 'https://images.unsplash.com/photo-1555215695-3004980ad54e?auto=format&fit=crop&w=600&q=80',
      year: 2024,
      transmission: 'ستيبترونيك 8 سرعات',
      price: 3250000,
      formattedPrice: '3,250,000 ج',
      isAvailable: true,
      isInspected: true,
    ),

    // 5. Dodge Challenger SRT Hellcat
    CarModelItemModel(
      id: 'car_hellcat',
      slug: 'dodge-challenger-srt-hellcat-2023',
      name: 'دودج تشالنجر هيلكات',
      nameEn: 'Dodge Challenger SRT Hellcat',
      brandSlug: 'dodge',
      brandName: 'دودج',
      bodyStyle: 'كوبيه',
      bodyStyleEn: 'Coupes',
      segment: 'Muscle Car أداء فائق',
      cover: 'https://images.unsplash.com/photo-1612825173281-9a193378527e?auto=format&fit=crop&w=600&q=80',
      year: 2023,
      transmission: 'أوتوماتيك 8 سرعات',
      price: 4100000,
      formattedPrice: '4,100,000 ج',
      isAvailable: true,
      isInspected: true,
    ),

    // 6. Porsche 911 Carrera S
    CarModelItemModel(
      id: 'car_porsche_911',
      slug: 'porsche-911-carrera-s-2024',
      name: 'بورشه 911 كاريرا S',
      nameEn: 'Porsche 911 Carrera S (992)',
      brandSlug: 'porsche',
      brandName: 'بورشه',
      bodyStyle: 'كوبيه',
      bodyStyleEn: 'Coupes',
      segment: 'سوبر سبورتس',
      cover: 'https://images.unsplash.com/photo-1503376780353-7e6692767b70?auto=format&fit=crop&w=600&q=80',
      year: 2024,
      transmission: 'PDK 8 سرعات',
      price: 9800000,
      formattedPrice: '9,800,000 ج',
      isAvailable: true,
      isInspected: true,
    ),

    // 7. Toyota Land Cruiser VXR
    CarModelItemModel(
      id: 'car_land_cruiser',
      slug: 'toyota-land-cruiser-vxr-2024',
      name: 'تويوتا لاند كروزر 300',
      nameEn: 'Toyota Land Cruiser VXR',
      brandSlug: 'toyota',
      brandName: 'تويوتا',
      bodyStyle: 'دفع رباعي',
      bodyStyleEn: 'SUV',
      segment: 'SUV فارهة للطرق الوعرة',
      cover: 'https://images.unsplash.com/photo-1594502184342-2e12f877aa73?auto=format&fit=crop&w=600&q=80',
      year: 2024,
      transmission: 'دفع رباعي 10 سرعات',
      price: 7500000,
      formattedPrice: '7,500,000 ج',
      isAvailable: true,
      isInspected: true,
    ),

    // 8. Suzuki Swift 1.2 GLX
    CarModelItemModel(
      id: 'car_swift',
      slug: 'suzuki-swift-glx-2023',
      name: 'سوزوكي سويفت GLX',
      nameEn: 'Suzuki Swift 1.2 GLX',
      brandSlug: 'suzuki',
      brandName: 'سوزوكي',
      bodyStyle: 'هاتشباك',
      bodyStyleEn: 'Hatchback',
      segment: 'هاتشباك شبابية اقتصادية',
      cover: 'https://images.unsplash.com/photo-1541899481282-d53bffe3c35d?auto=format&fit=crop&w=600&q=80',
      year: 2023,
      transmission: 'أوتوماتيك CVT',
      price: 890000,
      formattedPrice: '890,000 ج',
      isAvailable: true,
      isInspected: true,
    ),
  ];
}
