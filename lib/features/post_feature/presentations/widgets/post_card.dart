import 'package:clean_post_app/features/post_feature/domain/entities/post_entity.dart';
import 'package:flutter/material.dart';

class PostCard extends StatelessWidget {
  final PostEntity post;
  final VoidCallback onTap;
  final VoidCallback onDelete;

  const PostCard({
    super.key, 
    required this.post, 
    required this.onTap, 
    required this.onDelete
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      elevation: 2,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(
                      post.title,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
    
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    )
                  ),
                  if(onDelete != null)
                    IconButton(
                      icon : const Icon(Icons.delete, color: Colors.red),
                      onPressed: () =>_showDeleteConfimation(context),
                      tooltip: 'Delete Post',
                    )
                ],
              ),
              const SizedBox(height: 8,),
              Text(
                post.body,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  color: Colors.grey[700],

                ),
                maxLines: 3,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 8,),

            ],
          ),
        ),
      ),
    );
  }
  void _showDeleteConfimation(BuildContext context){
  showDialog(
    context: context, 
    builder: (context) => AlertDialog(
      title : const Text('Delete Post'),
      content: const Text('Are you sure you want to delete this post?'),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context, true), 
          child: const Text('Cancel')
        ),
        TextButton(
          onPressed: () {
            Navigator.pop(context, true);
            onDelete?.call();
          }, 
          style: TextButton.styleFrom(foregroundColor: Colors.red),
          child: const Text('Delete')
        )
      ],
    )
  );
}
}


