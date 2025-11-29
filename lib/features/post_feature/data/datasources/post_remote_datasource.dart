import 'package:clean_post_app/features/post_feature/data/models/post_model.dart';

abstract class PostRemoteDatasource {
  Future<List<PostModel>> getPosts();
  Future<PostModel>getPost(int id);
  Future<PostModel>createPost(PostModel post);
  Future<PostModel>updatePost(PostModel post);
  Future<void>deletePost(int id);
}
