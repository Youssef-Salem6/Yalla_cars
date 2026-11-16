import 'package:dartz/dartz.dart';
import '../../../../core/network/api_error_handler.dart';
import '../../../../core/network/network_info.dart';
import '../../domain/entities/chat_message_entity.dart';
import '../../domain/repositories/chat_repository.dart';
import '../datasources/chat_remote_datasource.dart';

class ChatRepositoryImpl implements ChatRepository {
  final ChatRemoteDataSource _remoteDataSource;
  final NetworkInfo _networkInfo;

  const ChatRepositoryImpl({
    required this._remoteDataSource,
    required this._networkInfo,
  });

  @override
  Future<Either<Failure, List<ChatRoomEntity>>> getChatRooms() async {
    if (!await _networkInfo.isConnected) {
      return Left(ApiErrorHandler.handle(const NetworkException()));
    }
    try {
      final models = await _remoteDataSource.getChatRooms();
      return Right(models.map((e) => e.toEntity()).toList());
    } catch (error) {
      return Left(ApiErrorHandler.handle(error));
    }
  }

  @override
  Future<Either<Failure, List<ChatMessageEntity>>> getMessages(
    String roomId,
  ) async {
    if (!await _networkInfo.isConnected) {
      return Left(ApiErrorHandler.handle(const NetworkException()));
    }
    try {
      final models = await _remoteDataSource.getMessages(roomId);
      return Right(models.map((e) => e.toEntity()).toList());
    } catch (error) {
      return Left(ApiErrorHandler.handle(error));
    }
  }

  @override
  Stream<ChatMessageEntity> subscribeToRoom(String roomId) {
    return _remoteDataSource
        .subscribeToRoom(roomId)
        .map((model) => model.toEntity());
  }

  @override
  Future<Either<Failure, void>> sendMessage({
    required String roomId,
    required String content,
  }) async {
    if (!await _networkInfo.isConnected) {
      return Left(ApiErrorHandler.handle(const NetworkException()));
    }
    try {
      await _remoteDataSource.sendMessage(roomId: roomId, content: content);
      return const Right(null);
    } catch (error) {
      return Left(ApiErrorHandler.handle(error));
    }
  }
}
