import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/entities/post.dart';
import '../blocs/post/post_bloc.dart';
import '../blocs/post/post_event.dart';
import '../blocs/post/post_state.dart';

class PostsPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Posts"),
        actions: [
          IconButton(
            icon: Icon(Icons.people),
            onPressed: () {
              Navigator.pushNamed(context, '/users');
            },
          ),
          IconButton(
            icon: Icon(Icons.logout),
            onPressed: () {
              Navigator.pushNamed(context, '/login');
            },
          ),
        ],
      ),
      body: BlocBuilder<PostBloc, PostState>(
        builder: (_, state) {
          if (state is PostLoading) {
            return Center(child: CircularProgressIndicator());
          }
          if (state is PostLoaded) {
            return ListView.builder(
              itemCount: state.posts.length,
              itemBuilder: (_, i) {
                final post = state.posts[i];

                return Dismissible(
                  key: ValueKey(post.id),

                  // 👉 DELETE (Swipe)
                  direction: DismissDirection.endToStart,

                  onDismissed: (_) {
                    context.read<PostBloc>().add(
                      DeletePostEvent(post.id),
                    );

                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text("Post Deleted")),
                    );
                  },

                  background: Container(
                    color: Colors.red,
                    alignment: Alignment.centerRight,
                    padding: EdgeInsets.symmetric(horizontal: 20),
                    child: Icon(Icons.delete, color: Colors.white),
                  ),

                  child: ListTile(
                    title: Text(post.title),
                    subtitle: Text(post.body),

                    // 👉 UPDATE (Tap)
                    onTap: () {
                      final updatedPost = Post(
                        id: post.id,
                        title: post.title + " (Updated)",
                        body: post.body + " (Edited)",
                      );

                      context.read<PostBloc>().add(
                        UpdatePostEvent(updatedPost),
                      );

                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text("Post Updated")),
                      );
                    },
                  ),
                );
              },
            );
          }
          return Center(
            child: ElevatedButton(
              onPressed: () {
                context.read<PostBloc>().add(GetPostsEvent());
              },
              child: Text("Load Posts"),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          context.read<PostBloc>().add(
            AddPostEvent("New Title", "New Body"),
          );
        },
        child: Icon(Icons.add),
      )
    );
  }
}