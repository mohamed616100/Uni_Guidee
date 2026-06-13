class CollegeModel {

  final int id;
  final String name;
  final String universityName;
  final String universityImage;
  final String universityType;
  final String universityRate;
  final bool isFav;
  final String location;
  final int minPercentage;
  final int yearlyExpenses;
  final List admissionRequirements;

  CollegeModel({
    required this.id,
    required this.name,
    required this.universityName,
    required this.universityImage,
    required this.universityType,
    required this.universityRate,
    required this.isFav,
    required this.location,
    required this.minPercentage,
    required this.yearlyExpenses,
    required this.admissionRequirements,
  });

  factory CollegeModel.fromJson(
      Map<String, dynamic> json,
      ) {

    return CollegeModel(

      id: json['id'] ?? 0,

      name: json['name'] ?? '',

      universityName:
      json['university_name'] ?? '',

      universityImage:
      json['university_image'] ?? '',

      universityType:
      json['university_type'] ?? '',

      universityRate:
      json['university_rate'] ?? '0',

      isFav:
      json['university_fav_for_me'] == true ||

          json['university_fav_for_me']
              .toString() == "true",

      location:
      json['location'] ?? '',

      minPercentage:
      json['min_percentage'] ?? 0,

      yearlyExpenses:
      json['yearly_expenses'] ?? 0,

      admissionRequirements:
      json['admission_requirements'] ?? [],
    );
  }
}