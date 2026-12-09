import 'dart:io';

import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:reddit_application/core/comman/error_text.dart';
import 'package:reddit_application/core/comman/loader.dart';
import 'package:reddit_application/core/utils.dart';
import 'package:reddit_application/features/community/controller/community_controller.dart';
import 'package:reddit_application/features/post/controller/post_controller.dart';
import 'package:reddit_application/models/community_model.dart';

class AddPostTypeScreen extends ConsumerStatefulWidget {
  final String type;
  const AddPostTypeScreen({super.key, required this.type});

  @override
  ConsumerState<AddPostTypeScreen> createState() => _AddPostTypeScreenState();
}

class _AddPostTypeScreenState extends ConsumerState<AddPostTypeScreen> {
  File? bannerFile;
  List<Community> communities = [];
  String? selectedCommunityId;
  late TextEditingController titleController;
  late TextEditingController descriptionController;
  late TextEditingController linkController;

  void selectBannerImage() async {
    final res = await pickImage();

    if (res != null) {
      setState(() {
        bannerFile = File(res.path!);
      });
    }
  }

  void sharePost() async {
    if (communities.isEmpty) {
      showSnackBar(context, 'Aucune communauté disponible');
      return;
    }

    final community = communities.firstWhere(
      (community) => community.id == selectedCommunityId,
      orElse: () => communities.first,
    );

    if (widget.type == 'image' &&
        bannerFile != null &&
        titleController.text.isNotEmpty) {
      await ref
          .read(postControllerProvider.notifier)
          .shareImagePost(
            title: titleController.text.trim(),
            selectedCommunity: community,
            file: bannerFile,
          );
    } else if (widget.type == 'text' && titleController.text.isNotEmpty) {
      await ref
          .read(postControllerProvider.notifier)
          .shareTextPost(
            title: titleController.text.trim(),
            selectedCommunity: community,
            description: descriptionController.text.trim(),
          );
    } else if (widget.type == 'link' &&
        linkController.text.isNotEmpty &&
        titleController.text.isNotEmpty) {
      await ref
          .read(postControllerProvider.notifier)
          .shareLinkPost(
            title: titleController.text.trim(),
            selectedCommunity: community,
            link: linkController.text.trim(),
          );
    } else {
      if (!context.mounted) return;

      showSnackBar(context, 'Please enter all the fields');
    }

    if (!context.mounted) return;

    ref
        .read(postControllerProvider)
        .whenOrNull(
          data: (_) {
            showSnackBar(context, 'Post created successfully');
            context.pop();
          },
          error: (error, stackTrace) =>
              Center(child: ErrorText(text: 'Error: $error')),
        );
  }

  @override
  void initState() {
    super.initState();
    titleController = TextEditingController();
    descriptionController = TextEditingController();
    linkController = TextEditingController();
  }

  @override
  void dispose() {
    titleController.dispose();
    descriptionController.dispose();
    linkController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isTypeImage = widget.type == 'image';
    final isTypeText = widget.type == 'text';
    final isTypeLink = widget.type == 'link';
    final isLoading = ref.watch(postControllerProvider).isLoading;
    final textFieldColor = Theme.of(context)
        .colorScheme
        .surfaceContainerHighest;

    ref.listen(postControllerProvider, (previous, state) {
      state.whenOrNull(
        error: (error, stackTrace) =>
            showSnackBar(context, 'Some error occurs. Please try again!'),
      );
    });

    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: true,
        title: Text('Post ${widget.type}'),
        actions: [TextButton(onPressed: sharePost, child: const Text('share'))],
      ),
      body: isLoading
          ? const Center(child: Loader())
          : Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 16.0,
                vertical: 10,
              ),
              child: Column(
                children: [
                  TextField(
                    controller: titleController,
                    decoration: InputDecoration(
                      hintText: 'Enter Title Here',
                      filled: true,
                      fillColor: textFieldColor,
                      border: InputBorder.none,

                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(
                          color: Theme.of(context).colorScheme.outline,
                        ),
                      ),
                      contentPadding: EdgeInsets.all(24),
                    ),
                    maxLength: 30,
                  ),
                  const SizedBox(height: 10),
                  if (isTypeImage)
                    GestureDetector(
                      onTap: selectBannerImage,
                      child: DottedBorder(
                        options: RoundedRectDottedBorderOptions(
                          radius: const Radius.circular(8),
                          dashPattern: const [8, 4],
                          strokeCap: StrokeCap.round,
                          color: Theme.of(context).textTheme.bodyLarge!.color!,
                        ),
                        child: Container(
                          width: double.infinity,
                          height: 150,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: bannerFile != null
                              ? Image.file(bannerFile!)
                              : Center(
                                  child: Icon(
                                    Icons.camera_alt_outlined,
                                    size: 32,
                                  ),
                                ),
                        ),
                      ),
                    ),
                  if (isTypeText)
                    TextField(
                      controller: descriptionController,
                      decoration: InputDecoration(
                        hintText: 'Enter Description Here',
                        filled: true,
                        fillColor: textFieldColor,
                        border: InputBorder.none,
                        focusedBorder: OutlineInputBorder(
                          borderSide: BorderSide(
                            color: Theme.of(context).colorScheme.outline,
                          ),
                        ),
                        contentPadding: EdgeInsets.all(24),
                      ),
                      maxLines: 5,
                    ),

                  if (isTypeLink)
                    TextField(
                      controller: linkController,
                      decoration: InputDecoration(
                        hintText: 'Enter Link Here',
                        filled: true,
                        fillColor: textFieldColor,
                        border: InputBorder.none,
                        focusedBorder: OutlineInputBorder(
                          borderSide: BorderSide(
                            color: Theme.of(context).colorScheme.outline,
                          ),
                        ),
                        contentPadding: EdgeInsets.all(24),
                      ),
                    ),
                  const SizedBox(height: 20),
                  const Align(
                    alignment: Alignment.topLeft,
                    child: Text('Select Community'),
                  ),

                  ref
                      .watch(getUserCommunitiesProvider)
                      .when(
                        data: (data) {
                          if (data.isEmpty) return const SizedBox();

                          communities = data;

                          final selectedId =
                              data.any(
                                (community) =>
                                    community.id == selectedCommunityId,
                              )
                              ? selectedCommunityId
                              : data.first.id;

                          return DropdownButton<String>(
                            value: selectedId,
                            items: data.map((community) {
                              return DropdownMenuItem(
                                value: community.id,
                                child: Text(community.name),
                              );
                            }).toList(),
                            onChanged: (val) {
                              if (val == null) return;
                              setState(() => selectedCommunityId = val);
                            },
                          );
                        },
                        error: (error, stackTrace) =>
                            Center(child: ErrorText(text: error.toString())),
                        loading: () => const Center(child: Loader()),
                      ),
                ],
              ),
            ),
    );
  }
}
