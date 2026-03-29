import 'package:bloc_proj/2/features/users/domain/entities/user1.dart';
import 'package:bloc_proj/2/features/users/domain/repositories/user_repository.dart';

class GetUsers1 {
  final UserRepository1 userRepository1;

  GetUsers1(this.userRepository1);

  Future<List<User1>> call() async {
    return await userRepository1.getUsers1();
  }
}