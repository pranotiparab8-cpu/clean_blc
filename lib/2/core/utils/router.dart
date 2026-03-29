import 'package:bloc_proj/2/features/posts/presentation/page/posts_page.dart';
import 'package:flutter/material.dart';

class AppRouter1 {
  static const posts = '/';
  static const users = '/users';
  static const login = '/login';

  static Route onGenerate(RouteSettings settings){
    switch (settings.name) {
      case posts:
        return MaterialPageRoute(builder: (context) => PostsPage1());
      default:
        return MaterialPageRoute(builder: (context) =>
            Scaffold(body: Center(child: Text("No Route"))));
    }
  }
}