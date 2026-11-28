import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../features/auth/data/datasources/auth_remote_datasource.dart';
import '../../features/auth/data/repositories/auth_repository_impl.dart';
import '../../features/auth/domain/repositories/auth_repository.dart';
import '../../features/auth/domain/usecases/login_usecase.dart';
import '../../features/auth/presentation/cubit/auth_cubit.dart';
import '../../features/business_hub/data/datasources/business_hub_remote_datasource.dart';
import '../../features/business_hub/data/repositories/business_hub_repository_impl.dart';
import '../../features/business_hub/domain/repositories/business_hub_repository.dart';
import '../../features/business_hub/domain/usecases/get_merchant_branches_usecase.dart';
import '../../features/business_hub/presentation/cubit/business_hub_cubit.dart';
import '../../features/car_catalog/data/datasources/car_catalog_remote_datasource.dart';
import '../../features/car_catalog/data/repositories/car_catalog_repository_impl.dart';
import '../../features/car_catalog/domain/repositories/car_catalog_repository.dart';
import '../../features/car_catalog/domain/usecases/get_car_catalog_usecase.dart';
import '../../features/car_catalog/presentation/cubit/car_catalog_cubit.dart';
import '../../features/chat/data/datasources/chat_remote_datasource.dart';
import '../../features/chat/data/repositories/chat_repository_impl.dart';
import '../../features/chat/domain/repositories/chat_repository.dart';
import '../../features/chat/domain/usecases/get_chat_rooms_usecase.dart';
import '../../features/chat/presentation/cubit/chat_cubit.dart';
import '../../features/home/presentation/cubit/home_cubit.dart';
import '../../features/map_services/data/datasources/map_services_remote_datasource.dart';
import '../../features/map_services/data/repositories/map_services_repository_impl.dart';
import '../../features/map_services/domain/repositories/map_services_repository.dart';
import '../../features/map_services/domain/usecases/get_nearby_services_usecase.dart';
import '../../features/map_services/presentation/cubit/map_services_cubit.dart';
import '../../features/marketplaces/data/datasources/marketplaces_remote_datasource.dart';
import '../../features/marketplaces/data/repositories/marketplaces_repository_impl.dart';
import '../../features/marketplaces/domain/repositories/marketplaces_repository.dart';
import '../../features/marketplaces/domain/usecases/get_listings_usecase.dart';
import '../../features/marketplaces/presentation/cubit/marketplaces_cubit.dart';
import '../../features/my_garage/data/datasources/my_garage_remote_datasource.dart';
import '../../features/my_garage/data/repositories/my_garage_repository_impl.dart';
import '../../features/my_garage/domain/repositories/my_garage_repository.dart';
import '../../features/my_garage/domain/usecases/get_garage_vehicles_usecase.dart';
import '../../features/my_garage/presentation/cubit/my_garage_cubit.dart';
import '../../features/showroom/data/datasources/showroom_api_service.dart';
import '../../features/showroom/data/datasources/showroom_remote_datasource.dart';
import '../../features/showroom/data/repositories/showroom_repository_impl.dart';
import '../../features/showroom/domain/repositories/showroom_repository.dart';
import '../../features/showroom/domain/usecases/get_body_styles_usecase.dart';
import '../../features/showroom/domain/usecases/get_brands_usecase.dart';
import '../../features/showroom/domain/usecases/get_brand_models_usecase.dart';
import '../../features/showroom/domain/usecases/get_explore_usecase.dart';
import '../../features/showroom/domain/usecases/get_model_details_usecase.dart';
import '../../features/showroom/domain/usecases/get_showroom_cars_usecase.dart';
import '../../features/showroom/domain/usecases/get_trim_details_usecase.dart';
import '../../features/showroom/presentation/cubit/car_details_cubit.dart';
import '../../features/showroom/presentation/cubit/showroom_cubit.dart';
import '../../features/tow_truck/data/datasources/tow_truck_remote_datasource.dart';
import '../../features/tow_truck/data/repositories/tow_truck_repository_impl.dart';
import '../../features/tow_truck/domain/repositories/tow_truck_repository.dart';
import '../../features/tow_truck/domain/usecases/create_sos_request_usecase.dart';
import '../../features/tow_truck/presentation/cubit/tow_truck_cubit.dart';
import '../network/dio_client.dart';
import '../network/network_info.dart';
import '../services/location_service.dart';
import '../services/notification_audio_service.dart';
import '../theme/theme_cubit.dart';

