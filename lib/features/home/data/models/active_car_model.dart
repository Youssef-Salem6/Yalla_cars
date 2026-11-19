import 'package:equatable/equatable.dart';
import '../../../../core/constants/app_assets.dart';

/// Data model representing the user's currently active vehicle on the dashboard.
class ActiveCarModel extends Equatable {
  final String id;
  final String make;
  final String model;
  final int year;
  final String plateLetters;
  final String plateNumbers;
  final int currentOdometer;
  final int nextOilOdometer;
  final double oilHealthPercent;
  final String? imageUrl;
  final String? model3dUrl;

  const ActiveCarModel({
    required this.id,
    required this.make,
    required this.model,
    required this.year,
    required this.plateLetters,
    required this.plateNumbers,
    required this.currentOdometer,
    required this.nextOilOdometer,
    required this.oilHealthPercent,
    this.imageUrl,
    this.model3dUrl,
  });

  /// Formatted full plate string (e.g., "س ق د 9821").
  String get plateNumber => '$plateLetters $plateNumbers';

  /// Effective 3D model asset path
  String get effective3dModel => model3dUrl ?? AppAssets.defaultCarModel3d;

  /// Remaining distance until next required oil change.
  int get distanceUntilOilChange {
    final remaining = nextOilOdometer - currentOdometer;
    return remaining > 0 ? remaining : 0;
  }

  /// Semantic health label based on oil health percentage.
  String get oilHealthStatusLabel {
    if (oilHealthPercent >= 0.75) return 'ممتاز';
    if (oilHealthPercent >= 0.40) return 'جيد';
    if (oilHealthPercent >= 0.20) return 'موصى بتغييره قريباً';
    return 'يحتاج تغيير فوري';
  }

  ActiveCarModel copyWith({
    String? id,
    String? make,
    String? model,
    int? year,
    String? plateLetters,
    String? plateNumbers,
    int? currentOdometer,
    int? nextOilOdometer,
    double? oilHealthPercent,
    String? imageUrl,
    String? model3dUrl,
  }) {
    return ActiveCarModel(
      id: id ?? this.id,
      make: make ?? this.make,
      model: model ?? this.model,
      year: year ?? this.year,
      plateLetters: plateLetters ?? this.plateLetters,
      plateNumbers: plateNumbers ?? this.plateNumbers,
      currentOdometer: currentOdometer ?? this.currentOdometer,
      nextOilOdometer: nextOilOdometer ?? this.nextOilOdometer,
      oilHealthPercent: oilHealthPercent ?? this.oilHealthPercent,
      imageUrl: imageUrl ?? this.imageUrl,
      model3dUrl: model3dUrl ?? this.model3dUrl,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'make': make,
      'model': model,
      'year': year,
      'plate_letters': plateLetters,
      'plate_numbers': plateNumbers,
      'current_odometer': currentOdometer,
      'next_oil_odometer': nextOilOdometer,
      'oil_health_percent': oilHealthPercent,
      'image_url': imageUrl,
      'model_3d_url': model3dUrl,
    };
  }

  factory ActiveCarModel.fromJson(Map<String, dynamic> json) {
    return ActiveCarModel(
      id: json['id'] as String? ?? 'car_active_1',
      make: json['make'] as String? ?? 'مرسيدس بنز',
      model: json['model'] as String? ?? 'C180 AMG',
      year: (json['year'] as num?)?.toInt() ?? 2023,
      plateLetters: json['plate_letters'] as String? ?? 'س ق د',
      plateNumbers: json['plate_numbers'] as String? ?? '9821',
      currentOdometer: (json['current_odometer'] as num?)?.toInt() ?? 42800,
      nextOilOdometer: (json['next_oil_odometer'] as num?)?.toInt() ?? 44000,
      oilHealthPercent: (json['oil_health_percent'] as num?)?.toDouble() ?? 0.85,
      imageUrl: json['image_url'] as String?,
      model3dUrl: json['model_3d_url'] as String?,
    );
  }

  /// Full display title (e.g. "Hyundai Elantra 2022").
  String get displayName => '$make $model $year';

  /// Default mock vehicle matching the new official showcase screen (Hyundai Elantra).
  factory ActiveCarModel.sampleHyundai() {
    return const ActiveCarModel(
      id: 'car_elantra_2022',
      make: 'Hyundai',
      model: 'Elantra',
      year: 2022,
      plateLetters: 'هـ ل ن',
      plateNumbers: '2022',
      currentOdometer: 32500,
      nextOilOdometer: 40000,
      oilHealthPercent: 0.90,
      imageUrl: 'assets/images/hyundai_elantra_showcase.png',
      model3dUrl: AppAssets.hyundaiElantra3d,
    );
  }

