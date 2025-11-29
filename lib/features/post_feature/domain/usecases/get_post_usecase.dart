import 'package:clean_post_app/core/error/failure/failure.dart';
import 'package:clean_post_app/core/use_cases/usecase.dart';
import 'package:clean_post_app/features/post_feature/domain/entities/post_entity.dart';
import 'package:clean_post_app/features/post_feature/domain/repositories/post_repository.dart';
import 'package:fpdart/src/either.dart';

class GetPostUsecase implements UseCase<PostEntity, int>{
  final PostRepository postRepository;

  GetPostUsecase(this.postRepository);

  @override
  Future<Either<Failure, PostEntity>> call(int params) async {
    return await postRepository.getPost(params);
  }


  
}