import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:reddit_application/core/comman/error_text.dart';
import 'package:reddit_application/features/community/controller/community_controller.dart';

class SearchCommunityDelegate extends SearchDelegate<String?> {
  @override
  String? get searchFieldLabel => 'Search communities';

  @override
  List<Widget>? buildActions(BuildContext context) {
    return [
      IconButton(
        onPressed: () {
          query = '';
        },
        icon: const Icon(Icons.clear),
      ),
    ];
  }

  @override
  Widget? buildLeading(BuildContext context) {
    return null;
  }

  @override
  Widget buildResults(BuildContext context) {
    return SizedBox();
  }

  @override
  Widget buildSuggestions(BuildContext context) {
    return Consumer(
      builder: (context, ref, child) {
        return ref
            .watch(searchCommunityProvider(query))
            .when(
              data: (communities) => ListView.builder(
                itemCount: communities.length,
                itemBuilder: (BuildContext context, int index) {
                  final community = communities[index];
                  return ListTile(
                    leading: CircleAvatar(
                      backgroundImage: NetworkImage(community.avatar),
                    ),
                    title: Text('r/${community.name}'),
                    onTap: () => context.push('r/${community.name}'),
                  );
                },
              ),
              error: (err, stackTrace) =>
                  Center(child: ErrorText(text: err.toString())),
              loading: () => const Center(child: CircularProgressIndicator()),
            );
      },
    );
  }
}
