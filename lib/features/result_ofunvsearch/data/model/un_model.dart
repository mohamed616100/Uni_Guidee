class UniversityModel {
  final int id;
  final String name;
  final String location;
  final String type;
  final String rate;
  final bool isFavForMe;
  final String website;
  final String avatarUrl;
  final String backgroundImageUrl;
  final String publicSummary;
  final String worldRanking;
  final String foundationDate;
  final int studentsCount;
  final String? universityName;
  final int? yearlyExpenses;
  final int? minPercentage;

  UniversityModel({
    required this.id,
    required this.name,
    required this.location,
    required this.type,
    required this.rate,
    required this.isFavForMe,
    required this.website,
    required this.avatarUrl,
    required this.backgroundImageUrl,
    required this.publicSummary,
    required this.worldRanking,
    required this.foundationDate,
    required this.studentsCount,
    this.universityName,
    this.yearlyExpenses,
    this.minPercentage,
  });

  factory UniversityModel.fromJson(
      Map<String, dynamic> json,
      ) {
    return UniversityModel(

      id: json['id'] ?? 0,

      name: json['name'] ?? '',

      location: json['location'] ?? '',

      type:
      json['type'] ??
          json['university_type'] ??
          '',

      rate:
      json['rate'] ??
          json['university_rate'] ??
          '0',

      isFavForMe:
      json['is_fav_for_me'] == true ||
          json['is_fav_for_me']
              .toString() == "true" ||

          json['university_fav_for_me'] == true ||
          json['university_fav_for_me']
              .toString() == "true",

      website: json['website'] ?? '',

      avatarUrl:
      json['avatar_url'] ??
          json['university_image'] ??
          '',

      backgroundImageUrl:
      json['background_image_url'] ??
          json['university_image'] ??
          '',

      publicSummary:
      json['public_summary'] ?? '',

      worldRanking:
      json['world_ranking'] ?? '',

      foundationDate:
      json['foundation_date'] ?? '',

      studentsCount:
      json['students_count'] ?? 0,

      universityName:
      json['university_name'],

      yearlyExpenses:
      json['yearly_expenses'],

      minPercentage:
      json['min_percentage'],
    );
  }
}