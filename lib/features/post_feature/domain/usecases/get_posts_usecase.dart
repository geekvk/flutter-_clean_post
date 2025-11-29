import 'package:clean_post_app/core/error/failure/failure.dart';
import 'package:clean_post_app/core/use_cases/usecase.dart';
import 'package:clean_post_app/features/post_feature/domain/entities/post_entity.dart';
import 'package:clean_post_app/features/post_feature/domain/repositories/post_repository.dart';
import 'package:fpdart/src/either.dart';

class GetPostsUsecase implements UseCase<List<PostEntity>, NoParams>{
  final PostRepository postRepository;

  GetPostsUsecase(this.postRepository);
  @override
  Future<Either<Failure, List<PostEntity>>> call(NoParams params) async{
    return await postRepository.getPosts();
  }
}