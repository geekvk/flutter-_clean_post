import 'package:clean_post_app/features/post_feature/domain/entities/post_entity.dart';
import 'package:equatable/equatable.dart';

abstract class PostState extends Equatable{
  const PostState();

  @override
  // TODO: implement props
  List<Object?> get props => [];
}

class PostInitial extends PostState{
  const PostInitial();
}

class PostLoading extends PostState{
  const PostLoading();
}

class PostsLoaded extends PostState{
  final List<PostEntity> posts;

  const PostsLoaded(this.posts);
  @override
  // TODO: implement props
  List<Object?> get props => [posts];

}

class PostLoaded extends PostState{
  final PostEntity post;

  const PostLoaded(this.post);
  @override
  // TODO: implement props
  List<Object?> get props => [post];

}

class PostOperationSuccess extends PostState{
  final PostEntity postEntity;
  final String message;

  const PostOperationSuccess({
    required this.postEntity,
    required this.message
  });

  @override
  // TODO: implement props
  List<Object?> get props => [postEntity, message];
}

class PostDeleteSuccess extends PostState{
  final String message;

  const PostDeleteSuccess(this.message);
  @override
  // TODO: implement props
  List<Object?> get props => [message];

}

class PostError extends PostState{
  final String message;

  const PostError(this.message);
  @override
  // TODO: implement props
  List<Object?> get props => [message];

}