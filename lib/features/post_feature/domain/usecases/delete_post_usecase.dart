import 'package:clean_post_app/core/error/failure/failure.dart';
import 'package:clean_post_app/core/use_cases/usecase.dart';
import 'package:clean_post_app/features/post_feature/domain/repositories/post_repository.dart';
import 'package:fpdart/src/either.dart';

class DeletePostUsecase implements UseCase<void, int>{
  final PostRepository postRepository;

  DeletePostUsecase(this.postRepository);

  @override
  Future<Either<Failure, void>> call(int params) async {
    return await postRepository.deletePost(params);
  }
  
}