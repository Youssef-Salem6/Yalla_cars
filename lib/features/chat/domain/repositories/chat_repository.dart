import 'package:dartz/dartz.dart';
import '../../../../core/network/api_error_handler.dart';
import '../entities/chat_message_entity.dart';

abstract class ChatRepository {
  Future<Either<Failure, List<ChatRoomEntity>>> getChatRooms();
  Future<Either<Failure, List<ChatMessageEntity>>> getMessages(String roomId);
  Stream<ChatMessageEntity> subscribeToRoom(String roomId);
  Future<Either<Failure, void>> sendMessage({
    required String roomId,
    required String content,
  });
}

