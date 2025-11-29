import 'package:clean_post_app/core/error/exception/app_exception.dart';
import 'package:clean_post_app/core/error/failure/failure.dart';
import 'package:clean_post_app/features/post_feature/data/datasources/post_remote_datasource.dart';
import 'package:clean_post_app/features/post_feature/data/models/post_model.dart';
import 'package:clean_post_app/features/post_feature/domain/entities/post_entity.dart';
import 'package:clean_post_app/features/post_feature/domain/repositories/post_repository.dart';
import 'package:fpdart/src/either.dart';

class PostRepositoryImpl implements PostRepository{
  final PostRemoteDatasource datasource;
  PostRepositoryImpl(this.datasource);

  @override
  Future<Either<Failure, PostEntity>> addPost(PostEntity post) async{
    try{
      final postModel = PostModel.fromEntity(post);
      final createdPost = await datasource.createPost(postModel);
      return Right(createdPost);
    }on ServerException catch(e){
      return Left(ServerFailure(e.message));
    } on NetworkException catch(e){
      return Left(NetworkFailure(e.message));
    } catch(e){
      return Left(UnExpectedFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> deletePost(int id) async{
    try{
      await datasource.deletePost(id);
      return const Right(null);
    }on ServerException catch(e){
      return Left(ServerFailure(e.message));
    } on NetworkException catch(e){
      return Left(NetworkFailure(e.message));
    } catch(e){
      return Left(UnExpectedFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, PostEntity>> getPost(int id) async {
    try{
      final post = await datasource.getPost(id);
      return Right(post);
    }on ServerException catch(e){
      return Left(ServerFailure(e.message));
    } on NetworkException catch(e){
      return Left(NetworkFailure(e.message));
    } catch(e){
      return Left(UnExpectedFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<PostEntity>>> getPosts() async {
    try{
      final remotePosts = await datasource.getPosts();
      return Right(remotePosts);
    } on ServerException catch(e){
      return Left(ServerFailure(e.message));
    } on NetworkException catch(e){
      return Left(NetworkFailure(e.message));
    } catch(e){
      return Left(UnExpectedFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, PostEntity>> updatePost(PostEntity post) async {
    try{
      final postModel = PostModel.fromEntity(post);
      final updatedPost = await datasource.updatePost(postModel);
      return Right(updatedPost);
    }on ServerException catch(e){
      return Left(ServerFailure(e.message));
    } on NetworkException catch(e){
      return Left(NetworkFailure(e.message));
    } catch(e){
      return Left(UnExpectedFailure(e.toString()));
    }
  }

  
}