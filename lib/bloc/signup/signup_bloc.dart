import 'package:bloc/bloc.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:equatable/equatable.dart';
import 'package:firebase_auth/firebase_auth.dart';

part 'signup_event.dart';
part 'signup_state.dart';

class SignupBloc extends Bloc<SignupEvent, SignupState> {
  final FirebaseAuth _auth;
  final FirebaseFirestore _firestore;

  SignupBloc({FirebaseAuth? auth, FirebaseFirestore? firestore})
      : _auth = auth ?? FirebaseAuth.instance,
        _firestore = firestore ?? FirebaseFirestore.instance,
        super(SignupInitial()) {
    on<SignupSubmitted>(_onSignupSubmitted);
  }

  Future<void> _onSignupSubmitted(
      SignupSubmitted event, Emitter<SignupState> emit) async {
    emit(SignupLoading());

    final name = event.name.trim();
    final location = event.location;
    final email = event.email.trim();
    final password = event.password.trim();
    final phone = event.phone.trim();
    final address = event.address.trim();

    if (name.isEmpty ||
        address.isEmpty ||
        email.isEmpty ||
        password.isEmpty ||
        phone.isEmpty) {
      emit(SignupFailure(error: "Please fill in all fields"));
      return;
    }

    if (password.length < 8) {
      emit(SignupFailure(error: "Password must be 8 characters or more"));
      return;
    }

    try {
      // Check existing email
      final existingUser = await _firestore
          .collection('users')
          .where('email', isEqualTo: email)
          .get();

      if (existingUser.docs.isNotEmpty) {
        emit(SignupFailure(error: "Email already registered"));
        return;
      }

      // Create user account
      final userCredential = await _auth.createUserWithEmailAndPassword(
          email: email, password: password);

      // Send email verification
      await userCredential.user!.sendEmailVerification();

      // Save user data
      await _firestore.collection('users').doc(userCredential.user!.uid).set({
        'phone': phone,
        'uid': userCredential.user!.uid,
        'type': 'user',
        'name': name,
        'imageurl': null,
        'email': email,
        'location': location,
        'address': address,
        'createdAt': FieldValue.serverTimestamp(),
      });

      // Sign out user to force email verification
      await _auth.signOut();

      emit(SignupSuccess());
    } catch (e) {
      emit(SignupFailure(error: e.toString()));
    }
  }
}
