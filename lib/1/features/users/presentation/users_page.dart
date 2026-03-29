import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'blocs/user/user_bloc.dart';
import 'blocs/user/user_event.dart';
import 'blocs/user/user_state.dart';

class UsersPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    context.read<UserBloc>().add(GetUsersEvent());

    return Scaffold(
      appBar: AppBar(title: Text("Users")),
      body: BlocBuilder<UserBloc, UserState>(
        builder: (_, state) {
          if (state is UserLoading) {
            return Center(child: CircularProgressIndicator());
          }
          if (state is UserLoaded) {
            return ListView.builder(
              itemCount: state.users.length,
              itemBuilder: (_, i) =>
                  ListTile(title: Text(state.users[i].name)),
            );
          }
          return Center(child: Text("Error"));
        },
      ),
    );
  }
}