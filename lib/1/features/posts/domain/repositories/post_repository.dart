import '../entities/post.dart';

abstract class PostRepository {
  Future<List<Post>> getPosts();
  Future<Post> addPost(Post post);     // ✅ FIX
  Future<Post> updatePost(Post post);
  Future<void> deletePost(int id);
}