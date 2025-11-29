// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:clean_post_app/core/use_cases/usecase.dart';
import 'package:clean_post_app/features/post_feature/domain/entities/post_entity.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:clean_post_app/features/post_feature/domain/usecases/create_post_usecase.dart';
import 'package:clean_post_app/features/post_feature/domain/usecases/delete_post_usecase.dart';
import 'package:clean_post_app/features/post_feature/domain/usecases/get_post_usecase.dart';
import 'package:clean_post_app/features/post_feature/domain/usecases/get_posts_usecase.dart';
import 'package:clean_post_app/features/post_feature/domain/usecases/update_post_usecase.dart';

import 'post_event.dart';
import 'post_state.dart';

class PostBloc extends Bloc<PostEvent,PostState> {
  final GetPostsUsecase getPostsUsecase;
  final GetPostUsecase getPostUsecase;
  final CreatePostUsecase createPostUsecase;
  final UpdatePostUsecase updatePostUsecase;
  final DeletePostUsecase deletePostUsecase;

  PostBloc({
    required this.getPostsUsecase,
    required this.getPostUsecase,
    required this.createPostUsecase,
    required this.updatePostUsecase,
    required this.deletePostUsecase,
  }) : super(const PostInitial()){
    on<GetPostsEvent>(_onGetPosts);
    on<GetPostEvent>(_onGetPost);
    on<CreatePostEvent>(_onCreatePost);
    on<UpdatePostEvent>(_onUpdatePost);
    on<DeletePostEvent>(_onDelete);

  }

  Future<void> _onGetPosts(
    GetPostsEvent event,
    Emitter<PostState> emit
  )async{
    emit(const PostLoading());
    final result = await getPostsUsecase(NoParams());
    result.fold(
      (failure) => emit(PostError(failure.message)),
      (posts) => emit(PostsLoaded(posts))
    );
  }

  Future<void> _onGetPost(
    GetPostEvent event,
    Emitter<PostState> emit
  )async{
    emit(const PostLoading());
    final result = await getPostUsecase(event.postId);
    result.fold(
      (failure) => emit(PostError(failure.message)),
      (post) => emit(PostLoaded(post))
    );
  }
  
  Future<void> _onCreatePost(
    CreatePostEvent event,
    Emitter<PostState> emit
  )async{
    emit(const PostLoading());
    final post = PostEntity(
      id: 0, 
      userId: event.userId, 
      title: event.title, 
      body: event.body
    );
    final result = await createPostUsecase(post);
    result.fold(
      (failure) => emit(PostError(failure.message)),
      (createdPost) => emit(
        PostOperationSuccess(
          postEntity: createdPost, 
          message: 'Post created sucessfully'
        )
      )
    );
  }
  Future<void>_onUpdatePost(
    UpdatePostEvent event,
    Emitter<PostState> emit
  )async{
    emit(const PostLoading());
    final result = await updatePostUsecase(event.postEntity);
    result.fold(
      (failure) => emit(PostError(failure.message)),
      (updatedPost) => emit(
        PostOperationSuccess(postEntity: updatedPost, message: 'Post updated sucessfull')
      ));
  }

  Future<void>_onDelete(
    DeletePostEvent event,
    Emitter<PostState> emit
  )async{
    emit(const PostLoading());
    final result = await deletePostUsecase(event.postId);
    result.fold(
      (failure) => emit(PostError(failure.message)), 
      (_) => emit(const PostDeleteSuccess("Post deleted"))
    );
  }
}


