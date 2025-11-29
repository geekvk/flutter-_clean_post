import 'package:clean_post_app/config/routes/app_routes.dart';
import 'package:clean_post_app/features/post_feature/presentations/bloc/bloc/post_bloc.dart';
import 'package:clean_post_app/features/post_feature/presentations/pages/error_page.dart';
import 'package:clean_post_app/features/post_feature/presentations/pages/post_details_page.dart';
import 'package:clean_post_app/features/post_feature/presentations/pages/post_list_page.dart';
import 'package:clean_post_app/injection_container.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class AppRouter {
  static final GoRouter router = GoRouter(
    debugLogDiagnostics: true, // false in production
    initialLocation: AppRoutes.home,
    routes: [
      GoRoute(
        path: AppRoutes.home,
        name: AppRoutes.homeName,
        builder: (context, state) => BlocProvider(
          create: (_) => sl<PostBloc>(),
          child: const PostListPage(),
        )
      ),
      GoRoute(
        path: AppRoutes.postDetails,
        name: AppRoutes.postDetailsName,
        builder: (context, state){
          final postId = int.tryParse(state.pathParameters['id'] ?? '');
          if(postId == null){
            return const ErrorPage(message: "Invalid post ID");
          }
          return BlocProvider(
            create: (_) => sl<PostBloc>(),
            child: PostDetailsPage(postId : postId),
          );
        }
      ),
    ],
    errorBuilder: (context, state) => ErrorPage(
      message: state.error?.toString() ?? "Page not found"
    ),
    redirect: (context, state){
      return null;
    }
  );
}