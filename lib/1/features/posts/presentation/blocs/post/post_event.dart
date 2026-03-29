import 'package:equatable/equatable.dart';

import '../../../domain/entities/post.dart';

abstract class PostEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class GetPostsEvent extends PostEvent {}

class AddPostEvent extends PostEvent {
  final String title;
  final String body;

  AddPostEvent(this.title, this.body);
}

class UpdatePostEvent extends PostEvent {
  final Post post;

  UpdatePostEvent(this.post);
}

class DeletePostEvent extends PostEvent {
  final int id;

  DeletePostEvent(this.id);
}