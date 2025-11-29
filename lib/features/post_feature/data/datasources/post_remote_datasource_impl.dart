import 'package:clean_post_app/config/constants/api_constants.dart';
import 'package:clean_post_app/core/error/exception/app_exception.dart';
import 'package:clean_post_app/core/network/api_client.dart';
import 'package:clean_post_app/features/post_feature/data/datasources/post_remote_datasource.dart';
import 'package:clean_post_app/features/post_feature/data/models/post_model.dart';
import 'package:dio/dio.dart';

class PostRemoteDatasourceImpl implements PostRemoteDatasource{
  final ApiClient apiClient;

  PostRemoteDatasourceImpl(this.apiClient);
  @override
  Future<PostModel> createPost(PostModel post) async {
    try{
      final response = await apiClient.post(
        ApiConstants.posts,
        data: post.toJson()
      );
      if(response.statusCode == 201){
        return PostModel.fromJson(response.data);
      }else{
        throw ServerException(
          "Failed to create post", 
          response.statusCode
        );
      }
    }on DioException catch(e){
      throw _handleDioError(e);
    }catch(e){
      throw ServerException("Unexpected error ${e.toString()}", null);
    }
  }

  @override
  Future<void> deletePost(int id) async {
    try{
      final response = await apiClient.delete('${ApiConstants.posts}/$id');
      if(response.statusCode != 200){
        throw ServerException(
          "Failed to Delete Post",
          response.statusCode
        );
      }
    }on DioException catch(e){
      throw _handleDioError(e);
    }catch(e){
      throw ServerException("Unexpected error ${e.toString()}", null);
    }
  }

  @override
  Future<PostModel> getPost(int id)async {
    try{
      final response = await apiClient.get('${ApiConstants.posts}/$id');
      if(response.statusCode == 200){
        return PostModel.fromJson(response.data);
      }else{
        throw ServerException("Failed to Fetch Post", response.statusCode);
      }
    } on DioException catch(e){
      throw _handleDioError(e);
    }catch(e){
      throw ServerException("Unexpected Error ${e.toString()}", null);
    }
  }

  @override
  Future<List<PostModel>> getPosts() async {
    try{
      final response = await apiClient.get(ApiConstants.posts);
      if(response.statusCode == 200){
        final List<dynamic>jsonList = response.data;
        return jsonList.map((json) => PostModel.fromJson(json)).toList();
      }else {
        throw ServerException(
          "Failed to fetch Posts", 
          response.statusCode
        );
      }
    } on DioException catch(e){
      throw _handleDioError(e);
    }catch(e){
      throw ServerException("Unexpected Error ${e.toString()}", null);
    }
  }

  @override
  Future<PostModel> updatePost(PostModel post) async {
    try{
      final respose = await apiClient.put('${ApiConstants.posts}/${post.id}');
      if(respose.statusCode == 200){
        return PostModel.fromJson(respose.data);
      }else{
        throw ServerException(
          "Failed to update post", 
          respose.statusCode
        );
      }

    } on DioException catch(e){
      throw _handleDioError(e);
    }catch(e){
      throw ServerException("Unexpected Error ${e.toString()}", null);
    }
  }

}

AppException _handleDioError(DioException error){
  switch(error.type){
    case DioExceptionType.connectionTimeout:
    case DioExceptionType.sendTimeout:
    case DioExceptionType.receiveTimeout:
      return const NetworkException("Connection timeout");
    case DioExceptionType.connectionError:
      return const NetworkException("No Internet connection");
    case DioExceptionType.badResponse:
      return ServerException(
        error.response?.data['message'] ?? 'Server error', 
        error.response?.statusCode
      );
    case DioExceptionType.cancel:
      return ServerException("Request Cancel", null);
    default:
      return ServerException("Unexpected Error: ${error.message}", null);
  }
}