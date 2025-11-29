// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:clean_post_app/config/routes/app_routes.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class ErrorPage extends StatelessWidget {
  final String message;
  const ErrorPage({
   super.key,
    required this.message,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Error"),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.error_outline,
              size: 64,
              color: Colors.red[300],
            ),
            const SizedBox(height: 16,),
            const Text(
              "404 - Page not found",
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold
              ),
            ),
            const SizedBox(height: 24,),
            ElevatedButton.icon(
              onPressed: () => context.go(AppRoutes.home), 
              label: const Text("Go Home")
            )
          ],
        ),
      ),
    );
  }
}