  /// Suzuki Swift 1.2 GLX
  factory ActiveCarModel.sampleSuzuki() {
    return const ActiveCarModel(
      id: 'car_suzuki_swift',
      make: 'Suzuki',
      model: 'Swift 1.2 GLX',
      year: 2022,
      plateLetters: 'س و ز',
      plateNumbers: '5544',
      currentOdometer: 28000,
      nextOilOdometer: 35000,
      oilHealthPercent: 0.85,
      model3dUrl: AppAssets.suzukiSwift3d,
    );
  }

  /// Dodge Challenger SRT Hellcat
  factory ActiveCarModel.sampleDodgeChallenger() {
    return const ActiveCarModel(
      id: 'car_dodge_challenger',
      make: 'Dodge',
      model: 'Challenger Hellcat',
      year: 2023,
      plateLetters: 'د و ج',
      plateNumbers: '7070',
      currentOdometer: 19000,
      nextOilOdometer: 25000,
      oilHealthPercent: 0.91,
      model3dUrl: AppAssets.dodgeChallengerHellcat3d,
    );
  }

  /// Dodge Charger SRT Hellcat
  factory ActiveCarModel.sampleDodgeCharger() {
    return const ActiveCarModel(
      id: 'car_dodge_charger',
      make: 'Dodge',
      model: 'Charger SRT',
      year: 2023,
      plateLetters: 'د و ج',
      plateNumbers: '7979',
      currentOdometer: 22000,
      nextOilOdometer: 30000,
      oilHealthPercent: 0.87,
      model3dUrl: AppAssets.dodgeChargerHellcat3d,
    );
  }

  /// Lamborghini Huracan STO (Blue Sports Car)
  factory ActiveCarModel.sampleLamborghini() {
    return const ActiveCarModel(
      id: 'car_lamborghini_huracan',
      make: 'Lamborghini',
      model: 'Huracan STO',
      year: 2023,
      plateLetters: 'ل م ب',
      plateNumbers: '1000',
      currentOdometer: 8500,
      nextOilOdometer: 15000,
      oilHealthPercent: 0.96,
      model3dUrl: AppAssets.lamborghiniHuracan3d,
    );
  }

  /// Default mock vehicle for demo / offline experience (Mercedes-Benz).
  factory ActiveCarModel.sample() {
    return const ActiveCarModel(
      id: 'car_active_default',
      make: 'مرسيدس بنز',
      model: 'C180 AMG',
      year: 2023,
      plateLetters: 'س ق د',
      plateNumbers: '9821',
      currentOdometer: 42800,
      nextOilOdometer: 44000,
      oilHealthPercent: 0.85,
      model3dUrl: AppAssets.sedanCar3d,
    );
  }

  /// Red Sports Car (Ferrari)
  factory ActiveCarModel.sampleFerrari() {
    return const ActiveCarModel(
      id: 'car_ferrari_red',
      make: 'Ferrari',
      model: 'F8 Tributo',
      year: 2024,
      plateLetters: 'ف ر ر',
      plateNumbers: '7777',
      currentOdometer: 14200,
      nextOilOdometer: 20000,
      oilHealthPercent: 0.92,
      model3dUrl: AppAssets.redSportsCar3d,
    );
  }

  /// Sports Car (Porsche 911 GT3)
  factory ActiveCarModel.samplePorsche() {
    return const ActiveCarModel(
      id: 'car_porsche_gt3',
      make: 'Porsche',
      model: '911 GT3',
      year: 2023,
      plateLetters: 'ب و ر',
      plateNumbers: '9110',
      currentOdometer: 18500,
      nextOilOdometer: 25000,
      oilHealthPercent: 0.88,
      model3dUrl: AppAssets.sportsCar3d,
    );
  }

  /// Police Patrol Cruiser
  factory ActiveCarModel.samplePolice() {
    return const ActiveCarModel(
      id: 'car_police_patrol',
      make: 'Police',
      model: 'Interceptor',
      year: 2023,
      plateLetters: 'ش ر ط',
      plateNumbers: '9999',
      currentOdometer: 54000,
      nextOilOdometer: 60000,
      oilHealthPercent: 0.80,
      model3dUrl: AppAssets.policeCar3d,
    );
  }

  /// Returns sample fleet covering all user's 3D models
  static List<ActiveCarModel> sampleFleet() {
    return [
      ActiveCarModel.sampleHyundai(),
      ActiveCarModel.sampleSuzuki(),
      ActiveCarModel.sampleDodgeChallenger(),
      ActiveCarModel.sampleDodgeCharger(),
      ActiveCarModel.sampleLamborghini(),
      ActiveCarModel.sample(),
      ActiveCarModel.sampleFerrari(),
      ActiveCarModel.samplePorsche(),
      ActiveCarModel.samplePolice(),
    ];
  }

  @override
  List<Object?> get props => [
        id,
        make,
        model,
        year,
        plateLetters,
        plateNumbers,
        currentOdometer,
        nextOilOdometer,
        oilHealthPercent,
        imageUrl,
        model3dUrl,
      ];
}
