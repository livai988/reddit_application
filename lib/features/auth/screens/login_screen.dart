import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:reddit_application/core/comman/loader.dart';
import 'package:reddit_application/core/comman/sign_in_button.dart';
import 'package:reddit_application/core/constants/constants.dart';
import 'package:reddit_application/core/utils.dart';
import 'package:reddit_application/features/auth/controller/auth_controller.dart';

class LoginScreen extends ConsumerWidget {
  const LoginScreen({super.key});

  void signInAsGuest(WidgetRef ref) {
    ref.read(authControllerProvider.notifier).signInAsGuest(false);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.listen(authControllerProvider, (_, state) {
      state.whenOrNull(
        error: (err, stacktrace) => showSnackBar(context, err.toString()),
      );
    });
    ref.listen(userProfileProvider, (_, state) {
      state.whenOrNull(
        error: (err, stacktrace) => showSnackBar(context, err.toString()),
      );
    });

    final isLoading = ref.watch(authControllerProvider).isLoading;
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Image.asset(Constants.logoPath, height: 40),
        actions: [
          TextButton(
            onPressed: () => signInAsGuest(ref),
            child: const Text(
              'Skip',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
      body: isLoading
          ? Center(child: Loader())
          : Column(
              children: [
                const SizedBox(height: 20),
                const Text(
                  'Dive into anything',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 24,
                    letterSpacing: 0.5,
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(18.0),
                  child: Image.asset(Constants.emotePath, width: 300),
                ),
                const SizedBox(height: 20),
                const SignInButton(),
              ],
            ),
    );
  }
}
