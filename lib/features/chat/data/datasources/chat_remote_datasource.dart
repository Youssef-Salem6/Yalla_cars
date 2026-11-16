import 'dart:convert';
import 'package:web_socket_channel/web_socket_channel.dart';
import '../../../../core/constants/api_endpoints.dart';
import '../../../../core/network/dio_client.dart';
import '../models/chat_message_model.dart';

abstract class ChatRemoteDataSource {
  Future<List<ChatRoomModel>> getChatRooms();
  Future<List<ChatMessageModel>> getMessages(String roomId);
  Stream<ChatMessageModel> subscribeToRoom(String roomId);
  Future<void> sendMessage({required String roomId, required String content});
}

class ChatRemoteDataSourceImpl implements ChatRemoteDataSource {
  final DioClient _dioClient;

  const ChatRemoteDataSourceImpl(this._dioClient);

  @override
  Future<List<ChatRoomModel>> getChatRooms() async {
    final response = await _dioClient.get(ApiEndpoints.chatRooms);
    final list = (response.data as List<dynamic>? ?? [])
        .cast<Map<String, dynamic>>();
    return list.map(ChatRoomModel.fromJson).toList();
  }

  @override
  Future<List<ChatMessageModel>> getMessages(String roomId) async {
    final response = await _dioClient.get(ApiEndpoints.chatMessages(roomId));
    final list = (response.data as List<dynamic>? ?? [])
        .cast<Map<String, dynamic>>();
    return list.map(ChatMessageModel.fromJson).toList();
  }

  @override
  Stream<ChatMessageModel> subscribeToRoom(String roomId) {
    final channel = WebSocketChannel.connect(
      Uri.parse('${ApiEndpoints.wsBaseUrl}/chat/$roomId'),
    );
    return channel.stream.map((raw) {
      final decoded = jsonDecode(raw.toString()) as Map<String, dynamic>;
      return ChatMessageModel.fromJson(decoded);
    });
  }

  @override
  Future<void> sendMessage({
    required String roomId,
    required String content,
  }) async {
    await _dioClient.post(
      ApiEndpoints.chatMessages(roomId),
      data: {'content': content},
    );
  }
}

