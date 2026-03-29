import '../../domain/entities/user1.dart';

class UserModel1 extends User1 {
  UserModel1({
    required super.id,
    required super.name,
  });

  factory UserModel1.fromJson(Map<String, dynamic> json){
    return UserModel1(
        id: json['id'],
        name: json['name'],
    );
  }
}