import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'blocs/logout/logout_bloc.dart';
import 'blocs/logout/logout_event.dart';

class LoginPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Login")),
      body: Center(
        child: ElevatedButton(
          onPressed: () {
            context.read<LogoutBloc>().add(LogoutPressed());
          },
          child: Text("Logout"),
        ),
      ),
    );
  }
}