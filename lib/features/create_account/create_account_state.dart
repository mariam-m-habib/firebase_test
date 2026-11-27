class CreateAccountState {}
class CreateAccountInitial extends CreateAccountState {}
class CreateAccountLoading extends CreateAccountState {}
class CreateAccountSuccess extends CreateAccountState {}
class CreateAccountError extends CreateAccountState {
  String message;
  CreateAccountError(this.message);
}