import '../entities/post.dart';
import '../repositories/post_repository.dart';

class AddPost {
  final PostRepository repo;

  AddPost(this.repo);

  Future<Post> call(Post post) async {   // ✅ FIX HERE
    return await repo.addPost(post);     // ✅ RETURN VALUE
  }
}