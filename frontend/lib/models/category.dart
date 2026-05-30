class AnnouncementCategory {
  const AnnouncementCategory({required this.id, required this.categoryName});

  final int id;
  final String categoryName;

  factory AnnouncementCategory.fromJson(Map<String, dynamic> json) {
    return AnnouncementCategory(
      id: json['id'] as int,
      categoryName: json['category_name'] as String,
    );
  }
}
