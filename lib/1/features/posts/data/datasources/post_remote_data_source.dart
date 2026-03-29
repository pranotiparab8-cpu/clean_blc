import '../../../../core/network/rest_client_service.dart';
import '../model/post_model.dart';

class PostRemoteDataSource {
  final RestClientService client;

  PostRemoteDataSource(this.client);

  Future<List<PostModel>> getPosts() async {
    final res = await client.get('/posts');

    return (res.data as List)
        .map((e) => PostModel.fromJson(e))
        .toList();
  }

  // ✅ MUST accept PostModel ONLY
  Future<PostModel> addPost(PostModel post) async {
    final res = await client.post('/posts', post.toJson());

    final data = Map<String, dynamic>.from(res.data);

    return PostModel.fromJson(data);
  }

  // ✅ MUST accept PostModel ONLY
  Future<PostModel> updatePost(PostModel post) async {
    final res =
    await client.put('/posts/${post.id}', post.toJson());

    final data = Map<String, dynamic>.from(res.data);

    return PostModel.fromJson(data);
  }

  Future<void> deletePost(int id) async {
    await client.delete('/posts/$id');
  }
}