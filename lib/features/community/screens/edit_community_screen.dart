import 'dart:io';

import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:reddit_application/core/comman/error_text.dart';
import 'package:reddit_application/core/comman/loader.dart';
import 'package:reddit_application/core/constants/constants.dart';
import 'package:reddit_application/core/utils.dart';
import 'package:reddit_application/features/community/controller/community_controller.dart';
import 'package:reddit_application/models/community_model.dart';

class EditCommunityScreen extends ConsumerStatefulWidget {
  final String name;
  const EditCommunityScreen({super.key, required this.name});

  @override
  ConsumerState<EditCommunityScreen> createState() =>
      _EditCommunityScreenState();
}

class _EditCommunityScreenState extends ConsumerState<EditCommunityScreen> {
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

  void saveChanges(Community community) async {
    await ref
        .read(communityControllerProvider.notifier)
        .editCommunity(profileFile, bannerFile, community);

    if (!mounted) {
      return;
    }

    ref
        .read(communityControllerProvider)
        .whenOrNull(
          data: (_) {
            showSnackBar(context, 'Community updated successfully');
            context.pop();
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
  Widget build(BuildContext context) {
    final isLoading = ref.watch(communityControllerProvider).isLoading;

    return ref
        .read(getUserCommunityByNameProvider(widget.name))
        .when(
          data: (community) => Scaffold(
            backgroundColor: Theme.of(context).scaffoldBackgroundColor,
            appBar: AppBar(
              title: const Text('Edit Community'),
              centerTitle: false,
              actions: [
                TextButton(
                  onPressed: () => saveChanges(community),
                  child: const Text('Save'),
                ),
              ],
            ),
            body: isLoading
                ? const Center(child: Loader())
                : Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: SizedBox(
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
                                    : community.banner.isEmpty ||
                                          community.banner ==
                                              Constants.bannerDefault
                                    ? Center(
                                        child: Icon(
                                          Icons.camera_alt_outlined,
                                          size: 32,
                                        ),
                                      )
                                    : Image(
                                        image: NetworkImage(community.banner),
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
                                    : NetworkImage(community.avatar),
                                radius: 32,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
          ),
          error: (error, stackTrace) =>
              Center(child: ErrorText(text: error.toString())),
          loading: () => const Center(child: Loader()),
        );
  }
}
