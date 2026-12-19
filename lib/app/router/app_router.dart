import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:bildora/features/auth/presentation/pages/sign_in_page.dart';
import 'package:bildora/features/auth/presentation/state/auth_state.dart';

// Temporary placeholder page for projects
class ProjectsPage extends StatelessWidget {
  const ProjectsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('پروژه‌ها'),
      ),
      body: const Center(
        child: Text('لیست پروژه‌ها'),
      ),
    );
  }
}

// Router provider
final routerProvider = Provider<GoRouter>((ref) {
  final authState = ref.watch(authProvider);

  return GoRouter(
    initialLocation: '/sign-in',
    redirect: (context, state) {
      final isAuthenticated = authState.isAuthenticated;
      final isSignInPage = state.matchedLocation == '/sign-in';

      // If not authenticated and not on sign-in page, redirect to sign-in
      if (!isAuthenticated && !isSignInPage) {
        return '/sign-in';
      }

      // If authenticated and on sign-in page, redirect to projects
      if (isAuthenticated && isSignInPage) {
        return '/projects';
      }

      // No redirect needed
      return null;
    },
    routes: [
      GoRoute(
        path: '/sign-in',
        builder: (context, state) => const SignInPage(),
      ),
      GoRoute(
        path: '/projects',
        builder: (context, state) => const ProjectsPage(),
      ),
    ],
  );
});
