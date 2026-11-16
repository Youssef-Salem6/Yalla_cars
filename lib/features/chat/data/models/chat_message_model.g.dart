// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'chat_message_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ChatContextCardModel _$ChatContextCardModelFromJson(
  Map<String, dynamic> json,
) => ChatContextCardModel(
  refId: json['ref_id'] as String,
  type: json['type'] as String,
  title: json['title'] as String,
  priceEgp: (json['price_egp'] as num?)?.toDouble(),
  thumbnailUrl: json['thumbnail_url'] as String?,
);

Map<String, dynamic> _$ChatContextCardModelToJson(
  ChatContextCardModel instance,
) => <String, dynamic>{
  'ref_id': instance.refId,
  'type': instance.type,
  'title': instance.title,
  'price_egp': instance.priceEgp,
  'thumbnail_url': instance.thumbnailUrl,
};

ChatMessageModel _$ChatMessageModelFromJson(Map<String, dynamic> json) =>
    ChatMessageModel(
      id: json['id'] as String,
      roomId: json['room_id'] as String,
      senderId: json['sender_id'] as String,
      content: json['content'] as String,
      sentAt: DateTime.parse(json['sent_at'] as String),
      isMine: json['is_mine'] as bool? ?? false,
    );

Map<String, dynamic> _$ChatMessageModelToJson(ChatMessageModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'room_id': instance.roomId,
      'sender_id': instance.senderId,
      'content': instance.content,
      'sent_at': instance.sentAt.toIso8601String(),
      'is_mine': instance.isMine,
    };

ChatRoomModel _$ChatRoomModelFromJson(Map<String, dynamic> json) =>
    ChatRoomModel(
      id: json['id'] as String,
      peerName: json['peer_name'] as String,
      lastMessage: json['last_message'] as String,
      contextCard: json['context_card'] == null
          ? null
          : ChatContextCardModel.fromJson(
              json['context_card'] as Map<String, dynamic>,
            ),
    );

Map<String, dynamic> _$ChatRoomModelToJson(ChatRoomModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'peer_name': instance.peerName,
      'last_message': instance.lastMessage,
      'context_card': instance.contextCard,
    };
