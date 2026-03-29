import '../../../../core/network/rest_client_service.dart';
import '../models/user_model.dart';

class UserRemoteDataSource {
  final RestClientService client;

  UserRemoteDataSource(this.client);

  Future<List<UserModel>> getUsers() async {
    final res = await client.get('/users');

    return (res.data as List)
        .map((e) => UserModel.fromJson(e))
        .toList();
  }
}