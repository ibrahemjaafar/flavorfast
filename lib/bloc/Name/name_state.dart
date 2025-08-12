// name_state.dart
abstract class NameState {}

class NameInitial extends NameState {}

class NameLoading extends NameState {}

class NameLoaded extends NameState {
  final List<String> names;
  NameLoaded(this.names);
}

class NameError extends NameState {
  final String message;
  NameError(this.message);
}
