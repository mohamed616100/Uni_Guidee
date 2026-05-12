class SearchModel {

  final int id;

  final String name;

  final String rate;

  final String universityName;

  final String universityImage;

  final String location;

  final int minPercentage;

  final String universityType;

  final int yearlyExpenses;

  final List admissionRequirements;

  SearchModel({
    required this.id,
    required this.rate,
    required this.name,

    required this.universityName,

    required this.universityImage,

    required this.location,

    required this.minPercentage,

    required this.yearlyExpenses,

    required this.admissionRequirements,

    required this.universityType,
  });

  factory SearchModel.fromJson(
      Map<String, dynamic> json,
      ) {

    return SearchModel(

      id: json['id'],
      rate: json['university_rate'],

      universityType: json['university_type'],

      name: json['name'],

      universityName:
      json['university_name'],

      universityImage:
      json['university_image'],

      location: json['location'],

      minPercentage:
      json['min_percentage'],

      yearlyExpenses:
      json['yearly_expenses'],

      admissionRequirements:
      json['admission_requirements'],
    );
  }
}