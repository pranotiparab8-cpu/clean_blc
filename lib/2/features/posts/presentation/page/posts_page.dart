import 'package:flutter/material.dart';

class PostsPage1 extends StatelessWidget {
  const PostsPage1({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Posts"),
        actions: [
          IconButton(
              onPressed: () {
                Navigator.pushNamed(context, '/users');
              }, 
              icon: Icon(Icons.people)
          ),
          IconButton(
              onPressed: () {
                Navigator.pushNamed(context, '/login');
              }, 
              icon: Icon(Icons.logout)
          )
        ],
      ),
    );
  }
}
