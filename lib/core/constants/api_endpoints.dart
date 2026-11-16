/// API base configuration and REST v1 routes for YallaCars backend.
abstract final class ApiEndpoints {
  static const String baseUrl = String.fromEnvironment(
    'API_BASE_URL',
    defaultValue: 'https://api.yallacars.eg/api/v1',
  );

  static const String wsBaseUrl = String.fromEnvironment(
    'WS_BASE_URL',
    defaultValue: 'wss://ws.yallacars.eg/v1',
  );

  static const Duration connectTimeout = Duration(seconds: 20);
  static const Duration receiveTimeout = Duration(seconds: 25);
  static const Duration sendTimeout = Duration(seconds: 25);

  // Auth
  static const String login = '/auth/login';
  static const String register = '/auth/register';
  static const String verifyOtp = '/auth/verify-otp';
  static const String refreshToken = '/auth/refresh';
  static const String profile = '/auth/me';

  // Car Catalog & 3D
  static const String carCatalog = '/catalog/cars';
  static String carDetails(String id) => '/catalog/cars/$id';

  // Map Services & Workshops
  static const String nearbyServices = '/map/services';
  static const String workshops = '/map/workshops';

  // Marketplaces
  static const String marketplaceCars = '/marketplaces/cars';
  static const String marketplaceSpareParts = '/marketplaces/spare-parts';
  static const String marketplaceRental = '/marketplaces/rentals';
  static const String marketplaceInstructors = '/marketplaces/instructors';

  // Tow Truck SOS
  static const String sosRequests = '/tow-truck/sos';
  static String sosBids(String requestId) => '/tow-truck/sos/$requestId/bids';
  static String sosTracking(String requestId) =>
      '/tow-truck/sos/$requestId/tracking';

  // Business Hub
  static const String merchantDashboard = '/business/dashboard';
  static const String merchantBranches = '/business/branches';
  static const String merchantStaff = '/business/staff';

  // Chat
  static const String chatRooms = '/chat/rooms';
  static String chatMessages(String roomId) => '/chat/rooms/$roomId/messages';

  // My Garage & AI Doctor
  static const String garageVehicles = '/garage/vehicles';
  static const String garageReminders = '/garage/reminders';
  static const String aiDoctorDiagnose = '/garage/ai-doctor/diagnose';
}

