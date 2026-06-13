class UniversityLifeModel {

  final int id;

  final int universityId;

  final String universityName;

  final String image;

  final String imageUrl;

  final String createdAt;

  UniversityLifeModel({

    required this.id,

    required this.universityId,

    required this.universityName,

    required this.image,

    required this.imageUrl,

    required this.createdAt,
  });

  factory UniversityLifeModel.fromJson(
      Map<String, dynamic> json,
      ) {

    return UniversityLifeModel(

      id: json['id'] ?? 0,

      universityId:
      json['university']?['id'] ?? 0,

      universityName:
      json['university']?['name'] ?? '',

      image:
      json['image'] ?? '',

      imageUrl:
      json['image_url'] ?? '',

      createdAt:
      json['created_at'] ?? '',
    );
  }
}