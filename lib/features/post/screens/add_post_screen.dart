import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:reddit_application/theme/pallete.dart';

class AddPostScreen extends ConsumerWidget {
  const AddPostScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = ref.watch(themeProvider);
    final double cardHeightWidth = 120;
    final double iconSize = 60;
    return SafeArea(
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              GestureDetector(
                onTap: () => context.push('/add-post/image'),
                child: SizedBox(
                  height: cardHeightWidth,
                  width: cardHeightWidth,
                  child: Card(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadiusGeometry.circular(10),
                    ),
                    elevation: 16,
                    color: theme.scaffoldBackgroundColor,
                    child: Center(
                      child: Icon(Icons.image_outlined, size: iconSize),
                    ),
                  ),
                ),
              ),
              GestureDetector(
                onTap: () => context.push('/add-post/text'),
                child: SizedBox(
                  height: cardHeightWidth,
                  width: cardHeightWidth,
                  child: Card(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadiusGeometry.circular(10),
                    ),
                    elevation: 16,
                    color: theme.scaffoldBackgroundColor,
                    child: Center(
                      child: Icon(Icons.font_download_outlined, size: iconSize),
                    ),
                  ),
                ),
              ),
              GestureDetector(
                onTap: () => context.push('/add-post/link'),
                child: SizedBox(
                  height: cardHeightWidth,
                  width: cardHeightWidth,
                  child: Card(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadiusGeometry.circular(10),
                    ),
                    elevation: 16,
                    color: theme.scaffoldBackgroundColor,
                    child: Center(
                      child: Icon(Icons.link_outlined, size: iconSize),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
