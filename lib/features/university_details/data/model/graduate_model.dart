class GraduateModel {
  final int id;
  final String popularName;
  final String avatar;
  final String graduationYear;

  GraduateModel({
    required this.id,
    required this.popularName,
    required this.avatar,
    required this.graduationYear,
  });

  factory GraduateModel.fromJson(Map<String, dynamic> json) {
    return GraduateModel(
      id: json['id'] ?? 0,
      popularName: json['popular_name'] ?? '',
      avatar: json['avatar'] ?? '',
      graduationYear: json['graduation_year'] ?? '',
    );
  }
}