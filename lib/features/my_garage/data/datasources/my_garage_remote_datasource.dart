import '../../../../core/constants/api_endpoints.dart';
import '../../../../core/network/dio_client.dart';
import '../models/garage_vehicle_model.dart';

abstract class MyGarageRemoteDataSource {
  Future<List<GarageVehicleModel>> getGarageVehicles();
  Future<String> diagnoseWithAiDoctor({
    required String vehicleId,
    required String symptoms,
  });
}

class MyGarageRemoteDataSourceImpl implements MyGarageRemoteDataSource {
  final DioClient _dioClient;

  const MyGarageRemoteDataSourceImpl(this._dioClient);

  @override
  Future<List<GarageVehicleModel>> getGarageVehicles() async {
    final response = await _dioClient.get(ApiEndpoints.garageVehicles);
    final list = (response.data as List<dynamic>? ?? [])
        .cast<Map<String, dynamic>>();
    return list.map(GarageVehicleModel.fromJson).toList();
  }

  @override
  Future<String> diagnoseWithAiDoctor({
    required String vehicleId,
    required String symptoms,
  }) async {
    final response = await _dioClient.post(
      ApiEndpoints.aiDoctorDiagnose,
      data: {'vehicle_id': vehicleId, 'symptoms': symptoms},
    );
    final map = response.data as Map<String, dynamic>? ?? {};
    return map['diagnosis']?.toString() ?? '';
  }
}

