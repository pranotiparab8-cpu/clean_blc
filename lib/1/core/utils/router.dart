import 'package:flutter/material.dart';

import '../../features/auth/auth/presentation/login_page.dart';
import '../../features/posts/presentation/page/posts_page.dart';
import '../../features/users/presentation/users_page.dart';


class AppRouter {
  static const posts = '/';
  static const users = '/users';
  static const login = '/login';

  static Route onGenerate(RouteSettings settings) {
    switch (settings.name) {
      case posts:
        return MaterialPageRoute(builder: (_) => PostsPage());
      case users:
        return MaterialPageRoute(builder: (_) => UsersPage());
      case login:
        return MaterialPageRoute(builder: (_) => LoginPage());
      default:
        return MaterialPageRoute(
          builder: (_) => Scaffold(body: Center(child: Text("No Route"))),
        );
    }
  }
}