final GetIt sl = GetIt.instance;

/// Initializes GetIt dependency injection across core and all 8 feature modules.
Future<void> initServiceLocator({SharedPreferences? sharedPreferences}) async {
  if (sl.isRegistered<DioClient>()) return;

  // Core Externals
  final prefs = sharedPreferences ?? await SharedPreferences.getInstance();
  sl.registerLazySingleton<SharedPreferences>(() => prefs);
  sl.registerLazySingleton<FlutterSecureStorage>(
    () => const FlutterSecureStorage(),
  );
  sl.registerLazySingleton<Connectivity>(() => Connectivity());

  // Core Services & Cubits
  sl.registerLazySingleton<NetworkInfo>(() => NetworkInfoImpl(sl()));
  sl.registerLazySingleton<DioClient>(
    () => DioClient(secureStorage: sl()),
  );
  sl.registerLazySingleton<NotificationAudioService>(
    () => NotificationAudioService(),
  );
  sl.registerLazySingleton<LocationService>(
    () => LocationService(sl<SharedPreferences>()),
  );
  sl.registerLazySingleton<ThemeCubit>(() => ThemeCubit(sl()));

  // Feature Registrations
  _registerAuth();
  _registerCarCatalog();
  _registerMapServices();
  _registerMarketplaces();
  _registerTowTruck();
  _registerBusinessHub();
  _registerChat();
  _registerMyGarage();
  _registerHome();
  _registerShowroom();
}

void _registerShowroom() {
  sl
    ..registerLazySingleton<ShowroomApiService>(
      () => ShowroomApiService(sl<DioClient>().dio),
    )
    ..registerLazySingleton<ShowroomRemoteDataSource>(
      () => ShowroomRemoteDataSourceImpl(sl()),
    )
    ..registerLazySingleton<ShowroomRepository>(
      () => ShowroomRepositoryImpl(sl()),
    )
    ..registerLazySingleton(() => GetExploreUseCase(sl()))
    ..registerLazySingleton(() => GetBodyStylesUseCase(sl()))
    ..registerLazySingleton(() => GetBrandsUseCase(sl()))
    ..registerLazySingleton(() => GetBrandModelsUseCase(sl()))
    ..registerLazySingleton(() => GetShowroomCarsUseCase(sl()))
    ..registerLazySingleton(() => GetModelDetailsUseCase(sl()))
    ..registerLazySingleton(() => GetTrimDetailsUseCase(sl()))
    ..registerFactory(
      () => ShowroomCubit(
        getExploreUseCase: sl(),
        getBodyStylesUseCase: sl(),
        getBrandsUseCase: sl(),
        getShowroomCarsUseCase: sl(),
      ),
    )
    ..registerFactory(
      () => CarDetailsCubit(
        getModelDetailsUseCase: sl(),
        getTrimDetailsUseCase: sl(),
      ),
    );
}

void _registerAuth() {
  sl
    ..registerLazySingleton<AuthApiService>(
      () => AuthApiService(sl<DioClient>().dio),
    )
    ..registerLazySingleton<AuthRemoteDataSource>(
      () => AuthRemoteDataSourceImpl(sl()),
    )
    ..registerLazySingleton<AuthRepository>(
      () => AuthRepositoryImpl(
        remoteDataSource: sl(),
        networkInfo: sl(),
        secureStorage: sl(),
      ),
    )
    ..registerLazySingleton(() => RequestOtpUseCase(sl()))
    ..registerLazySingleton(() => VerifyOtpUseCase(sl()))
    ..registerFactory(
      () => AuthCubit(
        requestOtpUseCase: sl(),
        verifyOtpUseCase: sl(),
        authRepository: sl(),
      ),
    );
}

