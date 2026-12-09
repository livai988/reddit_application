import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class ModsToolsScreen extends StatelessWidget {
  final String name;
  const ModsToolsScreen({super.key, required this.name});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Mod Tools')),
      body: Column(
        children: [
          ListTile(
            leading: const Icon(Icons.add_moderator),
            title: const Text('Add Moderators'),
            onTap: () {
              context.push('/add-mods/$name');
            },
          ),
          ListTile(
            leading: const Icon(Icons.edit),
            title: const Text('Edit Community'),
            onTap: () {
              context.push('/edit-community/$name');
            },
          ),
        ],
      ),
    );
  }
}
