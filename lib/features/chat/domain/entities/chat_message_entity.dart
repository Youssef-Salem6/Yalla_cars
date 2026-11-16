import 'package:equatable/equatable.dart';

class ChatContextCardEntity extends Equatable {
  final String refId;
  final String type; // e.g. 'listing', 'sos', 'workshop'
  final String title;
  final double? priceEgp;
  final String? thumbnailUrl;

  const ChatContextCardEntity({
    required this.refId,
    required this.type,
    required this.title,
    this.priceEgp,
    this.thumbnailUrl,
  });

  @override
  List<Object?> get props => [refId, type, title, priceEgp, thumbnailUrl];
}

class ChatMessageEntity extends Equatable {
  final String id;
  final String roomId;
  final String senderId;
  final String content;
  final DateTime sentAt;
  final bool isMine;

  const ChatMessageEntity({
    required this.id,
    required this.roomId,
    required this.senderId,
    required this.content,
    required this.sentAt,
    required this.isMine,
  });

  @override
  List<Object?> get props => [id, roomId, senderId, content, sentAt, isMine];
}

class ChatRoomEntity extends Equatable {
  final String id;
  final String peerName;
  final String lastMessage;
  final ChatContextCardEntity? contextCard;

  const ChatRoomEntity({
    required this.id,
    required this.peerName,
    required this.lastMessage,
    this.contextCard,
  });

  @override
  List<Object?> get props => [id, peerName, lastMessage, contextCard];
}

