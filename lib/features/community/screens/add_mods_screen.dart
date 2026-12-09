import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:reddit_application/core/comman/error_text.dart';
import 'package:reddit_application/core/comman/loader.dart';
import 'package:reddit_application/core/utils.dart';
import 'package:reddit_application/features/auth/controller/auth_controller.dart';
import 'package:reddit_application/features/community/controller/community_controller.dart';

class AddModsScreen extends ConsumerStatefulWidget {
  final String name;
  const AddModsScreen({super.key, required this.name});

  @override
  ConsumerState<AddModsScreen> createState() => _AddModsScreenState();
}

class _AddModsScreenState extends ConsumerState<AddModsScreen> {
  final Set<String> _initializedUids = {};
  final Set<String> _selectedUids = {};

  void toggleMods(String uid, bool isSelected) {
    if (isSelected) {
      setState(() {
        _selectedUids.add(uid);
      });
    } else {
      setState(() {
        _selectedUids.remove(uid);
      });
    }
  }

  void saveMods() async {
    await ref
        .watch(communityControllerProvider.notifier)
        .addMods(widget.name, _selectedUids.toList());

    if (!mounted) return;

    ref
        .read(communityControllerProvider)
        .whenOrNull(
          data: (_) {
            showSnackBar(context, 'Mods added successfully');
            context.pop();
          },
          error: (error, stackTrace) {
            showSnackBar(context, error.toString());
          },
        );
  }

  @override
  Widget build(BuildContext context) {
    final isSaving = ref.watch(communityControllerProvider).isLoading;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Add Mods'),
        actions: [
          IconButton(
            onPressed: isSaving ? null : saveMods,
            icon: isSaving
                ? const Center(child: Loader())
                : const Icon(Icons.done),
          ),
        ],
      ),
      body: ref
          .watch(getUserCommunityByNameProvider(widget.name))
          .when(
            data: (community) {
              return ListView.builder(
                itemCount: community.members.length,
                itemBuilder: (BuildContext context, int index) {
                  final member = community.members[index];

                  return ref
                      .watch(getUserDataProvider(member))
                      .when(
                        data: (user) {
                          if (!_initializedUids.contains(member)) {
                            _initializedUids.add(member);
                            if (community.mods.contains(member)) {
                              _selectedUids.add(member);
                            }
                          }
                          return CheckboxListTile(
                            value: _selectedUids.contains(member),
                            onChanged: (val) {
                              if (val!) {
                                toggleMods(member, true);
                              } else {
                                toggleMods(member, false);
                              }
                            },
                            title: Text(user.name),
                          );
                        },
                        error: (error, stackTrace) =>
                            Center(child: ErrorText(text: error.toString())),
                        loading: () => const Center(child: Loader()),
                      );
                },
              );
            },
            error: (error, stackTrace) =>
                Center(child: ErrorText(text: error.toString())),
            loading: () => const Center(child: Loader()),
          ),
    );
  }
}
