import 'package:equatable/equatable.dart';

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
  });

  /// Formatted full plate string (e.g., "س ق د 9821").
  String get plateNumber => '$plateLetters $plateNumbers';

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
    );
  }

  /// Full display title (e.g. "Hyundai Elantra 2022").
  String get displayName => '$make $model $year';

  /// Default mock vehicle matching the new official showcase screen.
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
    );
  }

  /// Default mock vehicle for demo / offline experience.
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
    );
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
      ];
}

