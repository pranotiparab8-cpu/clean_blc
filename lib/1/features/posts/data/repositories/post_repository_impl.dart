import '../../domain/entities/post.dart';
import '../../domain/repositories/post_repository.dart';
import '../datasources/post_remote_data_source.dart';
import '../model/post_model.dart';

class PostRepositoryImpl implements PostRepository {
  final PostRemoteDataSource remote;

  PostRepositoryImpl(this.remote);

  @override
  Future<List<Post>> getPosts() async {
    return await remote.getPosts();
  }

  @override
  Future<Post> addPost(Post post) async {
    // final model = PostModel(
    //   id: post.id,
    //   title: post.title,
    //   body: post.body,
    // );
    final model = PostModel.fromEntity(post);
    final result = await remote.addPost(model);
    print("Entity type: ${post.runtimeType}");
    print("Model type: ${model.runtimeType}");
    return result;
  }

  @override
  Future<Post> updatePost(Post post) async {
    // final model = PostModel(
    //   id: post.id,
    //   title: post.title,
    //   body: post.body,
    // );
    final model = PostModel.fromEntity(post);
    final result = await remote.updatePost(model);
    print("Entity type: ${post.runtimeType}");
    print("Model type: ${model.runtimeType}");
    return result;
  }

  @override
  Future<void> deletePost(int id) async {
    await remote.deletePost(id);
  }
}