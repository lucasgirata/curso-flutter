import 'dart:io';

import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:material_ui/material_ui.dart';

class AdaptativeTextfield extends StatelessWidget {
  final TextEditingController controller;
  final ValueChanged<String> onSubmit;
  final String label;
  final TextInputType keyboardType;
  final EdgeInsets inputPadding;
  final int maxLines;

  AdaptativeTextfield({
    required this.controller,
    required this.onSubmit,
    required this.label,
    this.keyboardType = TextInputType.text,
    this.inputPadding = const EdgeInsets.symmetric(horizontal: 6, vertical: 12),
    this.maxLines = 1,
  });

  @override
  Widget build(BuildContext context) {
    return Platform.isIOS
      ? Padding(
        padding: const EdgeInsets.only(
          bottom: 10
        ),
        child: CupertinoTextField(
          controller: controller,
          onSubmitted: onSubmit,
          keyboardType: keyboardType,
          placeholder: label,
          padding: inputPadding,
          maxLines: maxLines,
        ),
      )
      : TextField(
        controller: controller,
        onSubmitted: onSubmit,
        keyboardType: keyboardType,
        decoration: InputDecoration(labelText: label),
        maxLines: maxLines,
      );
  }
}