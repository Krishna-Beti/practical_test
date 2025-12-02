// post_model.dart
import 'package:flutter/foundation.dart';

class PostModel {
  final int id;
  final int userId;
  final String title;
  final String body;
  int isRead;

  // OPTIMIZATION: Use ValueNotifier for seconds
  // This holds the state and notifies listeners only when changed
  late final ValueNotifier<int> secondsNotifier;

  PostModel({
    required this.id,
    required this.userId,
    required this.title,
    required this.body,
    this.isRead = 0,
    int initialSeconds = 0,
  }) {
    secondsNotifier = ValueNotifier<int>(initialSeconds);
  }

  factory PostModel.fromJson(Map<String, dynamic> json) => PostModel(
    id: json['id'] as int,
    userId: json['userId'] as int,
    title: json['title'] ?? '',
    body: json['body'] ?? '',
    isRead: json['isRead'] as int? ?? 0,
    initialSeconds: json['seconds'] as int? ?? 0,
  );

  Map<String, dynamic> toMap() => {
    'id': id,
    'userId': userId,
    'title': title,
    'body': body,
    'isRead': isRead,
    'seconds': secondsNotifier.value, // Save current value if needed
  };
}