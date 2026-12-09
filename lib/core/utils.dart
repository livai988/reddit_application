import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';

void showSnackBar(BuildContext context, String text) {
  ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(text)));
}

Future<PlatformFile?> pickImage() async {
  final image = await FilePicker.pickFile(type: FileType.image);

  return image;
}
