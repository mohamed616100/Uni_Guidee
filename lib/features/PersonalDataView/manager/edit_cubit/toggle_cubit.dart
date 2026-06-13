// toggle_cubit.dart
import 'package:flutter_bloc/flutter_bloc.dart';
import 'toggle_states.dart';

class ToggleCubit extends Cubit<ToggleState> {
  ToggleCubit({
    required bool isScience,
  }) : super(ToggleInitial(isScience: isScience));

  static ToggleCubit get(context) => BlocProvider.of(context);

  void setEducationType(bool isScience) {
    emit(ToggleInitial(isScience: isScience,));
  }


}
