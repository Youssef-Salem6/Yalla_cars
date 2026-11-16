import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/usecases/get_chat_rooms_usecase.dart';
import 'chat_state.dart';

class ChatCubit extends Cubit<ChatState> {
  final GetChatRoomsUseCase _getChatRoomsUseCase;

  ChatCubit(this._getChatRoomsUseCase) : super(const ChatInitial());

  Future<void> loadRooms() async {
    emit(const ChatLoading());
    final result = await _getChatRoomsUseCase();
    result.fold(
      (failure) => emit(ChatError(failure.message)),
      (rooms) => emit(ChatRoomsLoaded(rooms)),
    );
  }
}

