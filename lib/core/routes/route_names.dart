/// Centralized GoRouter paths and named route constants.
abstract final class RouteNames {
  // 5 Persistent Bottom Navigation Tabs
  static const String home = '/home';
  static const String showroom = '/showroom';
  static const String map = '/map';
  static const String garage = '/garage';
  static const String requests = '/requests';
  static const String profile = '/profile';

  // Auth
  static const String login = '/login';

  // Car Catalog & 3D Viewer
  static const String carCatalog = '/catalog';
  static const String carDetails = '/catalog/:carId';
  static const String carViewer3d = '/catalog/:carId/3d';
  static String carDetailsPath(String carId) => '/catalog/$carId';
  static String carViewer3dPath(String carId) => '/catalog/$carId/3d';

  // Marketplaces, SOS, Business Hub, Chat & AI Doctor
  static const String marketplaces = '/marketplaces';
  static const String towTruckSos = '/sos';
  static const String businessHub = '/business-hub';
  static const String chatList = '/chat';
  static const String chatRoom = '/chat/:roomId';
  static String chatRoomPath(String roomId) => '/chat/$roomId';
  static const String aiDoctor = '/ai-doctor';
}

