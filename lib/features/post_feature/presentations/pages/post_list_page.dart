import 'package:clean_post_app/config/theme/app_theme.dart';
import 'package:clean_post_app/features/post_feature/presentations/bloc/bloc/post_state.dart';
import 'package:clean_post_app/features/post_feature/presentations/widgets/loading_widget.dart';
import 'package:clean_post_app/features/post_feature/presentations/widgets/post_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../bloc/bloc/post_bloc.dart';
import '../bloc/bloc/post_event.dart';

class PostListPage extends StatefulWidget {
  const PostListPage({super.key});

  @override
  State<PostListPage> createState() => _PostListPageState();
}

class _PostListPageState extends State<PostListPage> {
  @override
  void initState(){
    super.initState();
    context.read<PostBloc>().add(const GetPostsEvent());
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Posts'),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: (){
              context.read<PostBloc>().add(const GetPostsEvent());
            },
            tooltip: 'Refresh',
          )
        ],
      ),
      body: BlocConsumer<PostBloc, PostState>(
        listener: (context, state){
          if(state is PostDeleteSuccess){
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.message),
                backgroundColor: Colors.green,
              )
            );
            context.read<PostBloc>().add(const GetPostsEvent());
          }
          if(state is PostError){
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.message),
                backgroundColor: Colors.red,
              )
            );
          }
        },
        builder: (context, state){
          if(state is PostLoading){
            return const LoadingWidget();
          }
          if(state is PostLoaded){
            final post = state.post;
            return SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(
                        Icons.article,
                        color: AppTheme.appTheme.primaryColor,
                      ),
                      const SizedBox(width: 8,),
                      Text(
                        'Title',
                        style: TextStyle(
                          color: Colors.green
                        ),
                      ),
                      const SizedBox(height: 8,),
                      Text(
                        post.title
                      )
                    ],
                  )
                ],
              ),
            );
          }
          
          if(state is PostError){
            return Center(
              child: Column(
                children: [
                  Icon(
                    Icons.error_outline,
                    size: 64,
                    color: Colors.red[300],
                  )
                ],
              ),
            );
          }
          if(state is PostsLoaded){
            return ListView.builder(
              itemCount: state.posts.length,
              padding: const EdgeInsets.symmetric(vertical: 8),
              itemBuilder: (context, index){
                final post = state.posts[index];
                return PostCard(
                  post: post, 
                  onTap: (){
                    context.push('/post/${post.id}');
                  }, 
                  onDelete: (){
                    context.read<PostBloc>().add(DeletePostEvent(post.id));
                  }
                );
              }
            );
          }
          return const SizedBox.shrink();
        }
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: (){
          context.push('/post/create');
        }, 
        icon: const Icon(Icons.add),
        label: const Text('New Post')
      ),
    );
  }
}
Widget _buildInfoRow(
  BuildContext context, {
    required IconData icon,
    required String label,
    required String value
  }){
    return Row(
      children: [
        Icon(icon, size: 20, color: Colors.grey[600],),
        const SizedBox(width: 8,),
        Text('$label')
      ],
    );
  }