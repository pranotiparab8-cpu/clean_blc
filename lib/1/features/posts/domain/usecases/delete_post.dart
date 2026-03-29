import '../repositories/post_repository.dart';

class DeletePost {
  final PostRepository repo;

  DeletePost(this.repo);

  Future<void> call(int id) async {
    await repo.deletePost(id);
  }
}