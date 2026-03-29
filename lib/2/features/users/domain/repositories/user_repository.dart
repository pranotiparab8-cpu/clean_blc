import '../entities/user1.dart';

abstract class UserRepository1 {
  Future<List<User1>> getUsers1();
}