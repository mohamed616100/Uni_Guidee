class UniversityTrendyModel {

  final int id;
  final String name;
  final String location;
  final String type;
  final String website;
  final String avatar;
  final String backgroundImage;
  final String avatarUrl;
  final String backgroundImageUrl;
  final String publicSummary;
  final String worldRanking;
  final String foundationDate;
  final int studentsCount;
  final String createdAt;

  UniversityTrendyModel({
    required this.id,
    required this.name,
    required this.location,
    required this.type,
    required this.website,
    required this.avatar,
    required this.backgroundImage,
    required this.avatarUrl,
    required this.backgroundImageUrl,
    required this.publicSummary,
    required this.worldRanking,
    required this.foundationDate,
    required this.studentsCount,
    required this.createdAt,
  });

  factory UniversityTrendyModel.fromJson(
      Map<String, dynamic> json,
      ) {

    return UniversityTrendyModel(
      id: json['id'],
      name: json['name'],
      location: json['location'],
      type: json['type'],
      website: json['website'],
      avatar: json['avatar'],
      backgroundImage: json['background_image'],
      avatarUrl: json['avatar_url'],
      backgroundImageUrl:
      json['background_image_url'],
      publicSummary: json['public_summary'],
      worldRanking: json['world_ranking'],
      foundationDate: json['foundation_date'],
      studentsCount: json['students_count'],
      createdAt: json['created_at'],
    );
  }
}