import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../domain/entities/post.dart';
import '../../../domain/usecases/add_post.dart';
import '../../../domain/usecases/delete_post.dart';
import '../../../domain/usecases/get_posts.dart';
import '../../../domain/usecases/update_post.dart';
import 'post_event.dart';
import 'post_state.dart';

class PostBloc extends Bloc<PostEvent, PostState> {
  final GetPosts getPosts;
  final AddPost addPost;
  final UpdatePost updatePost;
  final DeletePost deletePost;

  List<Post> currentPosts = [];

  PostBloc(this.getPosts, this.addPost, this.updatePost, this.deletePost)
      : super(PostInitial()) {

    on<GetPostsEvent>((event, emit) async {
      emit(PostLoading());
      try {
        currentPosts = await getPosts();
        emit(PostLoaded(List.from(currentPosts)));
      } catch (_) {
        emit(PostError());
      }
    });

    on<AddPostEvent>((event, emit) async {
      try {
        final newPost = Post(
          id: DateTime.now().millisecondsSinceEpoch,
          title: event.title,
          body: event.body,
        );

        final result = await addPost(newPost); // ✅ GET RESPONSE

        currentPosts.insert(0, result); // ✅ USE RESULT (PostModel)

        emit(PostLoaded(List.from(currentPosts)));
      } catch (e) {
        print("ADD ERROR: $e");
      }
    });

    on<UpdatePostEvent>((event, emit) async {
      try {
        final updatedPost = await updatePost(event.post); // ✅ get response

        final index =
        currentPosts.indexWhere((e) => e.id == event.post.id);

        currentPosts[index] = updatedPost; // ✅ use response

        emit(PostLoaded(List.from(currentPosts)));
      } catch (e) {
        print("UPDATE ERROR: $e");
        emit(PostError());
      }
    });

    on<DeletePostEvent>((event, emit) async {
      try {
        await deletePost(event.id);

        currentPosts.removeWhere((e) => e.id == event.id);

        emit(PostLoaded(List.from(currentPosts)));
      } catch (e) {
        print("DELETE ERROR: $e");
        emit(PostError());
      }
    });
  }
}