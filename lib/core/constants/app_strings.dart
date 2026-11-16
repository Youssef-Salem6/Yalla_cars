/// Localization keys mapped to `assets/translations/ar.json` and `en.json`.
abstract final class AppStrings {
  static const String appName = 'app_name';
  static const String tagline = 'tagline';

  // Bottom Navigation Tabs
  static const String tabHome = 'tabs.home';
  static const String tabMap = 'tabs.map';
  static const String tabGarage = 'tabs.garage';
  static const String tabRequests = 'tabs.requests';
  static const String tabProfile = 'tabs.profile';

  // Common
  static const String loading = 'common.loading';
  static const String retry = 'common.retry';
  static const String cancel = 'common.cancel';
  static const String confirm = 'common.confirm';
  static const String save = 'common.save';
  static const String search = 'common.search';
  static const String seeAll = 'common.see_all';
  static const String egp = 'common.egp';
  static const String km = 'common.km';
  static const String errorGeneric = 'common.error_generic';
  static const String errorNetwork = 'common.error_network';
  static const String errorTimeout = 'common.error_timeout';
  static const String comingSoon = 'common.coming_soon';

  // Auth
  static const String login = 'auth.login';
  static const String register = 'auth.register';
  static const String logout = 'auth.logout';
  static const String phoneLabel = 'auth.phone_label';
  static const String phoneHint = 'auth.phone_hint';
  static const String emailLabel = 'auth.email_label';
  static const String emailHint = 'auth.email_hint';
  static const String passwordLabel = 'auth.password_label';
  static const String passwordHint = 'auth.password_hint';
  static const String confirmPasswordLabel = 'auth.confirm_password_label';
  static const String confirmPasswordHint = 'auth.confirm_password_hint';
  static const String fullNameLabel = 'auth.full_name_label';
  static const String fullNameHint = 'auth.full_name_hint';
  static const String forgotPassword = 'auth.forgot_password';
  static const String otpTitle = 'auth.otp_title';
  static const String welcomeBack = 'auth.welcome_back';
  static const String createAccountTitle = 'auth.create_account_title';
  static const String createAccountSubtitle = 'auth.create_account_subtitle';
  static const String loginSubtitle = 'auth.login_subtitle';
  static const String tabPhone = 'auth.tab_phone';
  static const String tabEmail = 'auth.tab_email';
  static const String orContinueWith = 'auth.or_continue_with';
  static const String signInWithGoogle = 'auth.sign_in_with_google';
  static const String signInWithMicrosoft = 'auth.sign_in_with_microsoft';
  static const String dontHaveAccount = 'auth.dont_have_account';
  static const String alreadyHaveAccount = 'auth.already_have_account';
  static const String termsNotice = 'auth.terms_notice';
  static const String enterPhoneTitle = 'auth.enter_phone_title';
  static const String enterPhoneDesc = 'auth.enter_phone_desc';
  static const String sendOtpBtn = 'auth.send_otp_btn';
  static const String otpVerificationTitle = 'auth.otp_verification_title';
  static const String otpSentTo = 'auth.otp_sent_to';
  static const String editNumber = 'auth.edit_number';
  static const String verifyAndContinue = 'auth.verify_and_continue';
  static const String resendCode = 'auth.resend_code';
  static const String resendCodeIn = 'auth.resend_code_in';
  static const String sec = 'auth.sec';
  static const String didntReceiveCode = 'auth.didnt_receive_code';
  static const String invalidOtp = 'auth.invalid_otp';
  static const String orLoginWith = 'auth.or_login_with';
  static const String switchToEmail = 'auth.switch_to_email';
  static const String switchToPhone = 'auth.switch_to_phone';
  static const String autoLoginHint = 'auth.auto_login_hint';

  // Home Dashboard
  static const String homeGreeting = 'home.greeting';
  static const String homeSearchHint = 'home.search_hint';
  static const String quickServices = 'home.quick_services';
  static const String carCatalog = 'home.car_catalog';
  static const String marketplaces = 'home.marketplaces';
  static const String towTruckSos = 'home.tow_truck_sos';
  static const String businessHub = 'home.business_hub';
  static const String aiDoctor = 'home.ai_doctor';
  static const String nearbyWorkshops = 'home.nearby_workshops';

  // Car Catalog
  static const String catalogTitle = 'catalog.title';
  static const String view3d = 'catalog.view_3d';
  static const String deepSpecs = 'catalog.deep_specs';
  static const String compare = 'catalog.compare';

  // Map Services
  static const String mapTitle = 'map.title';
  static const String workshops = 'map.workshops';
  static const String gasStations = 'map.gas_stations';
  static const String spareParts = 'map.spare_parts';
  static const String locateMe = 'map.locate_me';

  // Marketplaces
  static const String marketplacesTitle = 'marketplaces.title';
  static const String buySell = 'marketplaces.buy_sell';
  static const String marketplaceParts = 'marketplaces.spare_parts';
  static const String rental = 'marketplaces.rental';
  static const String instructors = 'marketplaces.instructors';

  // Tow Truck SOS
  static const String sosTitle = 'tow_truck.sos_title';
  static const String sosSubtitle = 'tow_truck.sos_subtitle';
  static const String requestNow = 'tow_truck.request_now';
  static const String activeBids = 'tow_truck.active_bids';
  static const String liveTracking = 'tow_truck.live_tracking';

  // My Garage
  static const String garageTitle = 'garage.title';
  static const String carHealth = 'garage.car_health';
  static const String reminders = 'garage.reminders';
  static const String garageAiDoctor = 'garage.ai_doctor';
  static const String smartTools = 'garage.smart_tools';

  // Requests
  static const String requestsTitle = 'requests.title';
  static const String bookings = 'requests.bookings';
  static const String sosHistory = 'requests.sos_history';

  // Business Hub
  static const String businessHubTitle = 'business_hub.title';
  static const String branches = 'business_hub.branches';
  static const String staffRoles = 'business_hub.staff_roles';
  static const String orders = 'business_hub.orders';

  // Chat
  static const String chatTitle = 'chat.title';
  static const String typeMessage = 'chat.type_message';
  static const String contextCard = 'chat.context_card';

  // Profile
  static const String profileTitle = 'profile.title';
  static const String language = 'profile.language';
  static const String darkMode = 'profile.dark_mode';
  static const String businessPortal = 'profile.business_portal';
  static const String chats = 'profile.chats';

  // Validation
  static const String validationRequired = 'validation.required';
  static const String validationInvalidEgyptPhone =
      'validation.invalid_egypt_phone';
  static const String validationInvalidEgyptPlate =
      'validation.invalid_egypt_plate';
  static const String validationInvalidEmail = 'validation.invalid_email';
  static const String validationInvalidPassword =
      'validation.invalid_password';
  static const String validationPasswordsDoNotMatch =
      'validation.passwords_do_not_match';
}

