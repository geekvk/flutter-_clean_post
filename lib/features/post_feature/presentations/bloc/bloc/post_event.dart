import 'package:clean_post_app/features/post_feature/domain/entities/post_entity.dart';
import 'package:equatable/equatable.dart';

abstract class PostEvent extends Equatable{
  const PostEvent();

  @override
  List<Object?> get props => [];
}

class GetPostEvent extends PostEvent{
  final int postId;
  const GetPostEvent(this.postId);

  @override
  List<Object?> get props => [postId];
}

class GetPostsEvent extends PostEvent{
  const GetPostsEvent();
}

class CreatePostEvent extends PostEvent{
  final String title;
  final String body;
  final int userId;

  const CreatePostEvent({
    required this.title,
    required this.body,
    required this.userId
  });

  @override
  List<Object?> get props => [title, body, userId];

}

class UpdatePostEvent extends PostEvent{
  final PostEntity postEntity;

  const UpdatePostEvent(this.postEntity);

  @override
  List<Object?> get props => [postEntity];

}

class DeletePostEvent extends PostEvent{
  final int postId;
  const DeletePostEvent(this.postId);

  @override
  List<Object?> get props => [postId];
}