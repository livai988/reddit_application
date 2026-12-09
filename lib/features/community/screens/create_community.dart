import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:reddit_application/core/comman/loader.dart';
import 'package:reddit_application/core/utils.dart';
import 'package:reddit_application/features/community/controller/community_controller.dart';

class CreateCommunityScreen extends ConsumerStatefulWidget {
  const CreateCommunityScreen({super.key});

  @override
  ConsumerState<CreateCommunityScreen> createState() =>
      _CreateCommunityScreenState();
}

class _CreateCommunityScreenState extends ConsumerState<CreateCommunityScreen> {
  late TextEditingController communityNameController;

  @override
  void initState() {
    super.initState();
    communityNameController = TextEditingController();
  }

  Future<void> createCommunity() async {
    await ref
        .read(communityControllerProvider.notifier)
        .createCommunity(communityNameController.text.trim());

    if (!mounted) return;

    ref
        .read(communityControllerProvider)
        .whenOrNull(
          data: (_) {
            context.go('/');
            showSnackBar(context, 'Community created successfully');
          },
          error: (error, stackTrace) {
            showSnackBar(context, error.toString());
          },
        );
  }

  @override
  void dispose() {
    communityNameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final communityState = ref.watch(communityControllerProvider);
    final isLoading = communityState.isLoading;
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Create a community'),
        centerTitle: true,
      ),
      body: isLoading
          ? const Center(child: Loader())
          : Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Community Name'),
                  const SizedBox(height: 10),
                  TextField(
                    controller: communityNameController,
                    maxLength: 21,
                    decoration: InputDecoration(
                      hintText: 'r/Community_name',
                      filled: true,
                      fillColor: colorScheme.surfaceContainerHighest,
                      border: InputBorder.none,
                      contentPadding: const EdgeInsets.all(18),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(4),
                        borderSide: BorderSide(
                          color: colorScheme.outline,
                          width: 1,
                        ),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(4),
                        borderSide: BorderSide(
                          color: colorScheme.primary,
                          width: 1,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 30),
                  ElevatedButton(
                    onPressed: communityState.isLoading
                        ? null
                        : createCommunity,
                    style: ElevatedButton.styleFrom(
                      minimumSize: const Size(double.infinity, 50),
                      backgroundColor: colorScheme.primary,
                      foregroundColor: colorScheme.onPrimary,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                    ),
                    child: const Text(
                      'Create Community',
                      style: TextStyle(fontSize: 16),
                    ),
                  ),
                ],
              ),
            ),
    );
  }
}
