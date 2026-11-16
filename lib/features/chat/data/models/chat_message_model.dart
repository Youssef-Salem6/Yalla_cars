import 'package:json_annotation/json_annotation.dart';
import '../../domain/entities/chat_message_entity.dart';

part 'chat_message_model.g.dart';

@JsonSerializable()
class ChatContextCardModel {
  @JsonKey(name: 'ref_id')
  final String refId;
  final String type;
  final String title;
  @JsonKey(name: 'price_egp')
  final double? priceEgp;
  @JsonKey(name: 'thumbnail_url')
  final String? thumbnailUrl;

  const ChatContextCardModel({
    required this.refId,
    required this.type,
    required this.title,
    this.priceEgp,
    this.thumbnailUrl,
  });

  factory ChatContextCardModel.fromJson(Map<String, dynamic> json) =>
      _$ChatContextCardModelFromJson(json);

  Map<String, dynamic> toJson() => _$ChatContextCardModelToJson(this);

  ChatContextCardEntity toEntity() => ChatContextCardEntity(
        refId: refId,
        type: type,
        title: title,
        priceEgp: priceEgp,
        thumbnailUrl: thumbnailUrl,
      );
}

@JsonSerializable()
class ChatMessageModel {
  final String id;
  @JsonKey(name: 'room_id')
  final String roomId;
  @JsonKey(name: 'sender_id')
  final String senderId;
  final String content;
  @JsonKey(name: 'sent_at')
  final DateTime sentAt;
  @JsonKey(name: 'is_mine')
  final bool isMine;

  const ChatMessageModel({
    required this.id,
    required this.roomId,
    required this.senderId,
    required this.content,
    required this.sentAt,
    this.isMine = false,
  });

  factory ChatMessageModel.fromJson(Map<String, dynamic> json) =>
      _$ChatMessageModelFromJson(json);

  Map<String, dynamic> toJson() => _$ChatMessageModelToJson(this);

  ChatMessageEntity toEntity() => ChatMessageEntity(
        id: id,
        roomId: roomId,
        senderId: senderId,
        content: content,
        sentAt: sentAt,
        isMine: isMine,
      );
}

@JsonSerializable()
class ChatRoomModel {
  final String id;
  @JsonKey(name: 'peer_name')
  final String peerName;
  @JsonKey(name: 'last_message')
  final String lastMessage;
  @JsonKey(name: 'context_card')
  final ChatContextCardModel? contextCard;

  const ChatRoomModel({
    required this.id,
    required this.peerName,
    required this.lastMessage,
    this.contextCard,
  });

  factory ChatRoomModel.fromJson(Map<String, dynamic> json) =>
      _$ChatRoomModelFromJson(json);

  Map<String, dynamic> toJson() => _$ChatRoomModelToJson(this);

  ChatRoomEntity toEntity() => ChatRoomEntity(
        id: id,
        peerName: peerName,
        lastMessage: lastMessage,
        contextCard: contextCard?.toEntity(),
      );
}

