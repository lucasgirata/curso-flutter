import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:material_ui/material_ui.dart';
import 'dart:io';

class AdaptativeTextfield extends StatelessWidget{

  final TextEditingController controller;
  final ValueChanged<String> onSubmit;
  final String label;
  final TextInputType keyboardType;

  AdaptativeTextfield({
    required this.controller,
    required this.onSubmit,
    required this.label,
    this.keyboardType = TextInputType.text,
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
          padding: EdgeInsetsGeometry.symmetric(
            horizontal: 6,
            vertical: 12,
          ),
        ),
      )
      : TextField(
        controller: controller,
        keyboardType: keyboardType,
        onSubmitted: onSubmit,
        decoration: InputDecoration(labelText: label),
      );
  }
}