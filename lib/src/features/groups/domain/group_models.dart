class GroupModel {
  final String id;
  final String name;
  final String? description;
  final String ownerId;
  final List<String> memberIds;
  final String? habitType;
  final String createdAt;
  final String updatedAt;

  GroupModel({
    required this.id,
    required this.name,
    this.description,
    required this.ownerId,
    required this.memberIds,
    this.habitType,
    required this.createdAt,
    required this.updatedAt,
  });

  factory GroupModel.fromJson(Map<String, dynamic> json) {
    return GroupModel(
      id: json['\$id'] ?? '',
      name: json['name'] ?? '',
      description: json['description'],
      ownerId: json['ownerId'] ?? '',
      memberIds: List<String>.from(json['memberIds'] ?? []),
      habitType: json['habitType'],
      createdAt: json['\$createdAt'] ?? '',
      updatedAt: json['\$updatedAt'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'description': description,
      'ownerId': ownerId,
      'memberIds': memberIds,
      'habitType': habitType,
    };
  }
}

class MessageModel {
  final String id;
  final String groupId;
  final String senderId;
  final String content;
  final String type; // 'text', 'image'
  final String createdAt;

  MessageModel({
    required this.id,
    required this.groupId,
    required this.senderId,
    required this.content,
    required this.type,
    required this.createdAt,
  });

  factory MessageModel.fromJson(Map<String, dynamic> json) {
    return MessageModel(
      id: json['\$id'] ?? '',
      groupId: json['groupId'] ?? '',
      senderId: json['senderId'] ?? '',
      content: json['content'] ?? '',
      type: json['type'] ?? 'text',
      createdAt: json['\$createdAt'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'groupId': groupId,
      'senderId': senderId,
      'content': content,
      'type': type,
    };
  }
}
