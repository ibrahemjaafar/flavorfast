import 'package:flutter_bloc/flutter_bloc.dart';
import 'auth_event.dart';
import 'auth_state.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final FirebaseAuth _auth;
  final FirebaseFirestore _firestore;

  AuthBloc(this._auth, this._firestore) : super(AuthInitial()) {
    on<SignInRequested>((event, emit) async {
      emit(AuthLoading());

      try {
        final userTypeQuery = await _firestore
            .collection('users')
            .where('email', isEqualTo: event.email)
            .get();

        if (userTypeQuery.docs.isEmpty) {
          emit(AuthFailure("User not found"));
          return;
        }

        final userType = userTypeQuery.docs.first['type'];
        if (userType != 'user') {
          emit(AuthFailure("Unauthorized access"));
          return;
        }

        await _auth.signInWithEmailAndPassword(
            email: event.email, password: event.password);

        emit(AuthSuccess());
      } on FirebaseAuthException catch (e) {
        if (e.code == 'user-not-found') {
          emit(AuthFailure("User not found"));
        } else if (e.code == 'wrong-password') {
          emit(AuthFailure("Wrong password"));
        } else {
          emit(AuthFailure("Login failed: ${e.message}"));
        }
      } catch (e) {
        emit(AuthFailure("Unexpected error: $e"));
      }
    });
  }
}
