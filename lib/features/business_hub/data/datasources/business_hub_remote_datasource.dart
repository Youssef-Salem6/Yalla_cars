import '../../../../core/constants/api_endpoints.dart';
import '../../../../core/network/dio_client.dart';
import '../models/merchant_branch_model.dart';

abstract class BusinessHubRemoteDataSource {
  Future<List<MerchantBranchModel>> getMerchantBranches();
}

class BusinessHubRemoteDataSourceImpl implements BusinessHubRemoteDataSource {
  final DioClient _dioClient;

  const BusinessHubRemoteDataSourceImpl(this._dioClient);

  @override
  Future<List<MerchantBranchModel>> getMerchantBranches() async {
    final response = await _dioClient.get(ApiEndpoints.merchantBranches);
    final list = (response.data as List<dynamic>? ?? [])
        .cast<Map<String, dynamic>>();
    return list.map(MerchantBranchModel.fromJson).toList();
  }
}

