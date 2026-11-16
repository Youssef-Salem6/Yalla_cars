import '../../../../core/constants/api_endpoints.dart';
import '../../../../core/network/dio_client.dart';
import '../models/tow_request_model.dart';

abstract class TowTruckRemoteDataSource {
  Future<TowRequestModel> createSosRequest({
    required double pickupLat,
    required double pickupLng,
    double? dropoffLat,
    double? dropoffLng,
    String? notes,
  });

  Future<List<TowBidModel>> getLiveBids(String requestId);
}

class TowTruckRemoteDataSourceImpl implements TowTruckRemoteDataSource {
  final DioClient _dioClient;

  const TowTruckRemoteDataSourceImpl(this._dioClient);

  @override
  Future<TowRequestModel> createSosRequest({
    required double pickupLat,
    required double pickupLng,
    double? dropoffLat,
    double? dropoffLng,
    String? notes,
  }) async {
    final response = await _dioClient.post(
      ApiEndpoints.sosRequests,
      data: {
        'pickup_lat': pickupLat,
        'pickup_lng': pickupLng,
        'dropoff_lat': dropoffLat,
        'dropoff_lng': dropoffLng,
        'notes': notes,
      },
    );
    return TowRequestModel.fromJson(response.data as Map<String, dynamic>);
  }

  @override
  Future<List<TowBidModel>> getLiveBids(String requestId) async {
    final response = await _dioClient.get(ApiEndpoints.sosBids(requestId));
    final list = (response.data as List<dynamic>? ?? [])
        .cast<Map<String, dynamic>>();
    return list.map(TowBidModel.fromJson).toList();
  }
}

