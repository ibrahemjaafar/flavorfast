import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flavorfast/bloc/Name/name_event.dart';
import 'package:flavorfast/bloc/Name/name_state.dart';

import 'package:flutter_bloc/flutter_bloc.dart';

class NameBloc extends Bloc<NameEvent, NameState> {
  StreamSubscription? _subscription;

  NameBloc() : super(NameInitial()) {
    on<LoadNames>(_onLoadNames);
    on<NamesUpdated>(_onNamesUpdated);
  }

  Future<void> _onLoadNames(LoadNames event, Emitter<NameState> emit) async {
    emit(NameLoading());

    await _subscription?.cancel(); // avoid duplicate listeners

    _subscription = FirebaseFirestore.instance
        .collection('Names')
        .snapshots()
        .listen((snapshot) {
      final names = snapshot.docs.map((doc) => doc['name'].toString()).toList();
      add(NamesUpdated(names)); // ✅ emit through new event, not emit directly
    }, onError: (error) {
      emit(NameError("Real-time error: ${error.toString()}"));
    });
  }

  void _onNamesUpdated(NamesUpdated event, Emitter<NameState> emit) {
    emit(NameLoaded(event.names));
  }

  @override
  Future<void> close() {
    _subscription?.cancel();
    return super.close();
  }
}
