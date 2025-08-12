// main.dart
import 'package:flavorfast/bloc/Name/name_bloc.dart';
import 'package:flavorfast/bloc/Name/name_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class NamePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Name List")),
      body: BlocBuilder<NameBloc, NameState>(
        builder: (context, state) {
          if (state is NameLoading) {
            return Center(child: CircularProgressIndicator());
          } else if (state is NameLoaded) {
            return ListView.builder(
              itemCount: state.names.length,
              itemBuilder: (context, index) {
                return ListTile(
                  title: Text(state.names[index]),
                );
              },
            );
          } else if (state is NameError) {
            return Center(child: Text(state.message));
          }

          return Center(child: Text("Press button to load names"));
        },
      ),
    );
  }
}
