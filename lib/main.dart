import 'package:clean_post_app/config/routes/app_router.dart';
import 'package:clean_post_app/config/theme/app_theme.dart';
import 'package:clean_post_app/features/post_feature/presentations/bloc/bloc/post_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'injection_container.dart' as di;

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await di.init();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // return BlocProvider(
      // create: (context) => di.sl<PostBloc>(),
      // child: MaterialApp.router(
      return MaterialApp.router(
        debugShowCheckedModeBanner: false,
        theme: AppTheme.appTheme,
        routerConfig: AppRouter.router,
      );
    // );
  }
}
