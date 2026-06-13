import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class PersonalDataCubit extends Cubit<PersonalDataState> {
  PersonalDataCubit() : super(PersonalDataInitial());

  static PersonalDataCubit get(context) =>
      BlocProvider.of(context);

  final governorateController =
  TextEditingController();

  final percentageController =
  TextEditingController();

  final ageController =
  TextEditingController();

  void initData({
    required String governorate,
    required String percentage,
    required String age,
  }) {
    governorateController.text = governorate;
    percentageController.text = percentage;
    ageController.text = age;
  }

  @override
  Future<void> close() {
    governorateController.dispose();
    percentageController.dispose();
    ageController.dispose();

    return super.close();
  }

  void updateGovernorate(String value) {
    governorateController.text = value;
    emit(PersonalDataInitial());
  }
}

abstract class PersonalDataState {}
class PersonalDataInitial extends PersonalDataState {}