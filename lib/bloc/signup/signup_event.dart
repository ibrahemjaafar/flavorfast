part of 'signup_bloc.dart';

abstract class SignupEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class SignupSubmitted extends SignupEvent {
  final String name;
  final GeoPoint location;
  final String email;
  final String password;
  final String phone;
  final String address;

  SignupSubmitted({
    required this.name,
    required this.location,
    required this.email,
    required this.password,
    required this.phone,
    required this.address,
  });

  @override
  List<Object?> get props => [name, location, email, password, phone];
}