void _registerCarCatalog() {
  sl
    ..registerLazySingleton<CarCatalogApiService>(
      () => CarCatalogApiService(sl<DioClient>().dio),
    )
    ..registerLazySingleton<CarCatalogRemoteDataSource>(
      () => CarCatalogRemoteDataSourceImpl(sl()),
    )
    ..registerLazySingleton<CarCatalogRepository>(
      () => CarCatalogRepositoryImpl(
        remoteDataSource: sl(),
        networkInfo: sl(),
      ),
    )
    ..registerLazySingleton(() => GetCarCatalogUseCase(sl()))
    ..registerLazySingleton(() => GetCarDetailsUseCase(sl()))
    ..registerFactory(
      () => CarCatalogCubit(
        getCarCatalogUseCase: sl(),
        getCarDetailsUseCase: sl(),
      ),
    );
}

void _registerMapServices() {
  sl
    ..registerLazySingleton<MapServicesRemoteDataSource>(
      () => MapServicesRemoteDataSourceImpl(sl()),
    )
    ..registerLazySingleton<MapServicesRepository>(
      () => MapServicesRepositoryImpl(
        remoteDataSource: sl(),
        networkInfo: sl(),
      ),
    )
    ..registerLazySingleton(() => GetNearbyServicesUseCase(sl()))
    ..registerFactory(() => MapServicesCubit(sl()));
}

void _registerMarketplaces() {
  sl
    ..registerLazySingleton<MarketplacesRemoteDataSource>(
      () => MarketplacesRemoteDataSourceImpl(sl()),
    )
    ..registerLazySingleton<MarketplacesRepository>(
      () => MarketplacesRepositoryImpl(
        remoteDataSource: sl(),
        networkInfo: sl(),
      ),
    )
    ..registerLazySingleton(() => GetMarketplaceListingsUseCase(sl()))
    ..registerFactory(() => MarketplacesCubit(sl()));
}

void _registerTowTruck() {
  sl
    ..registerLazySingleton<TowTruckRemoteDataSource>(
      () => TowTruckRemoteDataSourceImpl(sl()),
    )
    ..registerLazySingleton<TowTruckRepository>(
      () => TowTruckRepositoryImpl(
        remoteDataSource: sl(),
        networkInfo: sl(),
      ),
    )
    ..registerLazySingleton(() => CreateSosRequestUseCase(sl()))
    ..registerFactory(() => TowTruckCubit(sl()));
}

void _registerBusinessHub() {
  sl
    ..registerLazySingleton<BusinessHubRemoteDataSource>(
      () => BusinessHubRemoteDataSourceImpl(sl()),
    )
    ..registerLazySingleton<BusinessHubRepository>(
      () => BusinessHubRepositoryImpl(
        remoteDataSource: sl(),
        networkInfo: sl(),
      ),
    )
    ..registerLazySingleton(() => GetMerchantBranchesUseCase(sl()))
    ..registerFactory(() => BusinessHubCubit(sl()));
}

void _registerChat() {
  sl
    ..registerLazySingleton<ChatRemoteDataSource>(
      () => ChatRemoteDataSourceImpl(sl()),
    )
    ..registerLazySingleton<ChatRepository>(
      () => ChatRepositoryImpl(
        remoteDataSource: sl(),
        networkInfo: sl(),
      ),
    )
    ..registerLazySingleton(() => GetChatRoomsUseCase(sl()))
    ..registerFactory(() => ChatCubit(sl()));
}

void _registerMyGarage() {
  sl
    ..registerLazySingleton<MyGarageRemoteDataSource>(
      () => MyGarageRemoteDataSourceImpl(sl()),
    )
    ..registerLazySingleton<MyGarageRepository>(
      () => MyGarageRepositoryImpl(
        remoteDataSource: sl(),
        networkInfo: sl(),
      ),
    )
    ..registerLazySingleton(() => GetGarageVehiclesUseCase(sl()))
    ..registerLazySingleton(() => DiagnoseWithAiDoctorUseCase(sl()))
    ..registerFactory(
      () => MyGarageCubit(
        getGarageVehiclesUseCase: sl(),
        diagnoseWithAiDoctorUseCase: sl(),
      ),
    );
}

void _registerHome() {
  sl.registerFactory(() => HomeCubit(locationService: sl<LocationService>()));
}

