class ErrorModel {
  int? code;
  String? message;
  Map<String, dynamic>? errors;

  ErrorModel({this.code, this.message, this.errors});

  factory ErrorModel.fromJson(Map<String, dynamic>? json) {
    return ErrorModel(
      code: json?['statusCode'],
      message: json?['message'],
      errors: json?['errors'],
    );
  }

  String get firstError {
    if (errors != null && errors!.isNotEmpty) {
      return errors!.values.first[0];
    }
    return message ?? "Unknown error";
  }
}