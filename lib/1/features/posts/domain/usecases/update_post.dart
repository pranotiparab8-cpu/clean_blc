import '../entities/post.dart';
import '../repositories/post_repository.dart';

class UpdatePost {
  final PostRepository repo;

  UpdatePost(this.repo);

  Future<Post> call(Post post) async {   // ✅ FIX
    return await repo.updatePost(post);  // ✅ RETURN VALUE
  }
}