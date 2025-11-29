import 'package:clean_post_app/config/theme/app_theme.dart';
import 'package:clean_post_app/features/post_feature/domain/entities/post_entity.dart';
import 'package:clean_post_app/features/post_feature/presentations/bloc/bloc/post_bloc.dart';
import 'package:clean_post_app/features/post_feature/presentations/pages/post_list_page.dart';
import 'package:clean_post_app/features/post_feature/presentations/widgets/loading_widget.dart';
import 'package:clean_post_app/features/post_feature/presentations/widgets/post_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';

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
    return BlocProvider(
      create: (context) => di.sl<PostBloc>(),
      child: MaterialApp(
        title: 'Flutter Demo',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.appTheme,
        home: PostListPage(),
      ),
    );
  }
}
