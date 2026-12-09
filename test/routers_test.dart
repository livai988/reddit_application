import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:reddit_application/features/auth/controller/auth_controller.dart';
import 'package:reddit_application/features/user/controller/user_profile_controller.dart';
import 'package:reddit_application/models/user_models.dart';
import 'package:reddit_application/routers.dart';

void main() {
  testWidgets('returns to the profile after one successful save', (
    tester,
  ) async {
    final previousErrorHandler = FlutterError.onError;
    FlutterError.onError = (details) {
      if (details.exception is NetworkImageLoadException) return;
      previousErrorHandler?.call(details);
    };
    addTearDown(() => FlutterError.onError = previousErrorHandler);

    const user = UserModel(
      name: 'Test User',
      profilePic: 'https://example.com/profile.png',
      banner: 'https://example.com/banner.png',
      uid: 'test-user',
      isAuthenticated: 'true',
      karma: 0,
      awards: [],
    );
    final container = ProviderContainer(
      overrides: [
        authStateChangeProvider.overrideWith((ref) => const Stream.empty()),
        getUserDataProvider(user.uid).overrideWith((ref) => Stream.value(user)),
        userProfileControllerProvider.overrideWith(
          _SuccessfulUserProfileController.new,
        ),
      ],
    );

    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: const _RouterTestApp(),
      ),
    );
    final router = container.read(routersProvider);
    router.go('/u/${user.uid}');
    await tester.pumpAndSettle();

    expect(find.text('u/${user.name}'), findsOneWidget);

    await tester.tap(find.text('Edit Profile'));
    await tester.pumpAndSettle();
    expect(find.text('Edit Profile'), findsOneWidget);

    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();

    expect(find.text('Save'), findsNothing);
    expect(find.text('u/${user.name}'), findsOneWidget);

    await tester.pumpWidget(const SizedBox.shrink());
    container.dispose();
  });
}

class _RouterTestApp extends ConsumerWidget {
  const _RouterTestApp();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return MaterialApp.router(routerConfig: ref.watch(routersProvider));
  }
}

class _SuccessfulUserProfileController extends UserProfileController {
  @override
  Future<void> editProfile(
    File? profileFile,
    File? bannerFile,
    String name,
  ) async {
    state = const AsyncValue<void>.data(null);
  }
}
