class Category {
  final String id;
  final String name;
  final String? iconUrl;

  Category({required this.id, required this.name, this.iconUrl});

  factory Category.fromJson(Map<String, dynamic> json) {
    return Category(
      id: json['id'],
      name: json['name'],
      iconUrl: json['icon_url'],
    );
  }
}

class Internship {
  final String id;
  final String title;
  final String organizationName;
  final String? thumbnailImage;
  final int? stipendMin;
  final int? stipendMax;
  final Category category;
  final bool isFeatured;
  final String eligibility;
  final int durationMonths;
  final DateTime deadline;
  final String applyLink;
  final DateTime createdAt;
  final int viewsCount;

  Internship({
    required this.id,
    required this.title,
    required this.organizationName,
    this.thumbnailImage,
    this.stipendMin,
    this.stipendMax,
    required this.category,
    required this.isFeatured,
    required this.eligibility,
    required this.durationMonths,
    required this.deadline,
    required this.applyLink,
    required this.createdAt,
    required this.viewsCount,
  });

  factory Internship.fromJson(Map<String, dynamic> json) {
    return Internship(
      id: json['id'],
      title: json['title'],
      organizationName: json['organization_name'],
      thumbnailImage: json['thumbnail_image'],
      stipendMin: json['stipend_min'],
      stipendMax: json['stipend_max'],
      category: Category.fromJson(json['category_details'] ?? json['category']), // Handle full detail or just id if needed, assuming backend sends details
      isFeatured: json['is_featured'] ?? false,
      eligibility: json['eligibility'] ?? '',
      durationMonths: json['duration_months'] ?? 0,
      deadline: DateTime.parse(json['deadline']),
      applyLink: json['apply_link'] ?? '',
      createdAt: DateTime.parse(json['created_at']),
      viewsCount: json['views_count'] ?? 0,
    );
  }
}
