import 'package:clean_post_app/features/post_feature/domain/entities/post_entity.dart';

class PostModel extends PostEntity{
  const PostModel({
    required super.id,
    required super.title,
    required super.body,
    required super.userId
  });

  factory PostModel.fromJson(Map<String, dynamic>json){
    return PostModel(
      id: json['id'] as int, 
      title: json['title'] as String, 
      body: json['body'] as String, 
      userId: json['userId'] as int
    );
  }
  Map<String, dynamic> toJson(){
    return{
      'id' : id,
      'title' : title,
      'body' : body,
      'userId' : userId
    };
  }
  PostEntity toEntity(){
    return PostEntity(
      id: id, 
      userId: userId, 
      title: title, 
      body: body
    );
  }

  factory PostModel.fromEntity(PostEntity postEntity){
    return PostModel(
      id: postEntity.id, 
      title: postEntity.title, 
      body: postEntity.body, 
      userId: postEntity.userId
    );
  }
}