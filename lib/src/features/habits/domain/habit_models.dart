class HabitModel {
  final String id;
  final String userId;
  final String title;
  final String? description;
  final String frequency; // 'daily', 'weekly'
  final String? timeOfDay;
  final int? targetDays;
  final String? color;
  final bool reminder;
  final String createdAt;
  final String updatedAt;

  HabitModel({
    required this.id,
    required this.userId,
    required this.title,
    this.description,
    required this.frequency,
    this.timeOfDay,
    this.targetDays,
    this.color,
    required this.reminder,
    required this.createdAt,
    required this.updatedAt,
  });

  factory HabitModel.fromJson(Map<String, dynamic> json) {
    return HabitModel(
      id: json['\$id'] ?? '',
      userId: json['userId'] ?? '',
      title: json['title'] ?? '',
      description: json['description'],
      frequency: json['frequency'] ?? 'daily',
      timeOfDay: json['timeOfDay'],
      targetDays: json['targetDays'],
      color: json['color'],
      reminder: json['reminder'] ?? false,
      createdAt: json['\$createdAt'] ?? '',
      updatedAt: json['\$updatedAt'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'userId': userId,
      'title': title,
      'description': description,
      'frequency': frequency,
      'timeOfDay': timeOfDay,
      'targetDays': targetDays,
      'color': color,
      'reminder': reminder,
    };
  }
}

class HabitEntryModel {
  final String id;
  final String habitId;
  final String userId;
  final String date; // YYYY-MM-DD
  final String status; // 'completed', 'skipped'
  final String createdAt;

  HabitEntryModel({
    required this.id,
    required this.habitId,
    required this.userId,
    required this.date,
    required this.status,
    required this.createdAt,
  });

  factory HabitEntryModel.fromJson(Map<String, dynamic> json) {
    return HabitEntryModel(
      id: json['\$id'] ?? '',
      habitId: json['habitId'] ?? '',
      userId: json['userId'] ?? '',
      date: json['date'] ?? '',
      status: json['status'] ?? 'completed',
      createdAt: json['\$createdAt'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'habitId': habitId,
      'userId': userId,
      'date': date,
      'status': status,
    };
  }
}
