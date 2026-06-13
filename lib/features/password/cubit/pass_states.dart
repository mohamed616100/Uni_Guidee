abstract class PassState {}

class PassInitial extends PassState {}
class PassLoading extends PassState {}
class PassSuccess extends PassState {
  final String message;
  PassSuccess(this.message);
}
class PassError extends PassState {
  final String error;

  PassError(this.error);
}
 class Chanagepassvisiabilty extends PassState{}
class ChanageConfirmpassvisiabilty extends PassState{}