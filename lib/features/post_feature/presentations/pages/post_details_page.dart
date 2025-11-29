import 'package:clean_post_app/features/post_feature/presentations/bloc/bloc/post_bloc.dart';
import 'package:clean_post_app/features/post_feature/presentations/bloc/bloc/post_event.dart';
import 'package:clean_post_app/features/post_feature/presentations/bloc/bloc/post_state.dart';
import 'package:clean_post_app/features/post_feature/presentations/widgets/loading_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class PostDetailsPage extends StatefulWidget {
  final int postId;
  const PostDetailsPage({super.key, required this.postId});

  @override
  State<PostDetailsPage> createState() => _PostDetailsPageState();
}

class _PostDetailsPageState extends State<PostDetailsPage> {
  @override
  void initState(){
    super.initState();
    context.read<PostBloc>().add(GetPostEvent(widget.postId));
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Post Details"),
      ),
      body: BlocConsumer<PostBloc, PostState>( 
        listener: (context,state){
          if(state is PostDeleteSuccess){
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content:Text(state.message),
                backgroundColor: Colors.green, 
              )
            );
            context.pop();
          }
          if(state is PostError){
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content:Text(state.message),
                backgroundColor: Colors.red, 
              )
            );
            context.pop();
          }
        },
         builder: (context,state){
          if(state is PostLoading){
            return const LoadingWidget();
          }
          if(state is PostLoaded){
            final post = state.post;
            return SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          post.title
                        ),
                        const SizedBox(height: 16,),
                        Text(post.body)
                      ],
                    ),
                  ),
                )
                ],
              ),
            );
          }
          if(state is PostError){
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.error_outline, size: 64, color: Colors.red,),
                  const SizedBox(height: 16,),
                  Text(state.message),
                  ElevatedButton(
                    onPressed: (){
                      context.read<PostBloc>().add(GetPostEvent(widget.postId));
                    }, 
                    child: const Text('Retry')
                  )
                ],
              ),
            );
          }
          return SizedBox();
        },
        
      ),
    );
  }
}