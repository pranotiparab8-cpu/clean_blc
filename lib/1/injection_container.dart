import 'package:get_it/get_it.dart';
import 'package:dio/dio.dart';

import 'core/network/rest_client_service.dart';
import 'features/auth/auth/presentation/blocs/logout/logout_bloc.dart';
import 'features/posts/data/datasources/post_remote_data_source.dart';
import 'features/posts/data/repositories/post_repository_impl.dart';
import 'features/posts/domain/repositories/post_repository.dart';
import 'features/posts/domain/usecases/add_post.dart';
import 'features/posts/domain/usecases/delete_post.dart';
import 'features/posts/domain/usecases/get_posts.dart';
import 'features/posts/domain/usecases/update_post.dart';
import 'features/posts/presentation/blocs/post/post_bloc.dart';
import 'features/users/data/datasources/user_remote_data_source.dart';
import 'features/users/data/repositories/user_repository_impl.dart';
import 'features/users/domain/repositories/user_repository.dart';
import 'features/users/domain/usecases/get_users.dart';
import 'features/users/presentation/blocs/user/user_bloc.dart';

// AUTH
final sl = GetIt.instance;

void init() {

  //! CORE
  sl.registerLazySingleton(() => Dio());
  sl.registerLazySingleton(() => RestClientService(sl()));

  //! POSTS
  sl.registerLazySingleton<PostRemoteDataSource>(() => PostRemoteDataSource(sl()));
  sl.registerLazySingleton<PostRepository>(() => PostRepositoryImpl(sl()));
  //sl.registerLazySingleton(() => GetPosts(sl()));
  sl.registerLazySingleton<GetPosts>(() => GetPosts(sl()));
  sl.registerLazySingleton<AddPost>(() => AddPost(sl()));
  sl.registerLazySingleton<UpdatePost>(() => UpdatePost(sl()));
  sl.registerLazySingleton<DeletePost>(() => DeletePost(sl()));
  sl.registerFactory<PostBloc>(
        () => PostBloc(
      sl<GetPosts>(),
      sl<AddPost>(),
      sl<UpdatePost>(),
      sl<DeletePost>(),
    ),
  );

  //! USERS
  sl.registerLazySingleton(() => UserRemoteDataSource(sl()));
  sl.registerLazySingleton<UserRepository>(() => UserRepositoryImpl(sl()));
  sl.registerLazySingleton(() => GetUsers(sl()));
  sl.registerFactory(() => UserBloc(sl()));

  //! AUTH
  sl.registerFactory(() => LogoutBloc());
}