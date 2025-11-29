import 'package:clean_post_app/core/error/failure/failure.dart';
import 'package:clean_post_app/core/use_cases/usecase.dart';
import 'package:clean_post_app/features/post_feature/domain/entities/post_entity.dart';
import 'package:clean_post_app/features/post_feature/domain/repositories/post_repository.dart';
import 'package:fpdart/fpdart.dart';
import 'package:fpdart/src/either.dart';


class CreatePostUsecase implements UseCase<PostEntity, PostEntity> {
  final PostRepository postRepository;
  
  CreatePostUsecase(this.postRepository);
  @override
  Future<Either<Failure, PostEntity>> call(PostEntity params) async {
    if(params.title.isEmpty){
      return const Left(UnExpectedFailure('Title cannot be empty'));
    }
    return await postRepository.addPost(params);
  }

  

}