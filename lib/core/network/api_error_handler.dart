import 'package:dio/dio.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:equatable/equatable.dart';
import '../constants/app_strings.dart';

/// Base exception thrown by remote datasources.
class ServerException implements Exception {
  final String message;
  final int? statusCode;
  final dynamic data;

  const ServerException({
    required this.message,
    this.statusCode,
    this.data,
  });

  @override
  String toString() => 'ServerException($statusCode): $message';
}

/// Exception thrown by local cache/Hive operations.
class CacheException implements Exception {
  final String message;

  const CacheException({this.message = 'Cache operation failed'});
}

/// Exception thrown when no active internet connection is detected.
class NetworkException implements Exception {
  final String message;

  const NetworkException({this.message = 'No internet connection'});
}

/// Domain-layer failure representation returned via `Either<Failure, T>`.
abstract class Failure extends Equatable {
  final String message;
  final int? statusCode;

  const Failure({required this.message, this.statusCode});

  @override
  List<Object?> get props => [message, statusCode];
}

class ServerFailure extends Failure {
  const ServerFailure({required super.message, super.statusCode});
}

class NetworkFailure extends Failure {
  const NetworkFailure({required super.message}) : super(statusCode: null);
}

class CacheFailure extends Failure {
  const CacheFailure({required super.message}) : super(statusCode: null);
}

class UnauthorizedFailure extends Failure {
  const UnauthorizedFailure({required super.message})
      : super(statusCode: 401);
}

class ValidationFailure extends Failure {
  final Map<String, List<String>>? fieldErrors;

  const ValidationFailure({
    required super.message,
    this.fieldErrors,
  }) : super(statusCode: 422);

  @override
  List<Object?> get props => [message, statusCode, fieldErrors];
}

/// Centralized translator from raw exceptions / [DioException] into [Failure].
abstract final class ApiErrorHandler {
  static Failure handle(dynamic error) {
    if (error is Failure) return error;

    if (error is NetworkException) {
      return NetworkFailure(message: error.message);
    }

    if (error is CacheException) {
      return CacheFailure(message: error.message);
    }

    if (error is ServerException) {
      if (error.statusCode == 401) {
        return UnauthorizedFailure(message: error.message);
      }
      return ServerFailure(
        message: error.message,
        statusCode: error.statusCode,
      );
    }

    if (error is DioException) {
      return _handleDioException(error);
    }

    return ServerFailure(message: AppStrings.errorGeneric.tr());
  }

  static Failure _handleDioException(DioException error) {
    switch (error.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
      case DioExceptionType.transformTimeout:
        return ServerFailure(
          message: AppStrings.errorTimeout.tr(),
          statusCode: 408,
        );
      case DioExceptionType.connectionError:
        return NetworkFailure(message: AppStrings.errorNetwork.tr());
      case DioExceptionType.cancel:
        return const ServerFailure(message: 'Request was cancelled');
      case DioExceptionType.badCertificate:
        return const ServerFailure(message: 'Invalid SSL certificate');
      case DioExceptionType.badResponse:
        return _fromResponse(error.response);
      case DioExceptionType.unknown:
        return ServerFailure(message: AppStrings.errorGeneric.tr());
    }
  }

  static Failure _fromResponse(Response<dynamic>? response) {
    final statusCode = response?.statusCode;
    final data = response?.data;

    String message = AppStrings.errorGeneric.tr();
    if (data is Map<String, dynamic>) {
      final serverMessage = data['message'] ?? data['error'];
      if (serverMessage is String && serverMessage.trim().isNotEmpty) {
        message = serverMessage;
      }
    }

    if (statusCode == 401) {
      return UnauthorizedFailure(message: message);
    }

    if (statusCode == 422 && data is Map<String, dynamic>) {
      final rawErrors = data['errors'];
      Map<String, List<String>>? parsedErrors;
      if (rawErrors is Map<String, dynamic>) {
        parsedErrors = rawErrors.map(
          (key, value) => MapEntry(
            key,
            value is List ? value.map((e) => e.toString()).toList() : ['$value'],
          ),
        );
      }
      return ValidationFailure(message: message, fieldErrors: parsedErrors);
    }

    return ServerFailure(message: message, statusCode: statusCode);
  }
}
