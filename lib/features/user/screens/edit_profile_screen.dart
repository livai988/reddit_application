import 'dart:io';

import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:reddit_application/core/comman/error_text.dart';
import 'package:reddit_application/core/comman/loader.dart';
import 'package:reddit_application/core/constants/constants.dart';
import 'package:reddit_application/core/utils.dart';
import 'package:reddit_application/features/auth/controller/auth_controller.dart';
import 'package:reddit_application/features/user/controller/user_profile_controller.dart';

class EditProfileScreen extends ConsumerStatefulWidget {
  final String uid;
  const EditProfileScreen({super.key, required this.uid});

  @override
  ConsumerState<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends ConsumerState<EditProfileScreen> {
  late TextEditingController nameController;
  File? bannerFile;
  File? profileFile;

  void selectBannerImage() async {
    final res = await pickImage();

    if (res != null) {
      setState(() {
        bannerFile = File(res.path!);
      });
    }
  }

  void selectProfileImage() async {
    final res = await pickImage();

    if (res != null) {
      setState(() {
        profileFile = File(res.path!);
      });
    }
  }

  Future<void> saveChanges() async {
    await ref
        .read(userProfileControllerProvider.notifier)
        .editProfile(profileFile, bannerFile, nameController.text.trim());

    if (!mounted) {
      return;
    }

    ref
        .read(userProfileControllerProvider)
        .whenOrNull(
          data: (_) {
            showSnackBar(context, 'User updated successfully');
            WidgetsBinding.instance.addPostFrameCallback((_) {
              if (mounted) context.pop();
            });
          },
          error: (error, stackTrace) {
            showSnackBar(
              context,
              '${error.toString()}, ${stackTrace.toString()}',
            );
          },
        );
  }

  @override
  void initState() {
    super.initState();
    nameController = TextEditingController(
      text: ref
          .watch(getUserDataProvider(widget.uid))
          .whenOrNull(data: (user) => user.name),
    );
  }

  @override
  void dispose() {
    nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isSaving = ref.watch(userProfileControllerProvider).isLoading;
    final colorScheme = Theme.of(context).colorScheme;

    return ref
        .watch(getUserDataProvider(widget.uid))
        .when(
          data: (user) => Scaffold(
            backgroundColor: Theme.of(context).scaffoldBackgroundColor,
            appBar: AppBar(
              title: const Text('Edit Profile'),
              centerTitle: false,
              actions: [
                TextButton(
                  onPressed: ref.watch(userProfileControllerProvider).isLoading
                      ? null
                      : saveChanges,
                  style: TextButton.styleFrom(
                    foregroundColor: colorScheme.primary,
                  ),
                  child: const Text('Save'),
                ),
              ],
            ),
            body: isSaving
                ? const Center(child: CircularProgressIndicator())
                : Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Column(
                      children: [
                        SizedBox(
                          height: 200,
                          child: Stack(
                            children: [
                              GestureDetector(
                                onTap: selectBannerImage,
                                child: DottedBorder(
                                  options: RoundedRectDottedBorderOptions(
                                    radius: const Radius.circular(8),
                                    dashPattern: const [8, 4],
                                    strokeCap: StrokeCap.round,
                                    color: Theme.of(context)
                                        .textTheme
                                        .bodyLarge!
                                        .color!,
                                  ),
                                  child: Container(
                                    width: double.infinity,
                                    height: 150,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    child: bannerFile != null
                                        ? Image.file(bannerFile!)
                                        : user.banner.isEmpty ||
                                              user.banner ==
                                                  Constants.bannerDefault
                                        ? Center(
                                            child: Icon(
                                              Icons.camera_alt_outlined,
                                              size: 32,
                                            ),
                                          )
                                        : Image(
                                            image: NetworkImage(user.banner),
                                          ),
                                  ),
                                ),
                              ),
                              Positioned(
                                bottom: 20,
                                left: 20,
                                child: GestureDetector(
                                  onTap: selectProfileImage,
                                  child: CircleAvatar(
                                    backgroundImage: profileFile != null
                                        ? FileImage(profileFile!)
                                        : NetworkImage(user.profilePic),
                                    radius: 32,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        TextField(
                          controller: nameController,
                          decoration: InputDecoration(
                            hintText: 'Name',
                            filled: true,
                            fillColor: colorScheme.surfaceContainerHighest,
                            focusedBorder: OutlineInputBorder(
                              borderSide: BorderSide(
                                color: colorScheme.primary,
                                width: 2,
                              ),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            border: OutlineInputBorder(
                              borderSide: BorderSide(
                                color: colorScheme.outline,
                                width: 1,
                              ),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            contentPadding: EdgeInsets.all(24),
                          ),
                        ),
                      ],
                    ),
                  ),
          ),
          error: (error, stackTrace) =>
              Center(child: ErrorText(text: error.toString())),
          loading: () => const Center(child: Loader()),
        );
  }
}
