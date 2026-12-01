class BetChatSender {
  final String id;
  final String? name;
  final String? username;
  final String? avatarUrl;

  BetChatSender({
    required this.id,
    this.name,
    this.username,
    this.avatarUrl,
  });

  factory BetChatSender.fromJson(Map<String, dynamic> json) {
    return BetChatSender(
      id: json['id']?.toString() ?? '',
      name: json['name']?.toString(),
      username: json['username']?.toString(),
      avatarUrl: json['avatar_url']?.toString() ?? json['avatar']?.toString(),
    );
  }

  String get displayName =>
      (name != null && name!.isNotEmpty)
          ? name!
          : (username != null && username!.isNotEmpty)
              ? username!
              : 'User';
}

class BetChatMessageModel {
  final String id;
  final String? text;
  final String? createdAt;
  final BetChatSender sender;

  BetChatMessageModel({
    required this.id,
    this.text,
    this.createdAt,
    required this.sender,
  });

  factory BetChatMessageModel.fromJson(Map<String, dynamic> json) {
    final data = json['data'] is Map<String, dynamic>
        ? json['data'] as Map<String, dynamic>
        : json;
    return BetChatMessageModel(
      id: data['id']?.toString() ?? '',
      text: data['text']?.toString(),
      createdAt: data['created_at']?.toString(),
      sender: BetChatSender.fromJson(
        data['sender'] is Map<String, dynamic>
            ? data['sender'] as Map<String, dynamic>
            : <String, dynamic>{},
      ),
    );
  }
}

class BetChatThreadModel {
  final String betId;
  final String conversationId;
  final String mode;
  final int participantCount;
  final String? visibleFrom;
  final List<BetChatMessageModel> messages;

  BetChatThreadModel({
    required this.betId,
    required this.conversationId,
    required this.mode,
    required this.participantCount,
    this.visibleFrom,
    required this.messages,
  });

  factory BetChatThreadModel.fromJson(Map<String, dynamic> json) {
    final data = json['data'] is Map<String, dynamic>
        ? json['data'] as Map<String, dynamic>
        : json;
    final rawMessages = data['messages'] is List ? data['messages'] as List : [];
    return BetChatThreadModel(
      betId: data['bet_id']?.toString() ?? '',
      conversationId: data['conversation_id']?.toString() ?? '',
      mode: data['mode']?.toString() ?? 'GROUP',
      participantCount: (data['participant_count'] as num?)?.toInt() ?? 0,
      visibleFrom: data['visible_from']?.toString(),
      messages: rawMessages
          .map((m) => BetChatMessageModel.fromJson(m as Map<String, dynamic>))
          .toList(),
    );
  }
}
