import 'package:fpdart/fpdart.dart';
import 'package:clean_post_app/core/error/failure/failure.dart';
import 'package:clean_post_app/features/post_feature/domain/entities/post_entity.dart';

abstract class PostRepository {
  Future<Either<Failure,List<PostEntity>>> getPosts();
  Future<Either<Failure, PostEntity>> getPost(int id);
  Future<Either<Failure, PostEntity>> addPost(PostEntity post);
  Future<Either<Failure, PostEntity>> updatePost(PostEntity post);
  Future<Either<Failure, void>> deletePost(int id);
}
