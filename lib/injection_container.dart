import 'package:clean_post_app/core/network/api_client.dart';
import 'package:clean_post_app/features/post_feature/data/datasources/post_remote_datasource.dart';
import 'package:clean_post_app/features/post_feature/data/datasources/post_remote_datasource_impl.dart';
import 'package:clean_post_app/features/post_feature/domain/repositories/post_repository.dart';
import 'package:clean_post_app/features/post_feature/domain/repositories/post_repository_impl.dart';
import 'package:clean_post_app/features/post_feature/domain/usecases/create_post_usecase.dart';
import 'package:clean_post_app/features/post_feature/domain/usecases/delete_post_usecase.dart';
import 'package:clean_post_app/features/post_feature/domain/usecases/get_post_usecase.dart';
import 'package:clean_post_app/features/post_feature/domain/usecases/get_posts_usecase.dart';
import 'package:clean_post_app/features/post_feature/domain/usecases/update_post_usecase.dart';
import 'package:clean_post_app/features/post_feature/presentations/bloc/bloc/post_bloc.dart';
import 'package:get_it/get_it.dart';

final sl = GetIt.instance;

Future<void> init() async{
  sl.registerFactory(
    () => PostBloc(
      getPostsUsecase: sl(), 
      getPostUsecase: sl(), 
      createPostUsecase: sl(), 
      updatePostUsecase: sl(), 
      deletePostUsecase: sl()
    ),
  );

  sl.registerLazySingleton(() => GetPostsUsecase(sl()));
  sl.registerLazySingleton(() => GetPostUsecase(sl()));
  sl.registerLazySingleton(() => CreatePostUsecase(sl()));
  sl.registerLazySingleton(() => UpdatePostUsecase(sl()));
  sl.registerLazySingleton(() => DeletePostUsecase(sl()));

  sl.registerLazySingleton<PostRepository>(
    () => PostRepositoryImpl(sl()),
  );
  sl.registerLazySingleton<PostRemoteDatasource>(
    () => PostRemoteDatasourceImpl(sl()),
  );
  sl.registerLazySingleton(() => ApiClient());

}