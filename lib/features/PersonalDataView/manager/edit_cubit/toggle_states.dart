abstract class ToggleState {}

class ToggleInitial extends ToggleState {
  final bool isScience;

  ToggleInitial({
    required this.isScience,
  });
}