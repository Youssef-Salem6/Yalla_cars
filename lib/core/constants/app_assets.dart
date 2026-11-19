/// Asset directory and file path constants for YallaCars.
abstract final class AppAssets {
  static const String translationsPath = 'assets/translations';

  // Base Folders
  static const String _images = 'assets/images';
  static const String _icons = 'assets/icons';
  static const String _svg = 'assets/svg';
  static const String _logos = 'assets/logos';
  static const String _models3d = 'assets/3d';
  static const String _sounds = 'assets/sounds';

  // Images & Logos
  static const String logo = '$_images/yalla_cars_logo.png';
  static const String placeholderCar = '$_images/car_placeholder.png';

  /// Logo for Light Mode (Dark Navy letters for light background)
  static const String logoDarkForLightMode = '$_logos/Dark-logo.svg';

  /// Logo for Dark Mode (White letters for dark background)
  static const String logoLightForDarkMode = '$_logos/Light-logo.svg';

  // Icons & SVGs
  static const String iconTowTruck = '$_svg/tow_truck.svg';
  static const String iconWorkshop = '$_svg/workshop.svg';
  static const String iconAiDoctor = '$_svg/ai_doctor.svg';
  static const String iconCar3d = '$_icons/car_3d.png';
  static const String errorIllustration = '$_icons/error.svg';
  static const String loadingIllustration = '$_icons/loading.svg';
  static const String iconGoogle = '$_icons/google.svg';
  static const String iconMicrosoft = '$_icons/microsoft.svg';

  // 3D Models (.glb)
  static const String defaultCarModel3d =
      '$_models3d/2021_hyundai_elantra.glb';
  static const String hyundaiElantra3d =
      '$_models3d/2021_hyundai_elantra.glb';
  static const String suzukiSwift3d =
      '$_models3d/2022_suzuki_swift_1.2_glx.glb';
  static const String dodgeChallengerHellcat3d =
      '$_models3d/dodge_challenger_srt_hellcat.glb';
  static const String dodgeChargerHellcat3d =
      '$_models3d/dodge_charger_srt_hellcat__high_quality.glb';
  static const String lamborghiniHuracan3d =
      '$_models3d/3d-blue-lamborghini-huracan-sto-sports-car.glb';
  static const String sedanCar3d =
      '$_models3d/3d-car.glb';
  static const String redSportsCar3d =
      '$_models3d/3d-red-sports-car.glb';
  static const String sportsCar3d =
      '$_models3d/3d-sports-car.glb';
  static const String policeCar3d =
      '$_models3d/3d-toy-police-car.glb';

  // Sounds & Audio Alerts
  static const String soundNotification = '$_sounds/notification_sound.mp3';
}

