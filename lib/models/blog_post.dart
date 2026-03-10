import 'package:firebase_auth/firebase_auth.dart';

class BlogPost {
  final int? id; // Change to int? for auto-increment
  final String title;
  final String content;
  final String author; // Author will now be fetched from Firebase Auth
  final DateTime timestamp;

  BlogPost({
    this.id, // Make id optional
    required this.title,
    required this.content,
    String? author, // Accept author as an optional parameter
    DateTime? timestamp,
  }) : author =
           author ??
           FirebaseAuth.instance.currentUser?.displayName ??
           "Anonymous",
       timestamp = timestamp ?? DateTime.now();

  /// Convert a BlogPost into a Map for SQLite
  Map<String, dynamic> toMap() {
    return {
      // 'id': id, // Do not include 'id' since it will be auto-generated
      'title': title,
      'content': content,
      'author': author,
      'timestamp': timestamp.toIso8601String(),
    };
  }

  /// Create a BlogPost object from a Map retrieved from SQLite
  factory BlogPost.fromMap(Map<String, dynamic> map) {
    return BlogPost(
      id: map['id'],
      title: map['title'],
      content: map['content'],
      author: map['author'],
      timestamp: DateTime.tryParse(map['timestamp'] ?? '') ?? DateTime.now(),
    );
  }
}
