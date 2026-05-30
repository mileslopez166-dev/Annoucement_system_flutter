import 'category.dart';
import 'user.dart';

class Announcement {
  const Announcement({
    required this.id,
    required this.title,
    required this.content,
    required this.categoryId,
    required this.userId,
    required this.createdAt,
    this.image,
    this.imageUrl,
    this.category,
    this.user,
  });

  final int id;
  final String title;
  final String content;
  final String? image;
  final String? imageUrl;
  final int categoryId;
  final int userId;
  final DateTime createdAt;
  final AnnouncementCategory? category;
  final AppUser? user;

  factory Announcement.fromJson(Map<String, dynamic> json) {
    return Announcement(
      id: json['id'] as int,
      title: json['title'] as String,
      content: json['content'] as String,
      image: json['image'] as String?,
      imageUrl: json['image_url'] as String?,
      categoryId: json['category_id'] as int,
      userId: json['user_id'] as int,
      createdAt: DateTime.parse(json['created_at'] as String),
      category: json['category'] == null
          ? null
          : AnnouncementCategory.fromJson(
              json['category'] as Map<String, dynamic>,
            ),
      user: json['user'] == null
          ? null
          : AppUser.fromJson(json['user'] as Map<String, dynamic>),
    );
  }
}
