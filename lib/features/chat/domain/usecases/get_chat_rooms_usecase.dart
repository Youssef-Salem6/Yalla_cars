import 'package:dartz/dartz.dart';
import '../../../../core/network/api_error_handler.dart';
import '../entities/chat_message_entity.dart';
import '../repositories/chat_repository.dart';

class GetChatRoomsUseCase {
  final ChatRepository _repository;

  const GetChatRoomsUseCase(this._repository);

  Future<Either<Failure, List<ChatRoomEntity>>> call() {
    return _repository.getChatRooms();
  }
}

