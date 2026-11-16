import '../../../../core/constants/api_endpoints.dart';
import '../../../../core/network/dio_client.dart';
import '../models/service_location_model.dart';

abstract class MapServicesRemoteDataSource {
  Future<List<ServiceLocationModel>> getNearbyServices({
    required double latitude,
    required double longitude,
    String? category,
    double radiusKm = 15,
  });
}

class MapServicesRemoteDataSourceImpl implements MapServicesRemoteDataSource {
  final DioClient _dioClient;

  const MapServicesRemoteDataSourceImpl(this._dioClient);

  @override
  Future<List<ServiceLocationModel>> getNearbyServices({
    required double latitude,
    required double longitude,
    String? category,
    double radiusKm = 15,
  }) async {
    final response = await _dioClient.get(
      ApiEndpoints.nearbyServices,
      queryParameters: {
        'lat': latitude,
        'lng': longitude,
        'radius_km': radiusKm,
        'category': ?category,
      },
    );

    final list = (response.data as List<dynamic>? ?? [])
        .cast<Map<String, dynamic>>();
    return list.map(ServiceLocationModel.fromJson).toList();
  }
}
