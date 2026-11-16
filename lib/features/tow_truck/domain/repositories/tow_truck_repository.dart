import 'package:dartz/dartz.dart';
import '../../../../core/network/api_error_handler.dart';
import '../entities/tow_request_entity.dart';

abstract class TowTruckRepository {
  Future<Either<Failure, TowRequestEntity>> createSosRequest({
    required double pickupLat,
    required double pickupLng,
    double? dropoffLat,
    double? dropoffLng,
    String? notes,
  });

  Future<Either<Failure, List<TowBidEntity>>> getLiveBids(String requestId);
}

